import "server-only";

import { cache } from "react";

import { CATEGORIAS_DEMO, PRODUTOS_DEMO, TEMAS_DEMO } from "./demonstracao";
import {
  COLUNAS_CATEGORIA_TENTATIVAS,
  COLUNAS_PRODUTO_TENTATIVAS,
  LOJA_PADRAO,
  expandirOpcoes,
  faltaNoBanco,
  normalizarCategoria,
  normalizarProduto,
  type Categoria,
  type Loja,
  type Produto,
  type Tema,
} from "./produtos";
import { supabaseConfigurado } from "./supabase/config";
import { supabasePublico } from "./supabase/publico";

// Leituras do catálogo para as páginas públicas. Sem Supabase configurado (ambiente local),
// mostra produtos de demonstração para dar para ver o visual. Se o banco ainda não tem uma
// coluna nova (migração não rodou), lê com a lista de colunas anterior, sem sumir nada.

type Resposta = { data: unknown; error: { message?: string; code?: string } | null };

async function comTentativas(tentativas: string[], ler: (colunas: string) => PromiseLike<Resposta>) {
  let ultima: Resposta = { data: null, error: null };
  for (const colunas of tentativas) {
    ultima = await ler(colunas);
    if (!faltaNoBanco(ultima.error)) break;
  }
  return ((ultima.error ? [] : ultima.data) ?? []) as Record<string, unknown>[];
}

export const obterLoja = cache(async (): Promise<Loja> => {
  if (!supabaseConfigurado()) return LOJA_PADRAO;
  const { data } = await supabasePublico()
    .from("loja")
    .select("nome, frase, whatsapp, endereco, instagram, horario")
    .eq("id", 1)
    .maybeSingle();
  return (data as Loja | null) ?? LOJA_PADRAO;
});

export const listarCategorias = cache(async (): Promise<Categoria[]> => {
  if (!supabaseConfigurado()) return CATEGORIAS_DEMO;
  const linhas = await comTentativas(COLUNAS_CATEGORIA_TENTATIVAS, (colunas) =>
    supabasePublico().from("categorias").select(colunas).eq("ativa", true).order("ordem"),
  );
  return linhas.map(normalizarCategoria);
});

export const listarTemas = cache(async (): Promise<Tema[]> => {
  if (!supabaseConfigurado()) return TEMAS_DEMO;
  const { data, error } = await supabasePublico().from("temas").select("id, nome, slug, icone, ativo, ordem").eq("ativo", true).order("ordem");
  return error ? [] : ((data ?? []) as Tema[]);
});

export const listarProdutos = cache(async (): Promise<Produto[]> => {
  if (!supabaseConfigurado()) return PRODUTOS_DEMO;
  const linhas = await comTentativas(COLUNAS_PRODUTO_TENTATIVAS, (colunas) =>
    supabasePublico().from("produtos").select(colunas).eq("visivel", true).order("criado_em", { ascending: false }).limit(1000),
  );
  return linhas.map(normalizarProduto);
});

// O catálogo das listas: cada opção de um produto aparece como um cartão próprio.
export const listarCatalogo = cache(async () => expandirOpcoes(await listarProdutos()));

export const obterProduto = cache(async (id: string): Promise<Produto | null> => {
  if (!/^[0-9a-f-]{36}$/i.test(id)) return null;
  const produtos = await listarProdutos();
  return produtos.find((p) => p.id === id) ?? null;
});
