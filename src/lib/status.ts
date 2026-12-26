// Monta a imagem do status do WhatsApp (1080 x 1920) no próprio celular.

import { formatarMoeda } from "./formatacao";
import { CAMINHO_WHATSAPP } from "@/components/loja/icone-whatsapp";

import { descontoPercentual, ehNovo, emPromocao, faixaDePreco, ultimasPecas, urlFoto, type Loja, type Produto } from "./produtos";
import { telefoneBonito } from "./whatsapp";

const L = 1080;
const A = 1920;

export function fonteDaVariavel(nome: string, reserva: string) {
  const valor = getComputedStyle(document.documentElement).getPropertyValue(nome).trim();
  return valor || reserva;
}

export function carregarImagem(src: string): Promise<HTMLImageElement> {
  return new Promise((resolver, rejeitar) => {
    const img = new Image();
    img.crossOrigin = "anonymous";
    img.onload = () => resolver(img);
    img.onerror = () => rejeitar(new Error("Não deu para carregar a foto."));
    img.src = src;
  });
}

function retanguloArredondado(ctx: CanvasRenderingContext2D, x: number, y: number, w: number, h: number, r: number) {
  ctx.beginPath();
  ctx.moveTo(x + r, y);
  ctx.arcTo(x + w, y, x + w, y + h, r);
  ctx.arcTo(x + w, y + h, x, y + h, r);
  ctx.arcTo(x, y + h, x, y, r);
  ctx.arcTo(x, y, x + w, y, r);
  ctx.closePath();
}

function cobrir(ctx: CanvasRenderingContext2D, img: HTMLImageElement, x: number, y: number, w: number, h: number) {
  const escala = Math.max(w / img.naturalWidth, h / img.naturalHeight);
  const sw = w / escala;
  const sh = h / escala;
  const sx = (img.naturalWidth - sw) / 2;
  const sy = (img.naturalHeight - sh) / 2;
  ctx.drawImage(img, sx, sy, sw, sh, x, y, w, h);
}

export function quebrarLinhas(ctx: CanvasRenderingContext2D, texto: string, largura: number, maxLinhas: number) {
  const palavras = texto.split(/\s+/);
  const linhas: string[] = [];
  let atual = "";
  for (const p of palavras) {
    const teste = atual ? `${atual} ${p}` : p;
    if (ctx.measureText(teste).width > largura && atual) {
      linhas.push(atual);
      atual = p;
    } else atual = teste;
  }
  if (atual) linhas.push(atual);
  if (linhas.length > maxLinhas) {
    const cortadas = linhas.slice(0, maxLinhas);
    cortadas[maxLinhas - 1] = cortadas[maxLinhas - 1].replace(/\s*\S*$/, "") + "…";
    return cortadas;
  }
  return linhas;
}

// Espaçamento entre letras, desenhado letra a letra (funciona em todo navegador).
export function textoEspacado(ctx: CanvasRenderingContext2D, texto: string, x: number, y: number, espaco: number, alinhar: "left" | "center" | "right" = "left") {
  const larguras = [...texto].map((c) => ctx.measureText(c).width);
  const total = larguras.reduce((s, w) => s + w, 0) + espaco * (texto.length - 1);
  let cx = alinhar === "center" ? x - total / 2 : alinhar === "right" ? x - total : x;
  const antes = ctx.textAlign;
  ctx.textAlign = "left";
  [...texto].forEach((c, i) => {
    ctx.fillText(c, cx, y);
    cx += larguras[i] + espaco;
  });
  ctx.textAlign = antes;
  return total;
}

export const COR = {
  marfim: "#f8f5f0",
  areia: "#f0e9e1",
  linho: "#e2d8cc",
  bronze: "#9a7657",
  cafe: "#2b211c",
  taupe: "#6e6157",
  vinho: "#8b3a3a",
};

// Selo sobre a foto: desconto, novidade ou últimas peças (x, y: canto de cima à esquerda).
export function desenharSelo(ctx: CanvasRenderingContext2D, produto: Produto, corpo: string, x: number, y: number) {
  const selo = emPromocao(produto)
    ? { texto: `${descontoPercentual(produto)}% OFF`, fundo: COR.vinho, cor: "#fff" }
    : ehNovo(produto)
      ? { texto: "NOVIDADE", fundo: COR.marfim, cor: COR.cafe }
      : ultimasPecas(produto)
        ? { texto: "ÚLTIMAS PEÇAS", fundo: COR.marfim, cor: COR.vinho }
        : null;
  if (!selo) return;
  ctx.font = `500 30px ${corpo}`;
  const larg = [...selo.texto].reduce((s, c) => s + ctx.measureText(c).width, 0) + 5 * (selo.texto.length - 1);
  ctx.fillStyle = selo.fundo;
  retanguloArredondado(ctx, x, y, larg + 56, 64, 6);
  ctx.fill();
  ctx.fillStyle = selo.cor;
  textoEspacado(ctx, selo.texto, x + 28, y + 43, 5);
}

