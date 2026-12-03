"use client";

import { Menu, Search, ShoppingBag } from "@/components/icones";
import Link from "next/link";
import { useEffect, useState } from "react";

import { cn } from "@/lib/utils";

import { useSacola } from "./sacola";

export function Cabecalho() {
  const sacola = useSacola();
  const [rolou, setRolou] = useState(false);

  useEffect(() => {
    const aoRolar = () => setRolou(window.scrollY > 8);
    aoRolar();
    window.addEventListener("scroll", aoRolar, { passive: true });
    return () => window.removeEventListener("scroll", aoRolar);
  }, []);

  return (
    <header
      className={cn(
        "sticky top-0 z-40 transition-all duration-300",
        rolou ? "border-b border-linho bg-creme/90 backdrop-blur-xl" : "border-b border-transparent bg-creme",
      )}
    >
      <div className="mx-auto flex h-16 max-w-6xl items-center gap-2 px-4">
        <button
          type="button"
          onClick={sacola.abrirMenu}
          className="-ml-2 grid size-11 shrink-0 place-items-center rounded-full text-chocolate transition hover:bg-areia active:scale-90"
          aria-label="Abrir menu"
        >
          <Menu className="size-[22px]" />
        </button>
        <Link href="/" className="flex min-w-0 items-center gap-2.5" aria-label="Vanuza Empreendimentos, início">
          {/* eslint-disable-next-line @next/next/no-img-element */}
          <img src="/marca-pequena.webp" alt="" className="size-10 rounded-full" />
          <span className="leading-none">
            <span className="block font-titulo text-[20px] font-light tracking-[0.34em] text-chocolate">VANUZA</span>
            <span className="mt-0.5 block text-[7.5px] tracking-[0.42em] text-cobre">EMPREENDIMENTOS</span>
          </span>
        </Link>

        <nav className="ml-8 hidden items-center gap-7 text-[11.5px] uppercase tracking-[0.18em] text-cacau md:flex">
          <Link href="/buscar?departamento=beleza" className="hover:text-cobre">Beleza</Link>
          <Link href="/buscar?departamento=moda" className="hover:text-cobre">Moda</Link>
          <Link href="/promocoes" className="hover:text-cobre">Promoções</Link>
        </nav>

        <div className="ml-auto flex items-center gap-1">
          <Link
            href="/buscar"
            className="grid size-11 place-items-center rounded-full text-chocolate transition hover:bg-areia active:scale-90"
            aria-label="Buscar"
          >
            <Search className="size-[19px]" strokeWidth={1.3} />
          </Link>
          <button
            type="button"
            onClick={sacola.abrir}
            className="relative grid size-11 place-items-center rounded-full text-chocolate transition hover:bg-areia active:scale-90"
            aria-label={`Sacola, ${sacola.quantidade} itens`}
          >
            <ShoppingBag className="size-[19px]" strokeWidth={1.3} />
            {sacola.quantidade > 0 && (
              <span
                key={sacola.pulo}
                className="absolute right-1.5 top-1.5 grid min-w-4 animate-pulo place-items-center rounded-full bg-chocolate px-1 text-[9px] font-medium text-creme"
              >
                {sacola.quantidade}
              </span>
            )}
          </button>
        </div>
      </div>
    </header>
  );
}
