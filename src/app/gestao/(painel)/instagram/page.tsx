"use client";

import { Copy, Download, Instagram, Loader2 } from "@/components/icones";
import { useSearchParams } from "next/navigation";
import { Suspense, useEffect, useRef, useState } from "react";

import { Pilula } from "@/components/gestao/campos";
import { TopoGestao } from "@/components/gestao/casca";
import { useGestao } from "@/components/gestao/provedor";
import { SeletorProdutos } from "@/components/gestao/seletor-produtos";
import { copiarTexto, gerarImagemInstagram, legendaPadrao, modelosDoProduto, modeloSugerido, type ModeloLegenda } from "@/lib/instagram";
import { chaveDoCartao, expandirOpcoes, type ItemCatalogo } from "@/lib/produtos";
import { compartilharImagens } from "@/lib/status";

const MAXIMO = 10;

type Post = { produto: ItemCatalogo; arquivo: File; url: string; modelo: ModeloLegenda; legenda: string };

function PostarNoInstagram() {
  const { produtos, categorias, loja, avisar } = useGestao();
  const params = useSearchParams();
  // Cada opção (ex.: Kaiak · Aventura) vira um post próprio. Sem foto não dá para postar.
  const disponiveis = expandirOpcoes(produtos.filter((p) => p.visivel)).filter((p) => !p.esgotado && p.fotos.length > 0);
  const [ids, setIds] = useState<string[]>(() => {
    const pedidos = (params.get("ids") ?? "").split(",");
    return disponiveis.filter((p) => pedidos.includes(p.id) || pedidos.includes(chaveDoCartao(p))).map(chaveDoCartao).slice(0, MAXIMO);
  });
  const [posts, setPosts] = useState<Post[]>([]);
  const [gerando, setGerando] = useState(false);
  const urls = useRef<string[]>([]);

  function soltarImagens() {
    urls.current.forEach((u) => URL.revokeObjectURL(u));
    urls.current = [];
  }
  useEffect(() => soltarImagens, []);

  const nomeDaCategoria = (p: ItemCatalogo) => categorias.find((c) => c.id === p.categoria_id)?.nome;

  function escolher(novos: string[]) {
    if (novos.length > MAXIMO) avisar(`Dá para montar até ${MAXIMO} posts por vez.`);
    setIds(novos.slice(0, MAXIMO));
  }

  async function montar() {
    setGerando(true);
    try {
      const novos: Post[] = [];
      for (const id of ids) {
        const produto = disponiveis.find((p) => chaveDoCartao(p) === id);
        if (!produto) continue;
        const arquivo = await gerarImagemInstagram(produto);
        const url = URL.createObjectURL(arquivo);
        urls.current.push(url);
        const modelo = modeloSugerido(produto);
        novos.push({ produto, arquivo, url, modelo, legenda: legendaPadrao(produto, loja, modelo, nomeDaCategoria(produto)) });
      }
      setPosts(novos);
      window.scrollTo(0, 0);
    } catch (e) {
      soltarImagens();
      avisar((e as Error).message || "Não deu para montar a imagem.", "erro");
    } finally {
      setGerando(false);
    }
  }

  function mudar(i: number, mudanca: Partial<Post>) {
    setPosts((lista) => lista.map((p, n) => (n === i ? { ...p, ...mudanca } : p)));
  }

  async function copiar(legenda: string) {
    if (await copiarTexto(legenda)) avisar("Legenda copiada!");
    else avisar("Não deu para copiar. Segure o dedo na legenda e copie.", "erro");
  }

  async function postar(post: Post) {
    // O Instagram não deixa outro app preencher a legenda: ela vai copiada, é só colar lá.
    const copiou = await copiarTexto(post.legenda);
    const resultado = await compartilharImagens([post.arquivo]);
    if (resultado === "cancelou") return;
    if (!copiou) avisar("A legenda não foi copiada. Toque em Copiar legenda.", "erro");
    else avisar(resultado === "baixou" ? "Imagem salva e legenda copiada." : "Legenda copiada: é só colar no Instagram.");
  }

  const podeCompartilhar = typeof navigator !== "undefined" && !!navigator.canShare;

  if (posts.length) {
    return (
      <div className="pb-barra px-4">
        <TopoGestao titulo="Pronto para postar" />
        <div className="rounded-3xl bg-areia/70 p-4 text-sm text-cacau">
          <p className="font-medium text-chocolate">Como postar:</p>
          <ol className="mt-1 list-decimal space-y-0.5 pl-5">
            <li>Toque em <strong>{podeCompartilhar ? "Postar no Instagram" : "Baixar e copiar legenda"}</strong></li>
            <li>{podeCompartilhar ? <>Escolha o <strong>Instagram</strong> e depois <strong>Feed</strong></> : <>Abra o Instagram e escolha a imagem salva</>}</li>
            <li>Na legenda, segure o dedo e toque em <strong>Colar</strong></li>
          </ol>
        </div>
        <div className="mt-4 space-y-5">
          {posts.map((post, i) => (
            <section key={post.url} className="overflow-hidden rounded-3xl bg-white/70 ring-1 ring-linho/60">
              {/* eslint-disable-next-line @next/next/no-img-element */}
              <img src={post.url} alt={`Prévia do post: ${post.produto.nome}`} className="aspect-[4/5] w-full" />
              <div className="space-y-3 p-4">
                <div className="sem-rolagem -mx-4 flex gap-2 overflow-x-auto px-4">
                  {modelosDoProduto(post.produto).map((m) => (
                    <Pilula
                      key={m.id}
                      ativa={post.modelo === m.id}
                      onClick={() => mudar(i, { modelo: m.id, legenda: legendaPadrao(post.produto, loja, m.id, nomeDaCategoria(post.produto)) })}
                    >
                      {m.nome}
                    </Pilula>
                  ))}
                </div>
                <textarea
                  value={post.legenda}
                  onChange={(e) => mudar(i, { legenda: e.target.value })}
                  maxLength={2200}
                  rows={12}
                  aria-label={`Legenda: ${post.produto.nome}`}
                  className="w-full rounded-2xl bg-creme p-3 text-base leading-snug outline-none ring-1 ring-linho focus:ring-2 focus:ring-rose"
                />
                <button type="button" onClick={() => postar(post)} className="flex h-14 w-full items-center justify-center gap-2 rounded-full bg-chocolate text-lg text-creme active:scale-[0.98]">
                  {podeCompartilhar ? <Instagram className="size-5" /> : <Download className="size-5" />}
                  {podeCompartilhar ? "Postar no Instagram" : "Baixar e copiar legenda"}
                </button>
                <button type="button" onClick={() => copiar(post.legenda)} className="flex h-11 w-full items-center justify-center gap-2 text-sm text-cacau">
                  <Copy className="size-4" /> Copiar legenda
                </button>
              </div>
            </section>
          ))}
        </div>
        <button
          type="button"
          onClick={() => {
            setPosts([]);
            soltarImagens();
          }}
          className="mt-4 h-11 w-full text-sm text-cacau"
        >
          Escolher outros produtos
        </button>
      </div>
    );
  }

  return (
    <div className="px-4 pb-48">
      <TopoGestao titulo="Postar no Instagram" />
      <p className="-mt-1 mb-4 text-sm text-cacau">Escolha os produtos. Cada um vira um post com a foto, o preço e a legenda pronta.</p>
      <SeletorProdutos produtos={disponiveis} selecionados={ids} aoMudar={escolher} />
      <div className="fixed inset-x-3 bottom-24 z-40 mx-auto max-w-md" style={{ marginBottom: "env(safe-area-inset-bottom)" }}>
        <button
          type="button"
          onClick={montar}
          disabled={!ids.length || gerando}
          className="flex h-14 w-full items-center justify-center gap-2 rounded-full bg-chocolate text-lg text-creme shadow-xl transition active:scale-[0.98] disabled:opacity-50"
        >
          {gerando ? <Loader2 className="size-5 animate-spin" /> : <Instagram className="size-5" />}
          {ids.length ? `Montar ${ids.length} post${ids.length > 1 ? "s" : ""}` : "Escolha os produtos"}
        </button>
      </div>
    </div>
  );
}

export default function PaginaInstagram() {
  return (
    <Suspense>
      <PostarNoInstagram />
    </Suspense>
  );
}
