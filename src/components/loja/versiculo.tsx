"use client";

import { useEffect, useState } from "react";

import { VERSICULOS } from "@/lib/versiculos";
import { cn } from "@/lib/utils";

import { Revelar } from "./revelar";

const TEMPO = 12000;

// Começa no versículo da hora (o servidor manda o número) e vai trocando devagar.
// Tocar passa para o próximo.
export function Versiculo({ inicial }: { inicial: number }) {
  const [atual, setAtual] = useState(inicial % VERSICULOS.length);
  const [visivel, setVisivel] = useState(true);

  function proximo() {
    setVisivel(false);
    setTimeout(() => {
      setAtual((a) => (a + 1) % VERSICULOS.length);
      setVisivel(true);
    }, 450);
  }

  useEffect(() => {
    const id = setTimeout(proximo, TEMPO);
    return () => clearTimeout(id);
  }, [atual]);

  const v = VERSICULOS[atual];
  const longo = v.texto.length > 110;

  return (
    <Revelar>
      <figure className="relative mx-auto max-w-2xl border-y border-linho px-2 py-12 text-center text-chocolate md:py-16">
        <div className="mx-auto mb-6 flex items-center justify-center gap-3 text-cobre">
          <span className="h-px w-10 bg-gradient-to-r from-transparent to-cobre/70" />
          <svg viewBox="0 0 24 24" className="size-4" fill="currentColor" aria-hidden>
            <path d="M12 2.5 13.6 10.4 21.5 12 13.6 13.6 12 21.5 10.4 13.6 2.5 12 10.4 10.4Z" />
          </svg>
          <span className="h-px w-10 bg-gradient-to-l from-transparent to-cobre/70" />
        </div>
        <button
          type="button"
          onClick={proximo}
          className="block w-full cursor-pointer"
          aria-label="Próximo versículo"
        >
          {/* altura mínima para o texto não pular a página quando troca */}
          <span className={cn("flex min-h-[8.5em] flex-col items-center justify-center transition-all duration-500 md:min-h-[6.5em]", visivel ? "translate-y-0 opacity-100 blur-0" : "translate-y-1 opacity-0 blur-[2px]")}>
            <blockquote className={cn("font-titulo font-extralight leading-snug", longo ? "text-[20px] md:text-[26px]" : "text-[24px] md:text-[32px]")}>
              “{v.texto}”
            </blockquote>
            <figcaption className="mt-5 text-[11px] uppercase tracking-[0.32em] text-cobre">{v.referencia}</figcaption>
          </span>
        </button>
      </figure>
    </Revelar>
  );
}
