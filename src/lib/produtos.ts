import { hojeISO } from "./formatacao";

export type Departamento = "beleza" | "moda";

export type Categoria = {
  id: string;
  nome: string;
  slug: string;
  icone: string;
  ordem: number;
  ativa: boolean;
  departamento: Departamento;
  pai_id: string | null;
};

export const DEPARTAMENTOS: { id: Departamento; nome: string }[] = [
  { id: "beleza", nome: "Beleza" },
  { id: "moda", nome: "Moda" },
];

export type Tema = { id: string; nome: string; slug: string; icone: string; ativo: boolean; ordem: number };

// Uma opção do produto (fragrância, cor, modelo): foto e preço próprios são opcionais.
// foto: a principal da opção; fotos: as outras dela (fotos de campanha). Todas também ficam em produto.fotos.
export type Variacao = { id: string; nome: string; preco: number | null; foto: string | null; fotos?: string[]; esgotado: boolean };

export type Publico = "ela" | "ele" | "infantil" | "unissex";
export const PUBLICOS: { id: Publico; nome: string }[] = [
  { id: "ela", nome: "Ela" },
  { id: "ele", nome: "Ele" },
  { id: "infantil", nome: "Infantil" },
  { id: "unissex", nome: "Unissex" },
];

export type Produto = {
  id: string;
  nome: string;
  descricao: string | null;
  categoria_id: string | null;
  categorias_extras: string[];
  publico: Publico[];
  marca: string | null;
  temas: string[];
  nome_variacoes: string | null;
  variacoes: Variacao[];
  preco: number;
  preco_promocional: number | null;
  promocao_ate: string | null;
  tamanhos: string[];
  cores: string[];
  quantidade: number | null;
  esgotado: boolean;
  visivel: boolean;
  destaque: boolean;
  fotos: string[];
  criado_em: string;
  atualizado_em: string;
};

export type Loja = {
  nome: string;
  frase: string;
  whatsapp: string;
  endereco: string;
  instagram: string | null;
  horario: string | null;
};

export const LOJA_PADRAO: Loja = {
  nome: "Vanuza Empreendimentos",
  frase: "Mais que moda, é você!",
  whatsapp: "5592991124806",
  endereco: "Rua Louro, nº 02, Honório Roldão, Presidente Figueiredo (AM)",
  instagram: null,
  horario: null,
};

// Sem categorias_extras: para quando a migração de 03/12/2026 ainda não rodou no banco.
export const COLUNAS_PRODUTO_BASE =
  "id, nome, descricao, categoria_id, preco, preco_promocional, promocao_ate, tamanhos, cores, quantidade, esgotado, visivel, destaque, fotos, criado_em, atualizado_em";
export const COLUNAS_PRODUTO_EXTRAS = `${COLUNAS_PRODUTO_BASE}, categorias_extras`;
export const COLUNAS_PRODUTO = `${COLUNAS_PRODUTO_EXTRAS}, publico, marca, temas, nome_variacoes, variacoes`;
// Do mais novo para o mais antigo: se o banco ainda não tem uma coluna, tenta a lista anterior.
export const COLUNAS_PRODUTO_TENTATIVAS = [COLUNAS_PRODUTO, COLUNAS_PRODUTO_EXTRAS, COLUNAS_PRODUTO_BASE];
export const COLUNAS_CATEGORIA = "id, nome, slug, icone, ordem, ativa, departamento, pai_id";
export const COLUNAS_CATEGORIA_TENTATIVAS = [COLUNAS_CATEGORIA, "id, nome, slug, icone, ordem, ativa"];

// Erro do banco quando falta uma coluna ou tabela (migração ainda não rodou).
export function faltaNoBanco(erro: { message?: string; code?: string } | null) {
  return Boolean(erro && (["42703", "42P01", "PGRST204", "PGRST205"].includes(erro.code ?? "") || /column|does not exist|schema cache/i.test(erro.message ?? "")));
}

// Erro do banco quando a coluna categorias_extras ainda não existe.
export function semColunaDeExtras(erro: { message?: string; code?: string } | null) {
  return Boolean(erro && (erro.code === "42703" || /categorias_extras/.test(erro.message ?? "")));
}

