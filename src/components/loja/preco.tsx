import { formatarMoeda } from "@/lib/formatacao";
import { emPromocao, faixaDePreco, type Produto } from "@/lib/produtos";
import { cn } from "@/lib/utils";

export function Preco({ produto, grande = false, escuro = false }: { produto: Produto; grande?: boolean; escuro?: boolean }) {
  const promo = emPromocao(produto);
  const { minimo, variado } = faixaDePreco(produto);
  return (
    <div className={cn("flex flex-wrap items-baseline gap-x-2", grande && "gap-x-3")}>
      {variado && <span className={cn("text-[11px]", escuro ? "text-creme/60" : "text-cacau")}>a partir de</span>}
      {promo && !variado && (
        <span className={cn("line-through", escuro ? "text-creme/55" : "text-cacau/70", grande ? "text-base" : "text-xs")}>
          {formatarMoeda(produto.preco)}
        </span>
      )}
      <span
        className={cn(
          "font-semibold tracking-tight",
          promo ? (escuro ? "text-[#e7c2b3]" : "text-promo") : escuro ? "text-creme" : "text-chocolate",
          grande ? "text-[28px] font-medium" : "text-[14.5px]",
        )}
      >
        {formatarMoeda(minimo)}
      </span>
    </div>
  );
}
