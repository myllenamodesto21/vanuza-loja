"use client";

import { ChevronDown, X } from "@/components/icones";
import Link from "next/link";
import { useEffect, useState } from "react";

import { IconeCategoria, iconeDaCategoria } from "@/components/icone-categoria";
import { DEPARTAMENTOS, PUBLICOS, subcategorias, type Categoria, type Departamento, type Publico, type Tema } from "@/lib/produtos";
import { cn } from "@/lib/utils";

import { useSacola } from "./sacola";

export type DadosDoMenu = {
  categorias: Categoria[];
  temas: Tema[]; // ativos e com produtos
  marcas: string[];
  publicos: Publico[]; // os que têm produtos
  comProdutos: Record<string, number>; // quantos produtos em cada categoria (com as filhas)
};

function Titulo({ children }: { children: React.ReactNode }) {
  return <p className="mb-3 mt-7 text-[10.5px] uppercase tracking-[0.3em] text-cobre">{children}</p>;
}

// Menu da loja: Beleza e Moda com as categorias (e subcategorias), Para quem, Temas e Marcas.
export function MenuLoja({ dados }: { dados: DadosDoMenu }) {
  const { menuAberto, fecharMenu } = useSacola();
  const [mundo, setMundo] = useState<Departamento>("beleza");
  const [aberta, setAberta] = useState<string | null>(null);

  useEffect(() => {
    if (!menuAberto) return;
    const aoTeclar = (e: KeyboardEvent) => e.key === "Escape" && fecharMenu();
    document.addEventListener("keydown", aoTeclar);
    document.body.style.overflow = "hidden";
    return () => {
      document.removeEventListener("keydown", aoTeclar);
      document.body.style.overflow = "";
    };
  }, [menuAberto, fecharMenu]);

  if (!menuAberto) return null;

  const doMundo = dados.categorias.filter((c) => c.departamento === mundo && !c.pai_id);

  return (
    <div className="fixed inset-0 z-50" role="dialog" aria-modal="true" aria-label="Menu">
      <button type="button" aria-label="Fechar" onClick={fecharMenu} className="absolute inset-0 bg-chocolate/40 backdrop-blur-[2px]" />
      <nav className="absolute inset-y-0 left-0 flex w-[88%] max-w-sm animate-[entrar-esquerda_0.3s_cubic-bezier(0.2,0.8,0.2,1)_both] flex-col bg-creme shadow-2xl">
        <div className="flex h-16 items-center justify-between border-b border-linho px-5">
          <span className="font-titulo text-[17px] font-light tracking-[0.34em]">MENU</span>
          <button type="button" onClick={fecharMenu} className="-mr-2 grid size-10 place-items-center" aria-label="Fechar menu">
            <X className="size-5" />
          </button>
        </div>

        <div className="flex-1 overflow-y-auto px-5 pb-10" onClick={(e) => (e.target as HTMLElement).closest("a") && fecharMenu()}>
          {/* Beleza | Moda */}
          <div className="mt-5 grid grid-cols-2 border-b border-linho">
            {DEPARTAMENTOS.map((d) => (
              <button
                key={d.id}
                type="button"
                onClick={() => setMundo(d.id)}
                className={cn("relative pb-3 text-[12.5px] uppercase tracking-[0.24em] transition", mundo === d.id ? "text-chocolate" : "text-cacau/60")}
              >
                {d.nome}
                {mundo === d.id && <span className="absolute inset-x-6 -bottom-px h-px bg-chocolate" />}
              </button>
            ))}
          </div>

          <ul className="mt-2">
            <li>
              <Link href={`/buscar?departamento=${mundo}`} className="flex h-12 items-center text-[14px] text-cobre-escuro">
                Ver tudo de {DEPARTAMENTOS.find((d) => d.id === mundo)?.nome}
              </Link>
            </li>
            {doMundo.map((c) => {
              const filhas = subcategorias(dados.categorias, c.id);
              const expandida = aberta === c.id;
              return (
                <li key={c.id} className="border-t border-linho/70">
                  <div className="flex items-center">
                    <Link href={`/categoria/${c.slug}`} className="flex h-14 flex-1 items-center gap-3.5">
                      <IconeCategoria icone={iconeDaCategoria(c)} className="size-[22px] text-cobre" />
                      <span className="text-[15px]">{c.nome}</span>
                      {dados.comProdutos[c.id] ? <span className="text-[11px] text-cacau/70">{dados.comProdutos[c.id]}</span> : null}
                    </Link>
                    {filhas.length > 0 && (
                      <button type="button" onClick={() => setAberta(expandida ? null : c.id)} className="grid size-11 place-items-center" aria-label={`Ver ${c.nome}`} aria-expanded={expandida}>
                        <ChevronDown className={cn("size-4 transition", expandida && "rotate-180")} />
                      </button>
                    )}
                  </div>
                  {expandida && (
                    <ul className="mb-3 ml-9 animate-surgir space-y-0.5">
                      {filhas.map((f) => (
                        <li key={f.id}>
                          <Link href={`/categoria/${f.slug}`} className="flex h-10 items-center text-[14px] text-cacau">
                            {f.nome}
                          </Link>
                        </li>
                      ))}
                    </ul>
                  )}
                </li>
              );
            })}
          </ul>

          {dados.publicos.length > 0 && (
            <>
              <Titulo>Para quem</Titulo>
              <div className="flex flex-wrap gap-2">
                {PUBLICOS.filter((p) => dados.publicos.includes(p.id)).map((p) => (
                  <Link key={p.id} href={`/buscar?publico=${p.id}`} className="flex h-10 items-center rounded-[4px] px-4 text-[13px] ring-1 ring-linho">
                    {p.nome}
                  </Link>
                ))}
              </div>
            </>
          )}

          {dados.temas.length > 0 && (
            <>
              <Titulo>Temas</Titulo>
              <div className="grid grid-cols-2 gap-2">
                {dados.temas.map((t) => (
                  <Link key={t.id} href={`/buscar?tema=${t.slug}`} className="flex h-12 items-center gap-2.5 rounded-[4px] bg-areia/70 px-3.5 text-[13.5px]">
                    <IconeCategoria icone={t.icone} className="size-5 text-cobre" />
                    {t.nome}
                  </Link>
                ))}
              </div>
            </>
          )}

          {dados.marcas.length > 0 && (
            <>
              <Titulo>Marcas</Titulo>
              <ul>
                {dados.marcas.map((m) => (
                  <li key={m} className="border-t border-linho/70">
                    <Link href={`/buscar?marca=${encodeURIComponent(m)}`} className="flex h-11 items-center text-[14px]">
                      {m}
                    </Link>
                  </li>
                ))}
              </ul>
            </>
          )}

          <Titulo>Ofertas</Titulo>
          <Link href="/promocoes" className="flex h-12 items-center justify-center rounded-[4px] bg-chocolate text-[12px] uppercase tracking-[0.16em] text-creme">
            Ver promoções
          </Link>
        </div>
      </nav>
    </div>
  );
}