// Preço em destaque; na promoção, o preço antigo riscado ao lado.
export function desenharPreco(ctx: CanvasRenderingContext2D, produto: Produto, titulo: string, corpo: string, x: number, y: number, tamanho: number) {
  const promo = emPromocao(produto);
  const { minimo, variado } = faixaDePreco(produto);
  let xPreco = x;
  if (variado) {
    ctx.font = `400 34px ${corpo}`;
    ctx.fillStyle = COR.taupe;
    ctx.fillText("a partir de", x, y - 6);
    xPreco = x + ctx.measureText("a partir de ").width + 6;
  }
  ctx.font = `400 ${tamanho}px ${titulo}`;
  ctx.fillStyle = promo ? COR.vinho : COR.cafe;
  const atual = formatarMoeda(minimo);
  ctx.fillText(atual, xPreco, y);
  if (promo && !variado) {
    const xa = xPreco + ctx.measureText(atual).width + 30;
    ctx.font = `400 38px ${corpo}`;
    ctx.fillStyle = COR.taupe;
    const antigo = formatarMoeda(produto.preco);
    ctx.fillText(antigo, xa, y - 6);
    ctx.fillRect(xa, y - 19, ctx.measureText(antigo).width, 2.5);
  }
}

export function nomeParaArquivo(produto: Produto) {
  return produto.nome
    .normalize("NFD")
    .replace(/[\u0300-\u036f]/g, "")
    .replace(/[^a-zA-Z0-9]+/g, "-")
    .toLowerCase()
    .slice(0, 40);
}

export async function arquivoJpeg(canvas: HTMLCanvasElement, nome: string) {
  const blob: Blob = await new Promise((resolver, rejeitar) =>
    canvas.toBlob((b) => (b ? resolver(b) : rejeitar(new Error("Falhou ao gerar a imagem."))), "image/jpeg", 0.92),
  );
  return new File([blob], `${nome}.jpg`, { type: "image/jpeg" });
}

