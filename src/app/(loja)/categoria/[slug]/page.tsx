import type { Metadata } from "next";
import { notFound } from "next/navigation";
import { connection } from "next/server";

import { AbasCategorias } from "@/components/loja/categorias";
import { ListaFiltrada } from "@/components/loja/lista-filtrada";
import { listarCategorias, listarProdutos } from "@/lib/dados";
import { estaNaCategoria } from "@/lib/produtos";

type Props = { params: Promise<{ slug: string }> };

export async function generateMetadata({ params }: Props): Promise<Metadata> {
  await connection();
  const { slug } = await params;
  const categoria = (await listarCategorias()).find((c) => c.slug === slug);
  return { title: categoria?.nome ?? "Categoria" };
}

export default async function PaginaCategoria({ params }: Props) {
  await connection();
  const { slug } = await params;
  const [categorias, produtos] = await Promise.all([listarCategorias(), listarProdutos()]);
  const categoria = categorias.find((c) => c.slug === slug);
  if (!categoria) notFound();

  return (
    <div className="pb-barra px-4 pt-2 md:pb-0">
      <AbasCategorias categorias={categorias} ativa={slug} />
      <h1 className="mb-4 mt-6 font-titulo text-[34px] font-light tracking-tight">{categoria.nome}</h1>
      <ListaFiltrada key={slug} produtos={produtos.filter((p) => estaNaCategoria(p, categoria.id))} />
    </div>
  );
}