// Todas as categorias do produto: a principal primeiro, depois as extras.
export function categoriasDoProduto(p: Pick<Produto, "categoria_id" | "categorias_extras">) {
  return [p.categoria_id, ...(p.categorias_extras ?? [])].filter((id): id is string => Boolean(id));
}

export function estaNaCategoria(p: Pick<Produto, "categoria_id" | "categorias_extras">, id: string) {
  return p.categoria_id === id || (p.categorias_extras ?? []).includes(id);
}

// Supabase devolve numeric como texto em alguns casos: normaliza.
export function normalizarProduto(linha: Record<string, unknown>): Produto {
  const p = linha as unknown as Produto;
  return {
    ...p,
    preco: Number(p.preco),
    preco_promocional: p.preco_promocional == null ? null : Number(p.preco_promocional),
    categorias_extras: p.categorias_extras ?? [],
    publico: p.publico ?? [],
    marca: p.marca ?? null,
    temas: p.temas ?? [],
    nome_variacoes: p.nome_variacoes ?? null,
    variacoes: (p.variacoes ?? []).map((v) => ({ ...v, preco: v.preco == null ? null : Number(v.preco), foto: v.foto ?? null, fotos: Array.isArray(v.fotos) ? v.fotos : [], esgotado: Boolean(v.esgotado) })),
    tamanhos: p.tamanhos ?? [],
    cores: p.cores ?? [],
    fotos: p.fotos ?? [],
  };
}

export function emPromocao(p: Pick<Produto, "preco_promocional" | "promocao_ate" | "preco">, hoje = hojeISO()) {
  return (
    p.preco_promocional != null &&
    p.preco_promocional < p.preco &&
    (p.promocao_ate == null || p.promocao_ate >= hoje)
  );
}

export function precoAtual(p: Produto, hoje = hojeISO()) {
  return emPromocao(p, hoje) ? (p.preco_promocional as number) : p.preco;
}

export function descontoPercentual(p: Produto) {
  if (p.preco_promocional == null) return 0;
  return Math.round((1 - p.preco_promocional / p.preco) * 100);
}

// Novo: cadastrado nos últimos 10 dias.
export function ehNovo(p: Produto, agora = Date.now()) {
  return agora - new Date(p.criado_em).getTime() < 10 * 24 * 60 * 60 * 1000;
}

export function ultimasPecas(p: Produto) {
  return !p.esgotado && p.quantidade != null && p.quantidade > 0 && p.quantidade <= 2;
}

export function urlFoto(caminho: string | undefined, mini = false) {
  if (!caminho) return null;
  // Fotos que eu subo junto com o site (pasta public/fotos-catalogo): já são um endereço.
  if (caminho.startsWith("/") || caminho.startsWith("http")) return mini ? caminhoDaMiniatura(caminho) : caminho;
  const base = process.env.NEXT_PUBLIC_SUPABASE_URL;
  const arquivo = mini ? caminhoDaMiniatura(caminho) : caminho;
  return `${base}/storage/v1/object/public/produtos/${arquivo}`;
}

// "abc/123.webp" -> "abc/123-mini.webp"
export function caminhoDaMiniatura(caminho: string) {
  return caminho.replace(/(\.\w+)$/, "-mini$1");
}

export function slugificar(texto: string) {
  return texto
    .normalize("NFD")
    .replace(/[̀-ͯ]/g, "")
    .toLowerCase()
    .replace(/[^a-z0-9]+/g, "-")
    .replace(/^-+|-+$/g, "")
    .slice(0, 40);
}

