"use client";

import { Check, ChevronDown, Loader2, MessageCircleQuestion, RotateCcw, Trash2, X } from "@/components/icones";
import Link from "next/link";
import { useRouter, useSearchParams } from "next/navigation";
import { Suspense, useState } from "react";

import { TopoGestao } from "@/components/gestao/casca";
import { classeCampo } from "@/components/gestao/campos";
import { useGestao } from "@/components/gestao/provedor";
import { FotoProduto } from "@/components/loja/foto-produto";
import { formatarMoeda, formatarQuando } from "@/lib/formatacao";
import { excluirPedido, marcarPedido, salvarDetalhesPedido } from "@/lib/gestao";
import { SITUACOES_PEDIDO, type Pedido } from "@/lib/pedidos";
import { cn } from "@/lib/utils";

const ABAS = [
  { id: "novo", nome: "Novos" },
  { id: "vendido", nome: "Vendidos" },
  { id: "nao_fechou", nome: "Não fecharam" },
  { id: "todos", nome: "Todos" },
] as const;

const COR_SITUACAO: Record<Pedido["situacao"], string> = {
  novo: "bg-rose/30 text-chocolate",
  vendido: "bg-chocolate text-creme",
  nao_fechou: "bg-linho/70 text-cacau",
};

function CartaoPedido({ pedido }: { pedido: Pedido }) {
  const { produtos, recarregar, avisar } = useGestao();
  const [aberto, setAberto] = useState(pedido.situacao === "novo");
  const [ocupado, setOcupado] = useState(false);
  const [cliente, setCliente] = useState(pedido.cliente ?? "");
  const [obs, setObs] = useState(pedido.observacao ?? "");
  const contaEstoque = pedido.itens.some((i) => produtos.find((p) => p.id === i.produto_id)?.quantidade != null);
  const pecas = pedido.itens.reduce((s, i) => s + i.quantidade, 0);

  async function marcar(situacao: Pedido["situacao"]) {
    setOcupado(true);
    try {
      await marcarPedido(pedido.id, situacao);
      await recarregar();
      avisar(
        situacao === "vendido"
          ? contaEstoque && !pedido.estoque_baixado
            ? "Vendido! Estoque atualizado."
            : "Vendido!"
          : situacao === "nao_fechou"
            ? "Marcado como não fechou."
            : "Voltou para novos.",
      );
    } catch (e) {
      avisar((e as Error).message, "erro");
    } finally {
      setOcupado(false);
    }
  }

  async function salvarDetalhes() {
    if ((cliente.trim() || null) === pedido.cliente && (obs.trim() || null) === pedido.observacao) return;
    try {
      await salvarDetalhesPedido(pedido.id, { cliente: cliente.trim() || null, observacao: obs.trim() || null });
      await recarregar();
      avisar("Anotado!");
    } catch (e) {
      avisar((e as Error).message, "erro");
    }
  }

  async function excluir() {
    if (!confirm(`Apagar o pedido #${pedido.codigo}? O estoque não volta.`)) return;
    try {
      await excluirPedido(pedido.id);
      await recarregar();
      avisar("Pedido apagado.");
    } catch (e) {
      avisar((e as Error).message, "erro");
    }
  }

  return (
    <li className="overflow-hidden rounded-2xl bg-white/70 ring-1 ring-linho/60">
      <button type="button" onClick={() => setAberto((a) => !a)} className="flex w-full items-center gap-3 p-3 text-left">
        <div className="flex -space-x-3">
          {pedido.itens.slice(0, 3).map((i, n) => (
            <FotoProduto key={n} caminho={i.foto ?? undefined} nome="" className="h-14 w-11 rounded-lg ring-2 ring-white" />
          ))}
        </div>
        <span className="min-w-0 flex-1">
          <span className="flex items-center gap-2">
            <span className="font-medium">#{pedido.codigo}</span>
            <span className={cn("rounded-full px-2 py-0.5 text-[10.5px]", COR_SITUACAO[pedido.situacao])}>{SITUACOES_PEDIDO[pedido.situacao]}</span>
          </span>
          <span className="block truncate text-xs text-cacau">
            {formatarQuando(pedido.criado_em)} · {pecas} {pecas === 1 ? "peça" : "peças"}
            {pedido.cliente && ` · ${pedido.cliente}`}
          </span>
        </span>
        <span className="text-right">
          <span className="block font-semibold">{formatarMoeda(pedido.total)}</span>
          <ChevronDown className={cn("ml-auto size-4 text-cacau transition", aberto && "rotate-180")} />
        </span>
      </button>

      {aberto && (
        <div className="animate-surgir border-t border-linho/70 p-3">
          <ul className="space-y-2.5">
            {pedido.itens.map((i, n) => (
              <li key={n} className="flex items-center gap-3">
                <FotoProduto caminho={i.foto ?? undefined} nome="" className="h-14 w-11 shrink-0 rounded-lg" />
                <span className="min-w-0 flex-1">
                  <Link href={`/gestao/produtos/${i.produto_id}`} className="line-clamp-2 text-sm leading-snug">
                    {i.quantidade > 1 && `${i.quantidade}x `}
                    {i.nome}
                  </Link>
                  <span className="text-xs text-cacau">{[i.variacao, i.tamanho, i.cor].filter(Boolean).join(" · ") || "sem tamanho"}</span>
                </span>
                <span className="text-sm">{formatarMoeda(i.preco * i.quantidade)}</span>
              </li>
            ))}
          </ul>

          <div className="mt-3 space-y-2">
            <input value={cliente} onChange={(e) => setCliente(e.target.value)} onBlur={salvarDetalhes} maxLength={80} placeholder="Nome da cliente (opcional)" className={cn(classeCampo, "h-11 text-sm")} />
            <input value={obs} onChange={(e) => setObs(e.target.value)} onBlur={salvarDetalhes} maxLength={500} placeholder="Anotação (entrega, pagamento...)" className={cn(classeCampo, "h-11 text-sm")} />
          </div>

          <div className="mt-3 grid grid-cols-2 gap-2">
            {pedido.situacao !== "vendido" && (
              <button type="button" disabled={ocupado} onClick={() => marcar("vendido")} className="flex h-12 items-center justify-center gap-2 rounded-full bg-chocolate text-sm text-creme disabled:opacity-60">
                {ocupado ? <Loader2 className="size-4 animate-spin" /> : <Check className="size-4" />} Vendido
              </button>
            )}
            {pedido.situacao !== "nao_fechou" && (
              <button type="button" disabled={ocupado} onClick={() => marcar("nao_fechou")} className="flex h-12 items-center justify-center gap-2 rounded-full bg-areia text-sm disabled:opacity-60">
                <X className="size-4" /> Não fechou
              </button>
            )}
            {pedido.situacao !== "novo" && (
              <button type="button" disabled={ocupado} onClick={() => marcar("novo")} className="flex h-12 items-center justify-center gap-2 rounded-full bg-areia text-sm disabled:opacity-60">
                <RotateCcw className="size-4" /> Voltar para novos
              </button>
            )}
          </div>
          {pedido.situacao !== "vendido" && contaEstoque && (
            <p className="mt-2 text-center text-[11px] text-cacau">Ao marcar vendido, as peças saem do estoque.</p>
          )}
          <button type="button" onClick={excluir} className="mx-auto mt-2 flex h-9 items-center gap-1.5 text-xs text-cacau">
            <Trash2 className="size-3.5" /> Apagar pedido
          </button>
        </div>
      )}
    </li>
  );
}

