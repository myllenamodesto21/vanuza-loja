// Post do Instagram (1080 x 1350, 4:5) e as legendas padrão, montados no próprio celular.

import { formatarDiaMes, formatarMoeda } from "./formatacao";
import { ehNovo, emPromocao, faixaDePreco, nomeDasOpcoes, ultimasPecas, urlFoto, type Loja, type Produto } from "./produtos";
import { arquivoJpeg, carregarImagem, COR, desenharPreco, desenharSelo, fonteDaVariavel, nomeParaArquivo, quebrarLinhas, textoEspacado } from "./status";
import { telefoneBonito } from "./whatsapp";

export type ModeloLegenda = "vitrine" | "novidade" | "promocao" | "ultimas" | "presente";

// Para mudar as frases das legendas, é só mexer aqui.
const MODELOS: Record<ModeloLegenda, { nome: string; abertura: string; fecho: string }> = {
  vitrine: { nome: "Vitrine", abertura: "Olha que lindo! ✨", fecho: "Gostou? Chama a gente no WhatsApp e garanta o seu." },
  novidade: { nome: "Novidade", abertura: "Acabou de chegar! ✨", fecho: "Chama a gente no WhatsApp e garanta o seu." },
  promocao: { nome: "Promoção", abertura: "Promoção na loja! 🤎", fecho: "Aproveite e peça pelo WhatsApp." },
  ultimas: { nome: "Últimas peças", abertura: "Últimas peças! ⏳", fecho: "Chama no WhatsApp antes que acabe." },
  presente: { nome: "Presente", abertura: "Que tal um presente especial? 🎁", fecho: "Chama a gente no WhatsApp e escolha o seu." },
};

// Promoção e últimas peças só aparecem quando são verdade para o produto.
export function modelosDoProduto(p: Produto): { id: ModeloLegenda; nome: string }[] {
  return (Object.keys(MODELOS) as ModeloLegenda[])
    .filter((id) => (id !== "promocao" || emPromocao(p)) && (id !== "ultimas" || ultimasPecas(p)))
    .map((id) => ({ id, nome: MODELOS[id].nome }));
}

export function modeloSugerido(p: Produto): ModeloLegenda {
  if (emPromocao(p)) return "promocao";
  if (ehNovo(p)) return "novidade";
  if (ultimasPecas(p)) return "ultimas";
  return "vitrine";
}

function hashtag(texto: string) {
  const limpo = texto.normalize("NFD").replace(/[\u0300-\u036f]/g, "").replace(/[^a-zA-Z0-9]/g, "").toLowerCase();
  return limpo && `#${limpo}`;
}

export function legendaPadrao(p: Produto, loja: Loja, modelo: ModeloLegenda, categoria?: string) {
  const { abertura, fecho } = MODELOS[modelo];
  const { minimo, variado } = faixaDePreco(p);
  const promo = emPromocao(p);
  const preco =
    promo && !variado
      ? `De ${formatarMoeda(p.preco)} por ${formatarMoeda(minimo)}`
      : `${variado ? "A partir de " : ""}${formatarMoeda(minimo)}`;
  // O Instagram aceita poucas hashtags por post: no máximo 5.
  const tags = [...new Set([loja.nome, p.marca ?? "", categoria ?? "", "Presidente Figueiredo"].map(hashtag).filter(Boolean))].slice(0, 5);
  const detalhes = [
    p.nome,
    preco,
    promo && p.promocao_ate && `Promoção até ${formatarDiaMes(p.promocao_ate)}`,
    p.tamanhos.length > 0 && `${nomeDasOpcoes(p.tamanhos)}: ${p.tamanhos.join(", ")}`,
    p.cores.length > 0 && `Cores: ${p.cores.join(", ")}`,
  ].filter(Boolean);
  return [abertura, "", ...detalhes, "", fecho, `📲 ${telefoneBonito(loja.whatsapp)}`, `📍 ${loja.endereco}`, "", tags.join(" ")].join("\n");
}

export async function gerarImagemInstagram(produto: Produto): Promise<File> {
  const L = 1080;
  const A = 1350;
  const FH = 1080;
  const M = 64;
  const titulo = fonteDaVariavel("--fonte-titulo", "system-ui, sans-serif");
  const corpo = fonteDaVariavel("--fonte-corpo", "system-ui, sans-serif");
  await Promise.all([
    document.fonts.load(`300 50px ${titulo}`),
    document.fonts.load(`400 78px ${titulo}`),
    document.fonts.load(`500 30px ${corpo}`),
    document.fonts.load(`400 38px ${corpo}`),
  ]).catch(() => {});

  const canvas = document.createElement("canvas");
  canvas.width = L;
  canvas.height = A;
  const ctx = canvas.getContext("2d")!;
  ctx.fillStyle = COR.marfim;
  ctx.fillRect(0, 0, L, A);

  // Foto quadrada na largura toda. Se sobra altura, corta mais embaixo do que em cima (rosto de modelo).
  const src = urlFoto(produto.fotos[0]);
  if (!src) throw new Error(`${produto.nome} está sem foto.`);
  const img = await carregarImagem(src);
  const lado = Math.min(img.naturalWidth, img.naturalHeight);
  ctx.drawImage(img, (img.naturalWidth - lado) / 2, (img.naturalHeight - lado) * 0.4, lado, lado, 0, 0, L, FH);
  desenharSelo(ctx, produto, corpo, M, FH - 96);

  // Painel: nome (até 2 linhas), preço e a assinatura da loja.
  ctx.font = `300 50px ${titulo}`;
  const linhas = quebrarLinhas(ctx, produto.nome, L - 2 * M, 2);
  const altura = 38 + (linhas.length - 1) * 58 + 92;
  let y = FH + (A - FH - altura) / 2 + 38;
  ctx.fillStyle = COR.cafe;
  linhas.forEach((linha, i) => ctx.fillText(linha, M, y + i * 58));
  y += (linhas.length - 1) * 58 + 92;
  desenharPreco(ctx, produto, titulo, corpo, M, y, 78);
  ctx.fillStyle = COR.bronze;
  ctx.font = `300 30px ${titulo}`;
  textoEspacado(ctx, "VANUZA", L - M, y - 4, 10, "right");

  return arquivoJpeg(canvas, `instagram-${nomeParaArquivo(produto)}`);
}

export async function copiarTexto(texto: string) {
  try {
    await navigator.clipboard.writeText(texto);
    return true;
  } catch {
    return false;
  }
}
