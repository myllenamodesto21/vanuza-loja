import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { connection } from "next/server";

import { AbasCategorias } from "@/components/loja/categorias";
import { ListaFiltrada } from "@/components/loja/lista-filtrada";
import { listarCategorias, listarProdutos, listarTemas } from "@/lib/dados";
import { categoriasDoDepartamento, estaNaCategoriaOuFilhas, subcategorias } from "@/lib/produtos";

type Props = { params: Promise<{ slug: string }>; searchParams: Promise<Record<string, string | undefined>> };

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  await connection();
  const { slug } = await params;
  const categoria = (await listarCategorias()).find((c) => c.slug === slug);
  return { title: categoria?.nome ?? "Categoria" };
}

export default async function PaginaCategoria({ params, searchParams }: Props) {
  await connection();
  const { slug } = await params;
  const filtros = await searchParams;
  const [categorias, produtos, temas] = await Promise.all([listarCategorias(), listarProdutos(), listarTemas()]);
  const categoria = categorias.find((c) => c.slug === slug);
  if (!categoria) notFound();

  // Subcategoria aberta: as abas mostram a categoria de cima e os chips, as irmãs.
  const pai = categoria.pai_id ? categorias.find((c) => c.id === categoria.pai_id) : null;
  const principal = pai ?? categoria;
  const filhas = subcategorias(categorias, principal.id);

  return (
    <div className="px-4 pt-2">
      <AbasCategorias categorias={categoriasDoDepartamento(categorias, principal.departamento)} ativa={principal.slug} />
      <h1 className="mb-4 mt-6 font-titulo text-[34px] font-light tracking-tight">{categoria.nome}</h1>
      <ListaFiltrada
        key={slug}
        produtos={produtos.filter((p) => estaNaCategoriaOuFilhas(p, principal, categorias))}
        categorias={filhas.length ? filhas : undefined}
        todasCategorias={categorias}
        temas={temas}
        iniciais={{ ...filtros, categoria: pai ? categoria.slug : filtros.categoria }}
      />
    </div>
  );
}
