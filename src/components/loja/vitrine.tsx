"use client";

import { ArrowRight, ChevronLeft, ChevronRight } from "@/components/icones";
import Link from "next/link";
import { useCallback, useEffect, useRef, useState } from "react";

import type { Destaque } from "@/lib/destaques";
import { formatarMoeda } from "@/lib/formatacao";
import { descontoPercentual, emPromocao, faixaDePreco, hrefDoProduto, urlFoto, type Produto } from "@/lib/produtos";
import { cn } from "@/lib/utils";

import { ArcosDasPecas, FundoMontado } from "./capa-montada";

const TEMPO = 5500;

function rotulo(p: Produto) {
  if (emPromocao(p)) return `${descontoPercentual(p)}% off · Promoção`;
  return p.marca ?? "Destaque";
}

// Banner do topo: fotos de campanha dos produtos mais bonitos e banners montados de moda,
// passando sozinhos como os stories. Deslizar ou tocar nas laterais troca; só o botão abre (para não abrir sem querer).
export function Vitrine({ destaques }: { destaques: Destaque[] }) {
  const [atual, setAtual] = useState(0);
  const [pausada, setPausada] = useState(false);
  const toque = useRef<{ x: number; y: number } | null>(null);
  const total = destaques.length;

  const ir = useCallback((i: number) => setAtual(((i % total) + total) % total), [total]);

  useEffect(() => {
    if (pausada || total < 2) return;
    const id = setTimeout(() => ir(atual + 1), TEMPO);
    return () => clearTimeout(id);
  }, [atual, pausada, total, ir]);

  if (!total) return null;

  return (
    <section
      className="relative overflow-hidden bg-chocolate md:mx-4 md:rounded-md"
      onMouseEnter={() => setPausada(true)}
      onMouseLeave={() => setPausada(false)}
      aria-roledescription="carrossel"
      aria-label="Vitrine"
    >
      <div className="relative h-[min(72svh,124vw)] md:h-[560px]">
        {destaques.map((d, i) => {
          const ativo = i === atual;
          return (
            <div
              key={d.chave}
              aria-hidden={!ativo}
              className={cn("absolute inset-0 transition-opacity duration-1000", ativo ? "z-10 opacity-100" : "pointer-events-none opacity-0")}
            >
              {d.tipo === "campanha" ? (
                <>
                  {/* eslint-disable-next-line @next/next/no-img-element */}
                  <img
                    src={urlFoto(d.foto) ?? ""}
                    alt={d.produto.nome}
                    draggable={false}
                    loading={i === 0 ? "eager" : "lazy"}
                    fetchPriority={i === 0 ? "high" : "auto"}
                    className={cn(
                      "block size-full select-none object-cover transition-transform ease-out md:ml-auto md:w-[62%] md:[mask-image:linear-gradient(to_right,transparent,black_40%)]",
                      ativo ? "scale-100 duration-[6000ms]" : "scale-110 duration-0",
                    )}
                  />
                  <div className="absolute inset-0 bg-gradient-to-t from-chocolate via-chocolate/25 to-transparent md:bg-gradient-to-r md:from-chocolate md:via-chocolate/40 md:to-transparent" />
                </>
              ) : (
                <>
                  <FundoMontado manuscrito={d.manuscrito} />
                  <ArcosDasPecas
                    fotos={d.fotos}
                    className={cn(
                      "inset-x-[9%] top-[11%] h-[50%] transition-transform ease-out md:inset-x-auto md:left-[50%] md:right-[7%] md:top-[12%] md:h-[78%]",
                      ativo ? "translate-y-0 duration-[1400ms]" : "translate-y-6 duration-0",
                    )}
                  />
                  <div className="absolute inset-x-0 bottom-0 h-1/2 bg-gradient-to-t from-chocolate via-chocolate/70 to-transparent md:hidden" />
                </>
              )}
            </div>
          );
        })}

        {/* Área de gestos: deslizar ou tocar nas laterais troca de peça; segurar pausa. */}
        <div
          className="absolute inset-0 z-20 touch-pan-y select-none"
          onPointerDown={(e) => {
            toque.current = { x: e.clientX, y: e.clientY };
            if (e.pointerType !== "mouse") setPausada(true);
          }}
          onPointerUp={(e) => {
            const ini = toque.current;
            toque.current = null;
            if (e.pointerType !== "mouse") setPausada(false);
            if (!ini || total < 2) return;
            const dx = e.clientX - ini.x;
            const dy = e.clientY - ini.y;
            if (Math.abs(dx) > 35 && Math.abs(dx) > Math.abs(dy)) return ir(atual + (dx < 0 ? 1 : -1));
            if (Math.abs(dx) < 10 && Math.abs(dy) < 10) {
              const caixa = e.currentTarget.getBoundingClientRect();
              const x = (e.clientX - caixa.left) / caixa.width;
              if (x < 0.3) ir(atual - 1);
              else if (x > 0.7) ir(atual + 1);
            }
          }}
          onPointerCancel={() => {
            toque.current = null;
            setPausada(false);
          }}
        />

        {destaques.map((d, i) => {
          const ativo = i === atual;
          return (
            <div
              key={d.chave}
              aria-hidden={!ativo}
              className={cn(
                "pointer-events-none absolute inset-x-0 bottom-0 z-30 p-6 pb-7 text-creme transition-all delay-200 duration-700 md:inset-y-0 md:right-auto md:flex md:w-[48%] md:flex-col md:justify-center md:p-14",
                ativo ? "translate-y-0 opacity-100" : "invisible translate-y-4 opacity-0",
              )}
            >
              {d.tipo === "campanha" ? <TextoCampanha p={d.produto} /> : <TextoMontado d={d} />}
              <div className="mt-5 flex items-center justify-between gap-3">
                <Link
                  href={d.tipo === "campanha" ? hrefDoProduto(d.produto) : `/categoria/${d.categoria.slug}`}
                  tabIndex={ativo ? 0 : -1}
                  className="pointer-events-auto inline-flex h-12 items-center gap-2.5 rounded-[3px] bg-creme px-6 text-[11.5px] uppercase tracking-[0.16em] text-chocolate shadow-lg active:scale-[0.97]"
                >
                  {d.tipo === "campanha" ? "Ver produto" : `Ver ${d.quantas} ${d.quantas === 1 ? "peça" : "peças"}`} <ArrowRight className="size-4" />
                </Link>
                {total > 1 && (
                  <div className="pointer-events-auto flex items-center gap-1 md:hidden">
                    <button type="button" onClick={() => ir(atual - 1)} className="grid size-11 place-items-center rounded-full bg-creme/15 backdrop-blur active:bg-creme/30" aria-label="Anterior">
                      <ChevronLeft className="size-5" />
                    </button>
                    <span className="w-10 text-center text-[11px] tabular-nums tracking-widest text-creme/80">
                      {atual + 1}/{total}
                    </span>
                    <button type="button" onClick={() => ir(atual + 1)} className="grid size-11 place-items-center rounded-full bg-creme/15 backdrop-blur active:bg-creme/30" aria-label="Próximo">
                      <ChevronRight className="size-5" />
                    </button>
                  </div>
                )}
              </div>
            </div>
          );
        })}

        {total > 1 && (
          <>
            <div className="absolute inset-x-5 top-4 z-40 flex gap-1.5">
              {destaques.map((d, i) => (
                <button key={d.chave} type="button" onClick={() => ir(i)} className="h-4 flex-1 py-1.5" aria-label={`Destaque ${i + 1}`}>
                  <span className="block h-[2px] overflow-hidden bg-creme/30">
                    <span
                      key={`${i}-${atual}`}
                      className={cn("block h-full bg-creme", i < atual ? "w-full" : i > atual ? "w-0" : "w-0 animate-[encher_linear_forwards]")}
                      style={i === atual ? { animationDuration: `${TEMPO}ms`, animationPlayState: pausada ? "paused" : "running" } : undefined}
                    />
                  </span>
                </button>
              ))}
            </div>
            <button type="button" onClick={() => ir(atual - 1)} className="absolute left-4 top-1/2 z-40 hidden size-11 -translate-y-1/2 place-items-center rounded-full bg-creme/15 text-creme backdrop-blur transition hover:bg-creme/30 md:grid" aria-label="Anterior">
              <ChevronLeft className="size-5" />
            </button>
            <button type="button" onClick={() => ir(atual + 1)} className="absolute right-4 top-1/2 z-40 hidden size-11 -translate-y-1/2 place-items-center rounded-full bg-creme/15 text-creme backdrop-blur transition hover:bg-creme/30 md:grid" aria-label="Próximo">
              <ChevronRight className="size-5" />
            </button>
          </>
        )}
      </div>
    </section>
  );
}