function Pedidos() {
  const { pedidos } = useGestao();
  const router = useRouter();
  const params = useSearchParams();
  const aba = (ABAS.find((a) => a.id === params.get("aba"))?.id ?? "novo") as (typeof ABAS)[number]["id"];
  const lista = aba === "todos" ? pedidos : pedidos.filter((p) => p.situacao === aba);
  const novos = pedidos.filter((p) => p.situacao === "novo").length;
  const vendidosNoMes = pedidos.filter((p) => p.situacao === "vendido" && p.criado_em.slice(0, 7) === new Date().toISOString().slice(0, 7));

  return (
    <div className="pb-barra px-4">
      <TopoGestao titulo="Pedidos" />
      <p className="-mt-1 mb-4 text-sm text-cacau">
        Tudo o que as clientes mandaram pelo WhatsApp a partir do site. O número (#K7Q2) é o mesmo que aparece na mensagem.
      </p>

      {vendidosNoMes.length > 0 && (
        <div className="mb-4 flex items-center justify-between rounded-2xl bg-chocolate px-4 py-3 text-creme">
          <span className="text-sm text-creme/80">Vendido pelo site neste mês</span>
          <span className="font-semibold">{formatarMoeda(vendidosNoMes.reduce((s, p) => s + p.total, 0))}</span>
        </div>
      )}

      <div className="sem-rolagem -mx-4 mb-3 flex gap-2 overflow-x-auto px-4">
        {ABAS.map((a) => (
          <button
            key={a.id}
            type="button"
            onClick={() => router.replace(a.id === "novo" ? "/gestao/pedidos" : `/gestao/pedidos?aba=${a.id}`, { scroll: false })}
            className={cn("h-9 shrink-0 rounded-full px-4 text-[13px]", aba === a.id ? "bg-chocolate text-creme" : "bg-white/70 text-cacau ring-1 ring-inset ring-linho")}
          >
            {a.nome}
            {a.id === "novo" && novos > 0 && ` (${novos})`}
          </button>
        ))}
      </div>

      {lista.length === 0 ? (
        <div className="flex flex-col items-center gap-2 rounded-3xl bg-areia/60 px-6 py-10 text-center text-cacau">
          <MessageCircleQuestion className="size-7 text-cobre" strokeWidth={1.4} />
          {aba === "novo" ? "Nenhum pedido novo por enquanto." : "Nada por aqui."}
        </div>
      ) : (
        <ul className="space-y-2.5">
          {lista.map((p) => (
            <CartaoPedido key={p.id + p.situacao} pedido={p} />
          ))}
        </ul>
      )}
    </div>
  );
}

export default function PaginaPedidos() {
  return (
    <Suspense>
      <Pedidos />
    </Suspense>
  );
}
