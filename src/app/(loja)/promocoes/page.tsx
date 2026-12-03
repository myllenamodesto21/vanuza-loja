import type { Metadata } from "next";
import { connection } from "next/server";

import { ListaFiltrada } from "@/components/loja/lista-filtrada";
import { listarCategorias, listarProdutos } from "@/lib/dados";
import { emPromocao, estaNaCategoria } from "@/lib/produtos";

export const metadata: Metadata = { title: "Promoções" };

export default async function Promocoes() {
  await connection();
  const [categorias, produtos] = await Promise.all([listarCategorias(), listarProdutos()]);
  const emPromo = produtos.filter((p) => emPromocao(p) && !p.esgotado);
  const comPromo = categorias.filter((c) => emPromo.some((p) => estaNaCategoria(p, c.id)));

  return (
    <div className="pb-barra px-4 pt-2 md:pb-0">
      <div className="mb-5 mt-2">
        <p className="mb-1.5 text-[10.5px] uppercase tracking-[0.3em] text-cobre">por tempo limitado</p>
        <h1 className="font-titulo text-[34px] font-light tracking-tight">Promoções</h1>
      </div>
      {emPromo.length ? (
        <ListaFiltrada produtos={emPromo} categorias={comPromo.length > 1 ? comPromo : undefined} />
      ) : (
        <div className="rounded-3xl bg-areia/60 px-6 py-12 text-center text-cacau">
          Nenhuma promoção no momento. Volte logo, sempre tem novidade!
        </div>
      )}
    </div>
  );
}
