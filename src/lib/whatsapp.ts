import { formatarMoeda } from "./formatacao";

export type ItemSacola = {
  chave: string;
  produtoId: string;
  nome: string;
  preco: number;
  foto: string | null;
  tamanho: string | null;
  cor: string | null;
  variacao?: { id: string; nome: string } | null;
  quantidade: number;
};

export function linkWhatsapp(numero: string, mensagem: string) {
  return `https://wa.me/${numero}?text=${encodeURIComponent(mensagem)}`;
}

export function telefoneBonito(numero: string) {
  const n = numero.replace(/^55/, "");
  return `(${n.slice(0, 2)}) ${n.slice(2, n.length - 4)}-${n.slice(-4)}`;
}

function detalhes(item: Pick<ItemSacola, "tamanho" | "cor" | "variacao">) {
  return [item.variacao?.nome, item.tamanho && (/ml$/i.test(item.tamanho) ? item.tamanho : `Tam. ${item.tamanho}`), item.cor && `Cor ${item.cor}`].filter(Boolean);
}

// Mensagem que chega no WhatsApp da loja: só as peças, limpa, com o que importa em negrito.
// O código (ex.: #K7Q2) é o mesmo do pedido na gestão.
export function mensagemDoPedido(itens: ItemSacola[], codigo?: string) {
  const blocos = itens.map((i) =>
    [`*${i.quantidade > 1 ? `${i.quantidade}x ` : ""}${i.nome}*`, [...detalhes(i), formatarMoeda(i.preco * i.quantidade)].join(" · ")].join("\n"),
  );
  const total = itens.reduce((soma, i) => soma + i.preco * i.quantidade, 0);
  return [
    "Oi, Vanuza! ✨",
    "Quero fazer um pedido pelo catálogo:",
    "",
    blocos.join("\n\n"),
    "",
    `*Total: ${formatarMoeda(total)}*`,
    ...(codigo ? [`Pedido #${codigo}`] : []),
    "",
    "Ainda tem disponível?",
  ].join("\n");
}

export function mensagemDeUmProduto(item: Pick<ItemSacola, "nome" | "preco" | "tamanho" | "cor" | "variacao" | "quantidade">, codigo?: string) {
  return [
    "Oi, Vanuza! ✨",
    "Tenho interesse nesta peça:",
    "",
    `*${item.nome}*`,
    [...detalhes(item), formatarMoeda(item.preco)].join(" · "),
    ...(codigo ? ["", `Pedido #${codigo}`] : []),
    "",
    "Ainda tem disponível?",
  ].join("\n");
}

export function enderecoDoSite() {
  return (process.env.NEXT_PUBLIC_SITE_URL ?? "https://vanuza-loja.vercel.app").replace(/\/$/, "");
}
