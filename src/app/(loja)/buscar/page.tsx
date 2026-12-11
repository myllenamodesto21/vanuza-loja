import type { Metadata } from "next";
import { connection } from "next/server";

import { ListaFiltrada } from "@/components/loja/lista-filtrada";
import { listarCatalogo, listarCategorias, listarTemas } from "@/lib/dados";
import { categoriasDoDepartamento, DEPARTAMENTOS, estaNoDepartamento, PUBLICOS } from "@/lib/produtos";

export const metadata: Metadata = { title: "Produtos" };

type Busca = { q?: string; departamento?: string; categoria?: string; publico?: string; marca?: string; tema?: string };

export default async function Buscar({ searchParams }: { searchParams: Promise<Busca> }) {
  await connection();
  const filtros = await searchParams;
  const [categorias, produtos, temas] = await Promise.all([listarCategorias(), listarCatalogo(), listarTemas()]);
  const departamento = DEPARTAMENTOS.find((d) => d.id === filtros.departamento);
  const doMundo = departamento ? produtos.filter((p) => estaNoDepartamento(p, departamento.id, categorias)) : produtos;
  const chips = departamento ? categoriasDoDepartamento(categorias, departamento.id) : categorias.filter((c) => !c.pai_id);
  const tema = temas.find((t) => t.slug === filtros.tema);
  const publico = PUBLICOS.find((p) => p.id === filtros.publico);

  // Título do que a cliente escolheu no menu: "Beleza", "Natal", "Natura", "Para ela"...
  const titulo = (tema && departamento ? `${tema.nome} · ${departamento.nome}` : null) ?? departamento?.nome ?? tema?.nome ?? filtros.marca ?? (publico ? `Para ${publico.nome.toLowerCase()}` : "Produtos");

  return (
    <div className="px-4 pt-2">
      <h1 className="mb-4 mt-2 font-titulo text-[34px] font-light tracking-tight">{titulo}</h1>
      <ListaFiltrada
        key={JSON.stringify(filtros)}
        produtos={doMundo}
        categorias={chips}
        todasCategorias={categorias}
        temas={temas}
        comBusca
        iniciais={filtros}
      />
    </div>
  );
}