function TextoCampanha({ p }: { p: Produto }) {
  const promo = emPromocao(p);
  const faixa = faixaDePreco(p);
  return (
    <>
      <p className={cn("text-[10.5px] uppercase tracking-[0.3em]", promo ? "text-[#e7c2b3]" : "text-rose")}>{rotulo(p)}</p>
      <h2 className="mt-2.5 line-clamp-3 font-titulo text-[28px] font-extralight leading-[1.1] tracking-tight md:text-5xl">{p.nome}</h2>
      <p className="mt-3 flex items-baseline gap-2.5">
        {faixa.variado && <span className="text-sm text-creme/70">a partir de</span>}
        {promo && !faixa.variado && <span className="text-sm text-creme/55 line-through">{formatarMoeda(p.preco)}</span>}
        <span className="text-xl font-medium">{formatarMoeda(faixa.minimo)}</span>
      </p>
    </>
  );
}

function TextoMontado({ d }: { d: Extract<Destaque, { tipo: "montado" }> }) {
  return (
    <>
      <p className="text-[10.5px] uppercase tracking-[0.3em] text-rose">Moda · {d.categoria.nome}</p>
      <h2 className="mt-2.5 font-titulo text-[30px] font-extralight leading-[1.05] tracking-tight md:text-5xl">{d.titulo}</h2>
      <p className="mt-2.5 max-w-sm text-[14px] leading-relaxed text-creme/80">{d.frase}</p>
    </>
  );
}