export const ATALHOS_TAMANHOS: { nome: string; valores: string[] }[] = [
  { nome: "Roupa", valores: ["PP", "P", "M", "G", "GG", "XG"] },
  { nome: "Plus", valores: ["G1", "G2", "G3", "G4"] },
  { nome: "Calçado", valores: ["33", "34", "35", "36", "37", "38", "39", "40", "41", "42", "43", "44"] },
  { nome: "Infantil", valores: ["RN", "1", "2", "4", "6", "8", "10", "12", "14", "16"] },
  { nome: "Jeans", valores: ["36", "38", "40", "42", "44", "46", "48"] },
  {
    nome: "ml",
    valores: ["5 ml", "10 ml", "15 ml", "25 ml", "30 ml", "50 ml", "60 ml", "75 ml", "80 ml", "90 ml", "100 ml", "120 ml", "150 ml", "200 ml", "250 ml", "300 ml", "500 ml"],
  },
];

// "Volume" quando as opções são em ml (perfume, cabelo...); senão, "Tamanho".
export function nomeDasOpcoes(tamanhos: string[]) {
  return tamanhos.length > 0 && tamanhos.every((t) => /\d\s*ml$/i.test(t.trim())) ? "Volume" : "Tamanho";
}

// Qual grupo de tamanhos abre primeiro no cadastro, pela categoria.
export function grupoDeTamanhoDaCategoria(icone: string) {
  const nome = { perfume: "ml", batom: "ml", cabelo: "ml", sapato: "Calçado", tenis: "Calçado", infantil: "Infantil" }[icone];
  const i = ATALHOS_TAMANHOS.findIndex((g) => g.nome === nome);
  return i < 0 ? 0 : i;
}

export function normalizarCategoria(c: Record<string, unknown>): Categoria {
  const x = c as unknown as Categoria;
  return { ...x, departamento: x.departamento ?? departamentoPeloNome(x.slug), pai_id: x.pai_id ?? null };
}

// Antes da migração do menu: roupas, calçados e bolsas são Moda.
export function departamentoPeloNome(slug: string): Departamento {
  return /^(feminino|masculino|calcados|bolsas|moda|roupas|acessorios)/.test(slug) ? "moda" : "beleza";
}

// Preço de uma opção: o dela (ou o do produto), com o mesmo desconto da promoção do produto.
export function precoDaVariacao(p: Produto, v: Variacao | null | undefined, hoje = hojeISO()) {
  const base = v?.preco ?? p.preco;
  if (!emPromocao(p, hoje)) return base;
  return Math.round(base * ((p.preco_promocional as number) / p.preco) * 100) / 100;
}

export function precoCheioDaVariacao(p: Produto, v: Variacao | null | undefined) {
  return v?.preco ?? p.preco;
}

// Para o cartão: o menor preço entre as opções disponíveis, e se elas têm preços diferentes.
export function faixaDePreco(p: Produto, hoje = hojeISO()) {
  const opcoes = p.variacoes.filter((v) => !v.esgotado);
  if (!opcoes.length) return { minimo: precoAtual(p, hoje), variado: false };
  const precos = opcoes.map((v) => precoDaVariacao(p, v, hoje));
  return { minimo: Math.min(...precos), variado: new Set(precos).size > 1 };
}

// Esgotado de verdade: o produto, ou todas as opções dele.
export function produtoEsgotado(p: Produto) {
  return p.esgotado || (p.variacoes.length > 0 && p.variacoes.every((v) => v.esgotado));
}

export function categoriasDoDepartamento(categorias: Categoria[], d: Departamento) {
  return categorias.filter((c) => c.departamento === d && !c.pai_id);
}

export function subcategorias(categorias: Categoria[], paiId: string) {
  return categorias.filter((c) => c.pai_id === paiId);
}

// O produto está na categoria ou numa subcategoria dela.
export function estaNaCategoriaOuFilhas(p: Pick<Produto, "categoria_id" | "categorias_extras">, c: Categoria, todas: Categoria[]) {
  const ids = [c.id, ...subcategorias(todas, c.id).map((s) => s.id)];
  return ids.some((id) => estaNaCategoria(p, id));
}

export function estaNoDepartamento(p: Pick<Produto, "categoria_id" | "categorias_extras">, d: Departamento, todas: Categoria[]) {
  return categoriasDoProduto(p).some((id) => todas.find((c) => c.id === id)?.departamento === d);
}

