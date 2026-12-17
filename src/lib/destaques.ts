import {
  chaveDoCartao,
  estaNaCategoriaOuFilhas,
  produtoEsgotado,
  todasAsFotos,
  type Categoria,
  type Produto,
} from "./produtos";

// Capas dos destaques do início: só fotos bonitas (de campanha, das marcas) ou capas montadas
// com as fotos das peças em molduras. A foto crua de produto com fundo branco fica só nos cartões de produto.

export function ehFotoDeCampanha(foto: string | null | undefined): foto is string {
  return Boolean(foto) && (/-campanha\.\w+$/.test(foto as string) || (foto as string).startsWith("/banners/"));
}

export function campanhaDoProduto(p: Produto) {
  return todasAsFotos(p).find(ehFotoDeCampanha) ?? null;
}

// As fotos de campanha mais bonitas, na ordem em que entram no banner do topo (todas em pé, 4:5).
// A Una Nude fica de fora porque é a capa da porta "Beleza", logo abaixo.
const MAIS_BONITAS = [
  "eudora-diva",
  "natura-biografia-caminhos",
  "natura-homem-sagaz",
  "eudora-joias",
  "natura-ekos-oleo-baunilha",
  "egeo-dolce",
  "natura-luna-fascinante",
  "natura-tododia-noites-de-verao",
  "eudora-royal",
  "natura-una-blush",
].map((nome) => `/fotos-catalogo/${nome}-campanha.webp`);

// Capa de cada categoria de beleza no início (foto de campanha que combina com ela).
export const CAPA_DA_CATEGORIA: Record<string, string> = {
  perfumaria: "/fotos-catalogo/natura-luna-confiante-campanha.webp",
  "corpo-e-banho": "/fotos-catalogo/natura-tododia-manga-rosa-campanha.webp",
  cabelos: "/banners/cabelos-quadrado.webp",
  infantil: "/banners/infantil-quadrado.webp",
  "kits-e-presentes": "/fotos-catalogo/niina-campanha.webp",
};

export const CAPA_BELEZA = "/banners/perfumaria-quadrado.webp";

// Peças para montar uma capa: as marcadas como destaque primeiro, sem repetir foto.
export function fotosParaCapa(produtos: Produto[], quantas = 3, evitar = new Set<string>()) {
  const disponiveis = produtos.filter((p) => !produtoEsgotado(p));
  const ordem = [...disponiveis.filter((p) => p.destaque), ...disponiveis];
  const fotos: string[] = [];
  for (const p of ordem) {
    const f = todasAsFotos(p).find((x) => !ehFotoDeCampanha(x));
    if (f && !fotos.includes(f) && !evitar.has(f)) fotos.push(f);
    if (fotos.length === quantas) break;
  }
  return fotos;
}

export type Destaque =
  | { tipo: "campanha"; chave: string; foto: string; produto: Produto }
  | { tipo: "montado"; chave: string; fotos: string[]; categoria: Categoria; quantas: number; manuscrito: string; titulo: string; frase: string };

// Textos dos banners montados de moda.
const TEXTOS_MODA: Record<string, { manuscrito: string; titulo: string; frase: string }> = {
  feminino: { manuscrito: "Moda", titulo: "Looks que valorizam você", frase: "Vestidos, conjuntos e peças para cada ocasião." },
  bolsas: { manuscrito: "Bolsas", titulo: "O toque final do look", frase: "Para levar tudo o que importa, com charme." },
  masculino: { manuscrito: "Ele", titulo: "Estilo para o dia a dia", frase: "Peças confortáveis e bonitas para ele." },
  infantil: { manuscrito: "Kids", titulo: "Para os pequenos", frase: "Conforto e fofura para brincar e passear." },
  calcados: { manuscrito: "Passos", titulo: "Do passeio à festa", frase: "O par certo para cada momento." },
};

function textosDe(c: Categoria) {
  return (
    TEXTOS_MODA[c.slug] ??
    (/sand|salto|cal[cç]|t[eê]nis|sapat/i.test(c.slug)
      ? TEXTOS_MODA.calcados
      : { manuscrito: "Moda", titulo: c.nome, frase: `Peças de ${c.nome.toLowerCase()} escolhidas com carinho.` })
  );
}

// Banner do topo: as fotos de campanha mais bonitas da beleza, intercaladas com banners
// montados de moda (as peças da loja em molduras, uma categoria por banner).
export function montarDestaques(produtos: Produto[], categorias: Categoria[], moda: Produto[]): Destaque[] {
  const campanhas: Destaque[] = [];
  for (const foto of MAIS_BONITAS) {
    const produto = produtos.find((p) => !produtoEsgotado(p) && todasAsFotos(p).includes(foto));
    if (produto) campanhas.push({ tipo: "campanha", chave: `c-${chaveDoCartao(produto)}`, foto, produto });
    if (campanhas.length === 5) break;
  }

  const usadas = new Set<string>();
  const montados: Destaque[] = categorias
    .filter((c) => c.departamento === "moda" && !c.pai_id)
    .map((c) => ({ categoria: c, pecas: moda.filter((p) => estaNaCategoriaOuFilhas(p, c, categorias)) }))
    .map((m) => ({ ...m, fotos: fotosParaCapa(m.pecas, 3) }))
    .filter((m) => m.fotos.length >= 3)
    // Bolsas sempre entra (ela pediu); depois as categorias com mais peças.
    .sort((a, b) => Number(b.categoria.slug === "bolsas") - Number(a.categoria.slug === "bolsas") || b.pecas.length - a.pecas.length)
    .slice(0, 3)
    .sort((a, b) => b.pecas.length - a.pecas.length)
    .map(({ categoria, pecas }) => {
      const fotos = fotosParaCapa(pecas, 3, usadas);
      fotos.forEach((f) => usadas.add(f));
      return { tipo: "montado" as const, chave: `m-${categoria.id}`, fotos, categoria, quantas: pecas.length, ...textosDe(categoria) };
    })
    .filter((m) => m.fotos.length >= 3);

  // Campanha, moda, campanha, campanha, moda...
  const lista: Destaque[] = [];
  let c = 0;
  let m = 0;
  while (c < campanhas.length || m < montados.length) {
    if (c < campanhas.length) lista.push(campanhas[c++]);
    if (m < montados.length) lista.push(montados[m++]);
    if (c < campanhas.length) lista.push(campanhas[c++]);
  }
  return lista;
}
