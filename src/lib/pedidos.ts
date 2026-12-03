// Pedidos feitos pelo site: código curto que vai na mensagem e o registro para a gestão.
import type { ItemSacola } from "./whatsapp";

// Sem letras e números que se confundem (O e 0, I e 1).
const LETRAS = "ABCDEFGHJKMNPQRSTUVWXYZ23456789";

export function novoCodigo() {
  const valores = crypto.getRandomValues(new Uint32Array(4));
  return [...valores].map((v) => LETRAS[v % LETRAS.length]).join("");
}

// Guarda o pedido sem atrasar a ida para o WhatsApp (keepalive: segue mesmo trocando de página).
export function registrarPedido(codigo: string, itens: Pick<ItemSacola, "produtoId" | "tamanho" | "cor" | "variacao" | "quantidade">[]) {
  const url = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const chave = process.env.NEXT_PUBLIC_SUPABASE_PUBLISHABLE_KEY;
  if (!url || !chave) return;
  fetch(`${url}/rest/v1/rpc/registrar_pedido`, {
    method: "POST",
    keepalive: true,
    headers: { "Content-Type": "application/json", apikey: chave, Authorization: `Bearer ${chave}` },
    body: JSON.stringify({
      p_codigo: codigo,
      p_itens: itens.map((i) => ({ produto_id: i.produtoId, variacao: i.variacao?.id ?? null, tamanho: i.tamanho, cor: i.cor, quantidade: i.quantidade })),
    }),
  }).catch(() => {});
}

export type ItemPedido = {
  produto_id: string;
  nome: string;
  variacao?: string | null;
  foto: string | null;
  tamanho: string | null;
  cor: string | null;
  quantidade: number;
  preco: number;
};

export type Pedido = {
  id: string;
  codigo: string;
  itens: ItemPedido[];
  total: number;
  situacao: "novo" | "vendido" | "nao_fechou";
  cliente: string | null;
  observacao: string | null;
  estoque_baixado: boolean;
  criado_em: string;
};

export const SITUACOES_PEDIDO: Record<Pedido["situacao"], string> = {
  novo: "Novo",
  vendido: "Vendido",
  nao_fechou: "Não fechou",
};
