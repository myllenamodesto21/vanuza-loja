import { formatarMoeda } from "./formatacao";

export type ItemSacola = {
  chave: string;
  produtoId: string;
  nome: string;
  preco: number;
  foto: string | null;
  tamanho: string | null;
  cor: string | null;
  quantidade: number;
};

export function linkWhatsapp(numero: string, mensagem: string) {
  return `https://wa.me/${numero}?text=${encodeURIComponent(mensagem)}`;
}

export function telefoneBonito(numero: string) {
  const n = numero.replace(/^55/, "");
  return `(${n.slice(0, 2)}) ${n.slice(2, n.length - 4)}-${n.slice(-4)}`;
}

function detalhes(item: Pick<ItemSacola, "tamanho" | "cor">) {
  return [item.tamanho && (/ml$/i.test(item.tamanho) ? item.tamanho : `Tam. ${item.tamanho}`), item.cor && `Cor ${item.cor}`].filter(Boolean);
}

function linkCurto(site: string, id: string) {
  return `${site.replace(/^https?:\/\//, "")}/produto/${id}`;
}

// Mensagem que chega no WhatsApp da loja: limpa, com o que importa em negrito.
export function mensagemDoPedido(itens: ItemSacola[], site: string) {
  const blocos = itens.map((i) =>
    [
      `*${i.quantidade > 1 ? `${i.quantidade}x ` : ""}${i.nome}*`,
      [...detalhes(i), formatarMoeda(i.preco * i.quantidade)].join(" · "),
      linkCurto(site, i.produtoId),
    ].join("\n"),
  );
  const total = itens.reduce((soma, i) => soma + i.preco * i.quantidade, 0);
  return ["Oi, Vanuza! ✨", "Quero fazer um pedido pelo catálogo:", "", blocos.join("\n\n"), "", `*Total: ${formatarMoeda(total)}*`, "", "Ainda tem disponível?"].join("\n");
}

export function mensagemDeUmProduto(
  item: Pick<ItemSacola, "nome" | "preco" | "tamanho" | "cor" | "produtoId">,
  site: string,
) {
  return [
    "Oi, Vanuza! ✨",
    "Tenho interesse nesta peça:",
    "",
    `*${item.nome}*`,
    [...detalhes(item), formatarMoeda(item.preco)].join(" · "),
    linkCurto(site, item.produtoId),
    "",
    "Ainda tem disponível?",
  ].join("\n");
}

export function enderecoDoSite() {
  return (process.env.NEXT_PUBLIC_SITE_URL ?? "https://vanuza-loja.vercel.app").replace(/\/$/, "");
}