// Nomes sugeridos para o grupo de opções, e o plural de cada um ("4 fragrâncias").
export const NOMES_DE_OPCOES: [string, string][] = [
  ["Fragrância", "fragrâncias"],
  ["Cor", "cores"],
  ["Tamanho", "tamanhos"],
  ["Volume", "volumes"],
  ["Modelo", "modelos"],
  ["Tom", "tons"],
  ["Sabor", "sabores"],
  ["Opção", "opções"],
];

export function quantasOpcoes(p: Pick<Produto, "variacoes" | "nome_variacoes">) {
  const nome = (p.nome_variacoes || "Opção").trim();
  const plural = NOMES_DE_OPCOES.find(([s]) => s.toLowerCase() === nome.toLowerCase())?.[1] ?? nome.toLowerCase();
  return `${p.variacoes.length} ${plural}`;
}

// Catálogo: cada opção de um produto vira um cartão próprio (ex.: "Kaiak · Aventura" e
// "Kaiak · Vai dar onda"), ligados entre si pela página do produto. O cadastro continua um só.
export type ItemCatalogo = Produto & { chave: string; opcao?: string; nomeBase?: string };

// Fotos de uma opção: as dela primeiro e depois as do produto que não são de outra opção.
// Opção sem foto própria não pega a foto de outra fragrância (ficaria a mesma foto em produtos diferentes).
export function fotosDaOpcao(p: Produto, v: Variacao) {
  const proprias = [v.foto, ...(v.fotos ?? [])].filter((f): f is string => Boolean(f));
  const algumaTemFoto = p.variacoes.some((o) => o.foto);
  if (!proprias.length && algumaTemFoto) return [];
  const deOutras = new Set(p.variacoes.filter((o) => o.id !== v.id).flatMap((o) => [o.foto, ...(o.fotos ?? [])]));
  return [...new Set([...proprias, ...p.fotos.filter((f) => !deOutras.has(f))])];
}

// Uma foto de campanha (as produzidas) do produto, para banners: as extras das opções
// ou as fotos depois da capa; senão, a capa.
export function fotoDeCampanha(p: Produto) {
  const principais = new Set(p.variacoes.map((v) => v.foto));
  const extras = [...p.variacoes.flatMap((v) => v.fotos ?? []), ...p.fotos.slice(1).filter((f) => !principais.has(f))];
  return extras[0] ?? null;
}

// Todas as fotos do produto, com as das opções (para a galeria trocar de foto ao escolher a opção).
export function todasAsFotos(p: Produto) {
  return [...new Set([...p.fotos, ...p.variacoes.flatMap((v) => [v.foto, ...(v.fotos ?? [])]).filter((f): f is string => Boolean(f))])];
}

export function expandirOpcoes(produtos: Produto[], hoje = hojeISO()): ItemCatalogo[] {
  return produtos.flatMap((p): ItemCatalogo[] => {
    if (!p.variacoes.length) return [{ ...p, chave: p.id }];
    const promo = emPromocao(p, hoje);
    // No catálogo só entram as opções com foto (as outras aparecem dentro do produto).
    const algumaTemFoto = p.variacoes.some((v) => v.foto);
    return p.variacoes.filter((v) => !algumaTemFoto || v.foto).map((v) => {
      const base = v.preco ?? p.preco;
      return {
        ...p,
        chave: `${p.id}:${v.id}`,
        opcao: v.id,
        nomeBase: p.nome,
        nome: `${p.nome} · ${v.nome}`,
        fotos: fotosDaOpcao(p, v),
        preco: base,
        preco_promocional: promo ? Math.round(base * ((p.preco_promocional as number) / p.preco) * 100) / 100 : null,
        esgotado: p.esgotado || v.esgotado,
        variacoes: [],
      };
    });
  });
}

export function hrefDoProduto(p: Produto & { opcao?: string }) {
  return p.opcao ? `/produto/${p.id}?opcao=${encodeURIComponent(p.opcao)}` : `/produto/${p.id}`;
}

export function chaveDoCartao(p: Produto & { chave?: string }) {
  return p.chave ?? p.id;
}
