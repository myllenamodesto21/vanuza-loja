"use client";

import { Search, SlidersHorizontal, X } from "@/components/icones";
import { useEffect, useMemo, useState } from "react";

import { semAcento } from "@/lib/formatacao";
import {
  emPromocao,
  estaNaCategoriaOuFilhas,
  faixaDePreco,
  produtoEsgotado,
  PUBLICOS,
  type Categoria,
  type Produto,
  type Publico,
  type Tema,
} from "@/lib/produtos";
import { cn } from "@/lib/utils";

import { GradeProdutos } from "./cartao-produto";

const ORDENS = [
  { id: "novos", nome: "Novidades" },
  { id: "menor", nome: "Menor preço" },
  { id: "maior", nome: "Maior preço" },
  { id: "promo", nome: "Promoções primeiro" },
] as const;
type Ordem = (typeof ORDENS)[number]["id"];

export type FiltrosIniciais = { q?: string; categoria?: string; publico?: string; marca?: string; tema?: string };

function Chip({ ativo, onClick, children }: { ativo: boolean; onClick: () => void; children: React.ReactNode }) {
  return (
    <button
      type="button"
      onClick={onClick}
      className={cn(
        "h-9 shrink-0 rounded-[4px] px-3.5 text-[12.5px] transition active:scale-95",
        ativo ? "bg-chocolate text-creme" : "text-cacau ring-1 ring-inset ring-linho",
      )}
    >
      {children}
    </button>
  );
}

function Grupo({ titulo, children }: { titulo: string; children: React.ReactNode }) {
  return (
    <div>
      <p className="mb-2 text-xs uppercase tracking-[0.18em] text-cacau">{titulo}</p>
      <div className="flex flex-wrap gap-2">{children}</div>
    </div>
  );
}

const alternar = <T,>(atual: T | null, valor: T) => (atual === valor ? null : valor);

