import Link from "next/link";

import { IconeCategoria, iconeDaCategoria } from "@/components/icone-categoria";
import { estaNaCategoriaOuFilhas, urlFoto, type Categoria, type Produto } from "@/lib/produtos";
import { cn } from "@/lib/utils";

// Início: cada categoria num cartão alto com a foto da peça mais nova dela.
export function VitrineCategorias({ categorias, todas = categorias, produtos }: { categorias: Categoria[]; todas?: Categoria[]; produtos: Produto[] }) {
  return (
    <div className="sem-rolagem -mx-4 flex snap-x snap-mandatory gap-3 overflow-x-auto scroll-px-4 px-4 pb-1">
      {categorias.map((c) => {
        const daCategoria = produtos.filter((p) => estaNaCategoriaOuFilhas(p, c, todas));
        const capa = daCategoria.find((p) => p.fotos.length && !p.esgotado)?.fotos[0];
        const foto = urlFoto(capa, true);
        return (
          <Link
            key={c.id}
            href={`/categoria/${c.slug}`}
            className="group relative aspect-[3/4] w-[40%] shrink-0 snap-start overflow-hidden rounded-md sm:w-[28%] lg:w-[18%]"
          >
            {foto ? (
              <>
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img src={foto} alt="" loading="lazy" className="absolute inset-0 size-full object-cover transition duration-700 group-hover:scale-105 group-active:scale-[1.03]" />
                <div className="absolute inset-0 bg-gradient-to-t from-chocolate/85 via-chocolate/10 to-transparent" />
              </>
            ) : (
              <div className="absolute inset-0 grid place-items-center bg-gradient-to-br from-areia via-[#f1e4d7] to-linho">
                <IconeCategoria icone={iconeDaCategoria(c)} className="mb-6 size-9 text-cobre/80" strokeWidth={1} />
              </div>
            )}
            <div className={cn("absolute inset-x-0 bottom-0 p-3.5", foto ? "text-creme" : "text-chocolate")}>
              <p className="text-[12px] font-medium uppercase tracking-[0.2em]">{c.nome}</p>
              <p className={cn("mt-0.5 text-[11px]", foto ? "text-creme/75" : "text-cacau")}>
                {daCategoria.length} {daCategoria.length === 1 ? "peça" : "peças"}
              </p>
            </div>
          </Link>
        );
      })}
    </div>
  );
}

// Páginas de categoria: abas de texto, discretas, que deslizam de lado.
export function AbasCategorias({ categorias, ativa }: { categorias: Categoria[]; ativa?: string }) {
  return (
    <nav className="sem-rolagem -mx-4 flex gap-6 overflow-x-auto border-b border-linho/80 px-4">
      {categorias.map((c) => {
        const selecionada = ativa === c.slug;
        return (
          <Link
            key={c.id}
            href={`/categoria/${c.slug}`}
            replace
            className={cn(
              "relative shrink-0 py-3 text-[12px] uppercase tracking-[0.18em] transition",
              selecionada ? "font-medium text-chocolate" : "text-cacau/80 hover:text-chocolate",
            )}
          >
            {c.nome}
            {selecionada && <span className="absolute inset-x-0 -bottom-px h-px bg-chocolate" />}
          </Link>
        );
      })}
    </nav>
  );
}