// Status do WhatsApp (1080 x 1920): a foto em 4:5 no alto, do jeito que foi tirada, e embaixo
// um painel limpo com o nome, o preço em destaque, as opções e o WhatsApp da loja.
export async function gerarImagemStatus(produto: Produto, loja: Loja, categoria?: string): Promise<File> {
  const titulo = fonteDaVariavel("--fonte-titulo", "system-ui, sans-serif");
  const corpo = fonteDaVariavel("--fonte-corpo", "system-ui, sans-serif");
  await Promise.all([
    document.fonts.load(`300 64px ${titulo}`),
    document.fonts.load(`400 96px ${titulo}`),
    document.fonts.load(`500 40px ${corpo}`),
    document.fonts.load(`400 30px ${corpo}`),
  ]).catch(() => {});

  const canvas = document.createElement("canvas");
  canvas.width = L;
  canvas.height = A;
  const ctx = canvas.getContext("2d")!;
  ctx.fillStyle = COR.marfim;
  ctx.fillRect(0, 0, L, A);

  // Foto (4:5, largura inteira).
  const FH = 1350;
  const src = urlFoto(produto.fotos[0]);
  if (src) {
    cobrir(ctx, await carregarImagem(src), 0, 0, L, FH);
  } else {
    ctx.fillStyle = COR.areia;
    ctx.fillRect(0, 0, L, FH);
    const logo = await carregarImagem("/marca.png");
    ctx.globalAlpha = 0.3;
    ctx.drawImage(logo, L / 2 - 230, FH / 2 - 230, 460, 460);
    ctx.globalAlpha = 1;
  }

  // Assinatura da loja no alto, sobre um véu suave.
  const veu = ctx.createLinearGradient(0, 0, 0, 300);
  veu.addColorStop(0, "rgba(43,33,28,0.5)");
  veu.addColorStop(1, "rgba(43,33,28,0)");
  ctx.fillStyle = veu;
  ctx.fillRect(0, 0, L, 300);
  ctx.fillStyle = "#fff";
  ctx.font = `300 46px ${titulo}`;
  textoEspacado(ctx, "VANUZA", L / 2, 118, 18, "center");
  ctx.font = `400 15px ${corpo}`;
  ctx.globalAlpha = 0.85;
  textoEspacado(ctx, "EMPREENDIMENTOS", L / 2, 156, 7, "center");
  ctx.globalAlpha = 1;

  // Selo de destaque na foto.
  desenharSelo(ctx, produto, corpo, 80, FH - 104);

  // Painel de informações, centralizado na altura entre a foto e o rodapé.
  const M = 80;
  const RODAPE = 1806;
  ctx.font = `300 62px ${titulo}`;
  const linhas = quebrarLinhas(ctx, produto.nome, L - 2 * M, 2);
  const altCategoria = categoria ? 72 : 0;
  const altNome = (linhas.length - 1) * 72;
  const altPreco = 100;
  // Caixinhas: as opções (fragrâncias, cores) ou, sem elas, os tamanhos/ml.
  const opcoes = produto.variacoes.length ? produto.variacoes.filter((v) => !v.esgotado).map((v) => v.nome) : produto.tamanhos;
  const comOpcoes = opcoes.length > 0;
  const altOpcoes = comOpcoes ? 46 + 54 : 0;
  const conteudo = 24 + altCategoria + 46 + altNome + altPreco + altOpcoes;
  const livre = RODAPE - 40 - FH - conteudo;
  let y = FH + 40 + Math.max(0, livre / 2) + 24;
  if (categoria) {
    ctx.fillStyle = COR.bronze;
    ctx.font = `500 24px ${corpo}`;
    textoEspacado(ctx, categoria.toUpperCase(), M, y, 6);
    y += altCategoria;
  }
  y += 22;

  ctx.fillStyle = COR.cafe;
  ctx.font = `300 62px ${titulo}`;
  linhas.forEach((linha, i) => ctx.fillText(linha, M, y + i * 72));
  y += altNome + altPreco;

  desenharPreco(ctx, produto, titulo, corpo, M, y, 92);

  // Opções (tamanhos ou ml) em caixinhas de traço fino.
  if (comOpcoes) {
    y += 46;
    ctx.font = `400 27px ${corpo}`;
    ctx.lineWidth = 2;
    ctx.strokeStyle = COR.linho;
    let x = M;
    for (const t of opcoes) {
      const w = Math.max(60, ctx.measureText(t).width + 36);
      if (x + w > L - M) {
        ctx.fillStyle = COR.taupe;
        ctx.fillText("…", x + 4, y + 37);
        break;
      }
      retanguloArredondado(ctx, x, y, w, 54, 5);
      ctx.stroke();
      ctx.fillStyle = COR.cafe;
      ctx.textAlign = "center";
      ctx.fillText(t, x + w / 2, y + 37);
      ctx.textAlign = "left";
      x += w + 12;
    }
  }

  // Rodapé: traço fino e o WhatsApp.
  ctx.fillStyle = COR.linho;
  ctx.fillRect(M, RODAPE, L - 2 * M, 2);
  ctx.save();
  ctx.translate(M, RODAPE + 44);
  ctx.scale(44 / 24, 44 / 24);
  ctx.fillStyle = COR.bronze;
  ctx.fill(new Path2D(CAMINHO_WHATSAPP));
  ctx.restore();
  ctx.fillStyle = COR.cafe;
  ctx.font = `500 36px ${corpo}`;
  ctx.fillText(telefoneBonito(loja.whatsapp), M + 64, RODAPE + 79);
  ctx.fillStyle = COR.taupe;
  ctx.font = `400 21px ${corpo}`;
  textoEspacado(ctx, "PEÇA PELO WHATSAPP", L - M, RODAPE + 75, 4, "right");

  return arquivoJpeg(canvas, `vanuza-${nomeParaArquivo(produto)}`);
}

// Abre o "compartilhar" do celular com as imagens (WhatsApp > Meu status).
// Sem esse recurso (computador), baixa as imagens.
export async function compartilharImagens(arquivos: File[]) {
  const dados = { files: arquivos };
  if (navigator.canShare?.(dados)) {
    try {
      await navigator.share(dados);
      return "compartilhou" as const;
    } catch (erro) {
      if ((erro as Error).name === "AbortError") return "cancelou" as const;
    }
  }
  for (const arquivo of arquivos) {
    const url = URL.createObjectURL(arquivo);
    const a = document.createElement("a");
    a.href = url;
    a.download = arquivo.name;
    a.click();
    setTimeout(() => URL.revokeObjectURL(url), 2000);
  }
  return "baixou" as const;
}
