"use client";

import { BadgePercent, House, Menu, ShoppingBag } from "@/components/icones";
import Link from "next/link";
import { usePathname } from "next/navigation";

import { cn } from "@/lib/utils";

import { useSacola } from "./sacola";

const ITENS = [
  { href: "/", nome: "Início", Icone: House },
  { href: "/promocoes", nome: "Promoções", Icone: BadgePercent },
];

function Item({ ativo, children }: { ativo: boolean; children: React.ReactNode }) {
  return (
    <span className={cn("relative flex flex-1 flex-col items-center gap-1 pb-2 pt-2.5 text-[9.5px] uppercase tracking-[0.14em] transition", ativo ? "text-chocolate" : "text-cacau/65")}>
      {ativo && <span className="absolute inset-x-[30%] top-0 h-px bg-chocolate" />}
      {children}
    </span>
  );
}

// Barra de baixo no celular: lisa, com um traço fino, ao alcance do polegar.
export function BarraInferior() {
  const caminho = usePathname();
  const sacola = useSacola();
  // Na página do produto, a barra de comprar ocupa o lugar.
  if (caminho.startsWith("/produto/")) return null;

  return (
    <nav className="fixed inset-x-0 bottom-0 z-40 border-t border-linho bg-creme/95 backdrop-blur-xl md:hidden" style={{ paddingBottom: "env(safe-area-inset-bottom)" }}>
      <div className="flex items-stretch">
        <button type="button" onClick={sacola.abrirMenu} className="order-1 flex flex-1 active:opacity-60">
          <Item ativo={sacola.menuAberto}>
            <Menu className="size-[20px]" />
            Menu
          </Item>
        </button>
        {ITENS.map(({ href, nome, Icone }) => {
          const ativo = href === "/" ? caminho === "/" : caminho.startsWith(href);
          return (
            <Link key={href} href={href} className={cn("flex flex-1 active:opacity-60", href === "/" ? "order-0" : "order-2")}>
              <Item ativo={ativo}>
                <Icone className="size-[20px]" strokeWidth={1.25} />
                {nome}
              </Item>
            </Link>
          );
        })}
        <button type="button" onClick={sacola.abrir} className="order-3 flex flex-1 active:opacity-60">
          <Item ativo={false}>
            <span className="relative">
              <ShoppingBag className="size-[20px]" strokeWidth={1.25} />
              {sacola.quantidade > 0 && (
                <span key={sacola.pulo} className="absolute -right-2.5 -top-1.5 grid min-w-4 animate-pulo place-items-center rounded-full bg-chocolate px-1 text-[9px] font-medium tracking-normal text-creme">
                  {sacola.quantidade}
                </span>
              )}
            </span>
            Sacola
          </Item>
        </button>
      </div>
    </nav>
  );
}