export function ListaFiltrada({
  produtos,
  categorias,
  todasCategorias = categorias ?? [],
  temas = [],
  comBusca = false,
  iniciais = {},
}: {
  produtos: Produto[];
  categorias?: Categoria[]; // as que viram chips no alto (ex.: subcategorias)
  todasCategorias?: Categoria[];
  temas?: Tema[];
  comBusca?: boolean;
  iniciais?: FiltrosIniciais;
}) {
  const [busca, setBusca] = useState(iniciais.q ?? "");
  const [categoria, setCategoria] = useState<string | null>(categorias?.find((c) => c.slug === iniciais.categoria)?.id ?? null);
  const [publico, setPublico] = useState<Publico | null>((PUBLICOS.find((p) => p.id === iniciais.publico)?.id as Publico) ?? null);
  const [marca, setMarca] = useState<string | null>(iniciais.marca ?? null);
  const [tema, setTema] = useState<string | null>(temas.find((t) => t.slug === iniciais.tema)?.id ?? null);
  const [ordem, setOrdem] = useState<Ordem>("novos");
  const [tamanho, setTamanho] = useState<string | null>(null);
  const [soDisponiveis, setSoDisponiveis] = useState(false);
  const [filtrosAbertos, setFiltrosAbertos] = useState(false);

  // O endereço guarda os filtros: voltar e compartilhar o link mantêm a escolha.
  useEffect(() => {
    const url = new URL(window.location.href);
    const pares: [string, string | null][] = [
      ["q", busca.trim() || null],
      ["categoria", categorias?.find((c) => c.id === categoria)?.slug ?? null],
      ["publico", publico],
      ["marca", marca],
      ["tema", temas.find((t) => t.id === tema)?.slug ?? null],
    ];
    pares.forEach(([k, v]) => (v ? url.searchParams.set(k, v) : url.searchParams.delete(k)));
    if (url.href !== window.location.href) window.history.replaceState(window.history.state, "", url);
  }, [busca, categoria, publico, marca, tema, categorias, temas]);

  const tamanhos = useMemo(() => [...new Set(produtos.flatMap((p) => p.tamanhos))], [produtos]);
  const marcas = useMemo(() => [...new Set(produtos.map((p) => p.marca).filter((m): m is string => Boolean(m)))].sort(), [produtos]);
  const publicos = useMemo(() => PUBLICOS.filter((x) => produtos.some((p) => p.publico.includes(x.id))), [produtos]);
  const temasComProdutos = useMemo(() => temas.filter((t) => produtos.some((p) => p.temas.includes(t.id))), [temas, produtos]);

  const lista = useMemo(() => {
    const termo = semAcento(busca.trim());
    const cat = todasCategorias.find((c) => c.id === categoria);
    const filtrados = produtos.filter(
      (p) =>
        (!termo || semAcento(`${p.nome} ${p.marca ?? ""} ${p.descricao ?? ""} ${p.cores.join(" ")} ${p.variacoes.map((v) => v.nome).join(" ")}`).includes(termo)) &&
        (!cat || estaNaCategoriaOuFilhas(p, cat, todasCategorias)) &&
        (!publico || p.publico.includes(publico) || p.publico.includes("unissex")) &&
        (!marca || (p.marca ? semAcento(p.marca) === semAcento(marca) : semAcento(p.nome).includes(semAcento(marca)))) &&
        (!tema || p.temas.includes(tema)) &&
        (!tamanho || p.tamanhos.includes(tamanho)) &&
        (!soDisponiveis || !produtoEsgotado(p)),
    );
    const preco = (p: Produto) => faixaDePreco(p).minimo;
    const ordenados = [...filtrados];
    if (ordem === "menor") ordenados.sort((a, b) => preco(a) - preco(b));
    if (ordem === "maior") ordenados.sort((a, b) => preco(b) - preco(a));
    if (ordem === "promo") ordenados.sort((a, b) => Number(emPromocao(b)) - Number(emPromocao(a)));
    // Esgotados sempre no fim.
    return ordenados.sort((a, b) => Number(produtoEsgotado(a)) - Number(produtoEsgotado(b)));
  }, [produtos, busca, categoria, publico, marca, tema, tamanho, ordem, soDisponiveis, todasCategorias]);

  const filtrosAtivos = [tamanho, soDisponiveis || null, ordem !== "novos" || null, publico, marca, tema].filter(Boolean).length;
  const ativos = [
    publico && { nome: `Para ${PUBLICOS.find((p) => p.id === publico)?.nome.toLowerCase()}`, limpar: () => setPublico(null) },
    marca && { nome: marca, limpar: () => setMarca(null) },
    tema && { nome: temas.find((t) => t.id === tema)?.nome ?? "Tema", limpar: () => setTema(null) },
    tamanho && { nome: tamanho, limpar: () => setTamanho(null) },
  ].filter((x): x is { nome: string; limpar: () => void } => Boolean(x));

  return (
    <div>
      <div className="sticky top-16 z-30 -mx-4 bg-creme/90 px-4 pb-3 pt-1 backdrop-blur-xl">
        {comBusca && (
          <label className="mb-3 flex h-12 items-center gap-2 rounded-[4px] bg-white/60 px-4 ring-1 ring-linho focus-within:ring-chocolate/50">
            <Search className="size-[18px] text-cacau" />
            <input
              type="search"
              value={busca}
              onChange={(e) => setBusca(e.target.value)}
              placeholder="Buscar perfume, kit, vestido..."
              className="h-full flex-1 bg-transparent text-[15px] outline-none placeholder:text-cacau/60"
              enterKeyHint="search"
            />
            {busca && (
              <button type="button" onClick={() => setBusca("")} aria-label="Limpar busca">
                <X className="size-4 text-cacau" />
              </button>
            )}
          </label>
        )}
        <div className="sem-rolagem -mx-4 flex gap-2 overflow-x-auto px-4">
          <button
            type="button"
            onClick={() => setFiltrosAbertos((a) => !a)}
            className={cn(
              "flex h-9 shrink-0 items-center gap-1.5 rounded-[4px] px-3.5 text-[12.5px] ring-1 ring-inset transition active:scale-95",
              filtrosAbertos || filtrosAtivos ? "text-chocolate ring-chocolate/60" : "text-cacau ring-linho",
            )}
          >
            <SlidersHorizontal className="size-4" />
            Filtrar{filtrosAtivos ? ` (${filtrosAtivos})` : ""}
          </button>
          {categorias?.map((c) => (
            <Chip key={c.id} ativo={categoria === c.id} onClick={() => setCategoria((a) => alternar(a, c.id))}>
              {c.nome}
            </Chip>
          ))}
        </div>
        {ativos.length > 0 && !filtrosAbertos && (
          <div className="mt-2 flex flex-wrap gap-1.5">
            {ativos.map((a) => (
              <button key={a.nome} type="button" onClick={a.limpar} className="flex h-7 items-center gap-1 rounded-[3px] bg-areia px-2.5 text-[11.5px] text-chocolate">
                {a.nome} <X className="size-3" />
              </button>
            ))}
          </div>
        )}
        {filtrosAbertos && (
          <div className="mt-3 max-h-[calc(100svh-21.5rem)] animate-surgir md:max-h-[60svh] space-y-4 overflow-y-auto rounded-md bg-white/70 p-4 ring-1 ring-linho">
            <Grupo titulo="Ordenar">
              {ORDENS.map((o) => (
                <Chip key={o.id} ativo={ordem === o.id} onClick={() => setOrdem(o.id)}>
                  {o.nome}
                </Chip>
              ))}
            </Grupo>
            {publicos.length > 0 && (
              <Grupo titulo="Para quem">
                {publicos.map((x) => (
                  <Chip key={x.id} ativo={publico === x.id} onClick={() => setPublico((a) => alternar(a, x.id))}>
                    {x.nome}
                  </Chip>
                ))}
              </Grupo>
            )}
            {marcas.length > 0 && (
              <Grupo titulo="Marca">
                {marcas.map((m) => (
                  <Chip key={m} ativo={marca === m} onClick={() => setMarca((a) => alternar(a, m))}>
                    {m}
                  </Chip>
                ))}
              </Grupo>
            )}
            {temasComProdutos.length > 0 && (
              <Grupo titulo="Tema">
                {temasComProdutos.map((t) => (
                  <Chip key={t.id} ativo={tema === t.id} onClick={() => setTema((a) => alternar(a, t.id))}>
                    {t.nome}
                  </Chip>
                ))}
              </Grupo>
            )}
            {tamanhos.length > 0 && (
              <Grupo titulo="Tamanho ou volume">
                {tamanhos.map((t) => (
                  <Chip key={t} ativo={tamanho === t} onClick={() => setTamanho((a) => alternar(a, t))}>
                    {t}
                  </Chip>
                ))}
              </Grupo>
            )}
            <label className="flex items-center justify-between gap-3 text-sm">
              Só o que tem disponível
              <input type="checkbox" checked={soDisponiveis} onChange={(e) => setSoDisponiveis(e.target.checked)} className="size-5 accent-cobre" />
            </label>
            <button type="button" onClick={() => setFiltrosAbertos(false)} className="h-11 w-full rounded-[4px] bg-chocolate text-[12px] uppercase tracking-[0.14em] text-creme">
              Ver {lista.length} {lista.length === 1 ? "produto" : "produtos"}
            </button>
          </div>
        )}
      </div>

      <p className="mb-3 mt-1 text-xs text-cacau">
        {lista.length} {lista.length === 1 ? "produto" : "produtos"}
      </p>
      {lista.length ? (
        <GradeProdutos produtos={lista} />
      ) : (
        <div className="rounded-md border border-linho px-6 py-12 text-center text-cacau">
          Nada encontrado por aqui. Tente outro filtro ou chame a Vanuza no WhatsApp.
        </div>
      )}
    </div>
  );
}
