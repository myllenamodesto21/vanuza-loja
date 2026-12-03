import Link from "next/link";

import { descontoPercentual, ehNovo, emPromocao, produtoEsgotado, quantasOpcoes, ultimasPecas, chaveDoCartao, hrefDoProduto, type Produto } from "@/lib/produtos";
import { cn } from "@/lib/utils";

import { FotoProduto } from "./foto-produto";
import { Preco } from "./preco";

export function Selos({ produto }: { produto: Produto }) {
  const selos: { texto: string; classe: string }[] = [];
  if (produtoEsgotado(produto)) selos.push({ texto: "Esgotado", classe: "bg-chocolate/85 text-creme" });
  else {
    if (emPromocao(produto)) selos.push({ texto: `-${descontoPercentual(produto)}%`, classe: "bg-promo text-white" });
    if (ehNovo(produto)) selos.push({ texto: "Novo", classe: "bg-creme/95 text-chocolate" });
    if (ultimasPecas(produto)) selos.push({ texto: "Últimas peças", classe: "bg-creme/95 text-promo" });
  }
  if (!selos.length) return null;
  return (
    <div className="pointer-events-none absolute left-2 top-2 flex flex-col items-start gap-1">
      {selos.map((s) => (
        <span key={s.texto} className={cn("rounded-[3px] px-2 py-[3px] text-[9.5px] font-medium uppercase tracking-[0.14em] backdrop-blur", s.classe)}>
          {s.texto}
        </span>
      ))}
    </div>
  );
}

export function CartaoProduto({ produto, indice = 0, escuro = false }: { produto: Produto; indice?: number; escuro?: boolean }) {
  return (
    <Link
      href={hrefDoProduto(produto)}
      className="group block animate-surgir"
      style={{ animationDelay: `${Math.min(indice, 8) * 45}ms` }}
    >
      <div className={cn("relative overflow-hidden rounded-md", escuro ? "ring-1 ring-white/10" : "")}>
        <FotoProduto
          caminho={produto.fotos[0]}
          nome={produto.nome}
          prioridade={indice < 4}
          className={cn(
            "aspect-[4/5] w-full transition duration-500 group-hover:scale-[1.04] group-active:scale-[0.98]",
            produtoEsgotado(produto) && "opacity-55 grayscale-[35%]",
          )}
        />
        <Selos produto={produto} />
        {produto.variacoes.length > 1 ? (
          <span className="absolute bottom-2 right-2 rounded-[3px] bg-creme/90 px-1.5 py-[3px] text-[9.5px] uppercase tracking-[0.12em] text-chocolate backdrop-blur">
            {quantasOpcoes(produto)}
          </span>
        ) : produto.fotos.length > 1 && (
          <span className="absolute bottom-2 right-2 rounded-[3px] bg-chocolate/55 px-1.5 py-[3px] text-[9.5px] uppercase tracking-[0.12em] text-creme backdrop-blur">
            {produto.fotos.length} fotos
          </span>
        )}
      </div>
      <div className="px-0.5 pt-2.5">
        <h3 className={cn("line-clamp-2 text-[13px] leading-snug tracking-[0.01em]", escuro ? "text-creme/85" : "text-chocolate/80")}>{produto.nome}</h3>
        <div className="mt-1">
          <Preco produto={produto} escuro={escuro} />
        </div>
      </div>
    </Link>
  );
}

export function GradeProdutos({ produtos }: { produtos: Produto[] }) {
  return (
    <div className="grid grid-cols-2 gap-x-3 gap-y-6 sm:grid-cols-3 lg:grid-cols-4 xl:grid-cols-5">
      {produtos.map((p, i) => (
        <CartaoProduto key={chaveDoCartao(p)} produto={p} indice={i} />
      ))}
    </div>
  );
}
