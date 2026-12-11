"use client";

import { Check, Share2, ShoppingBag } from "@/components/icones";
import { useState } from "react";

import { formatarData, formatarMoeda } from "@/lib/formatacao";
import { emPromocao, nomeDasOpcoes, precoCheioDaVariacao, precoDaVariacao, produtoEsgotado, urlFoto, type Produto, type Variacao } from "@/lib/produtos";
import { novoCodigo, registrarPedido } from "@/lib/pedidos";
import { enderecoDoSite, linkWhatsapp, mensagemDeUmProduto } from "@/lib/whatsapp";
import { cn } from "@/lib/utils";

import { IconeWhatsapp } from "./icone-whatsapp";
import { useSacola } from "./sacola";

function Opcoes({ titulo, opcoes, valor, aoEscolher, alerta }: { titulo: string; opcoes: string[]; valor: string | null; aoEscolher: (v: string) => void; alerta: boolean }) {
  return (
    <div>
      <p className={cn("mb-2 text-xs uppercase tracking-[0.18em] transition", alerta ? "text-promo" : "text-cacau")}>
        {titulo}
        {alerta && ": escolha uma opção"}
      </p>
      <div className={cn("flex flex-wrap gap-2", alerta && "animate-pulo")}>
        {opcoes.map((o) => (
          <button
            key={o}
            type="button"
            onClick={() => aoEscolher(o)}
            className={cn(
              "h-11 min-w-12 rounded-[4px] px-4 text-[13px] tracking-wide transition active:scale-95",
              valor === o ? "bg-chocolate text-creme" : "ring-1 ring-linho hover:ring-chocolate/40",
            )}
          >
            {o}
          </button>
        ))}
      </div>
    </div>
  );
}

// Avisa a galeria para mostrar a foto da opção escolhida.
export const EVENTO_FOTO_DA_OPCAO = "vanuza:foto-da-opcao";

function OpcoesDoProduto({ produto, valor, aoEscolher, alerta }: { produto: Produto; valor: Variacao | null; aoEscolher: (v: Variacao) => void; alerta: boolean }) {
  const comFoto = produto.variacoes.some((v) => v.foto);
  return (
    <div>
      <p className={cn("mb-2 text-xs uppercase tracking-[0.18em] transition", alerta ? "text-promo" : "text-cacau")}>
        {produto.nome_variacoes || "Opção"}
        {valor ? `: ${valor.nome}` : alerta ? ": escolha uma opção" : ""}
      </p>
      <div className={cn("flex flex-wrap gap-2", alerta && "animate-pulo")}>
        {produto.variacoes.map((v) => {
          const ativa = valor?.id === v.id;
          const foto = urlFoto(v.foto ?? undefined, true);
          return (
            <button
              key={v.id}
              type="button"
              disabled={v.esgotado}
              onClick={() => aoEscolher(v)}
              className={cn(
                "flex items-center gap-2 rounded-[4px] text-[13px] tracking-wide transition active:scale-95 disabled:cursor-not-allowed disabled:opacity-45",
                comFoto ? "h-14 pl-1 pr-3.5" : "h-11 px-4",
                ativa ? "bg-chocolate text-creme" : "ring-1 ring-linho hover:ring-chocolate/40",
              )}
            >
              {comFoto &&
                (foto ? (
                  // eslint-disable-next-line @next/next/no-img-element
                  <img src={foto} alt="" className="h-12 w-10 rounded-[3px] object-cover" />
                ) : (
                  <span className="h-12 w-10 rounded-[3px] bg-areia" />
                ))}
              <span className={cn(v.esgotado && "line-through")}>{v.nome}</span>
            </button>
          );
        })}
      </div>
    </div>
  );
}

export function Comprar({ produto, whatsapp, opcaoInicial, children }: { produto: Produto; whatsapp: string; opcaoInicial?: string; children?: React.ReactNode }) {
  const sacola = useSacola();
  const disponiveis = produto.variacoes.filter((v) => !v.esgotado);
  const [variacao, setVariacao] = useState<Variacao | null>(
    disponiveis.find((v) => v.id === opcaoInicial) ?? (disponiveis.length === 1 ? disponiveis[0] : null),
  );
  const [tamanho, setTamanho] = useState<string | null>(!produto.variacoes.length && produto.tamanhos.length === 1 ? produto.tamanhos[0] : null);
  const [cor, setCor] = useState<string | null>(produto.cores.length === 1 ? produto.cores[0] : null);
  const [alerta, setAlerta] = useState(false);
  const [adicionado, setAdicionado] = useState(false);

  const faltaVariacao = produto.variacoes.length > 0 && !variacao;
  // Tamanho agora é uma opção do produto; a lista antiga só vale para quem não tem opções.
  const tamanhosAntigos = produto.variacoes.length ? [] : produto.tamanhos;
  const faltaTamanho = tamanhosAntigos.length > 0 && !tamanho;
  const faltaCor = produto.cores.length > 0 && !cor;
  const promo = emPromocao(produto);
  const preco = precoDaVariacao(produto, variacao);
  const precos = disponiveis.map((v) => precoDaVariacao(produto, v));
  const aPartirDe = !variacao && new Set(precos).size > 1;
  const item = {
    produtoId: produto.id,
    nome: produto.nome,
    preco,
    foto: variacao?.foto ?? produto.fotos[0] ?? null,
    variacao: variacao ? { id: variacao.id, nome: variacao.nome } : null,
    tamanho,
    cor,
  };

  function escolherVariacao(v: Variacao) {
    setVariacao(v);
    // O endereço passa a ser o da opção (ex.: Kaiak · Aventura): compartilhar e voltar mantêm a escolha.
    const url = new URL(window.location.href);
    url.searchParams.set("opcao", v.id);
    window.history.replaceState(window.history.state, "", url);
    if (v.foto) window.dispatchEvent(new CustomEvent(EVENTO_FOTO_DA_OPCAO, { detail: v.foto }));
  }

  function conferir() {
    if (faltaVariacao || faltaTamanho || faltaCor) {
      setAlerta(true);
      setTimeout(() => setAlerta(false), 1600);
      return false;
    }
    return true;
  }

  function adicionar() {
    if (!conferir()) return;
    sacola.adicionar(item);
    setAdicionado(true);
    setTimeout(() => setAdicionado(false), 1800);
  }

  async function compartilhar() {
    const url = `${enderecoDoSite()}/produto/${produto.id}${variacao ? `?opcao=${variacao.id}` : ""}`;
    if (navigator.share) {
      await navigator.share({ title: variacao ? `${produto.nome} · ${variacao.nome}` : produto.nome, url }).catch(() => {});
    } else {
      await navigator.clipboard.writeText(url);
    }
  }

  const blocoPreco = (
    <div className="mb-5">
      <div className="flex flex-wrap items-baseline gap-x-3">
        {aPartirDe && <span className="text-sm text-cacau">a partir de</span>}
        {promo && !aPartirDe && <span className="text-base text-cacau/70 line-through">{formatarMoeda(precoCheioDaVariacao(produto, variacao))}</span>}
        <span className={cn("text-[28px] font-medium tracking-tight", promo ? "text-promo" : "text-chocolate")}>
          {formatarMoeda(aPartirDe ? Math.min(...precos) : preco)}
        </span>
      </div>
      {promo && produto.promocao_ate && <p className="mt-1 text-xs text-promo">Promoção válida até {formatarData(produto.promocao_ate)}</p>}
    </div>
  );

  if (produtoEsgotado(produto)) {
    return (
      <div className="space-y-3">
        {blocoPreco}
        {children}
        <p className="rounded-md bg-areia px-4 py-3 text-sm text-cacau">
          Esgotado no momento. Chame a Vanuza: pode chegar de novo ou ter algo parecido.
        </p>
        <a
          href={linkWhatsapp(whatsapp, `Oi, Vanuza! ✨\nA peça *${produto.nome}* vai voltar?`)}
          target="_blank"
          rel="noopener noreferrer"
          className="flex h-13 items-center justify-center gap-2.5 rounded-[4px] bg-chocolate text-[13px] uppercase tracking-[0.14em] text-creme"
        >
          <IconeWhatsapp className="size-5" /> Avise quando chegar
        </a>
      </div>
    );
  }

  return (
    <div className="space-y-5">
      <div>
        {blocoPreco}
        {children}
      </div>
      {produto.variacoes.length > 0 && <OpcoesDoProduto produto={produto} valor={variacao} aoEscolher={escolherVariacao} alerta={alerta && faltaVariacao} />}
      {tamanhosAntigos.length > 0 && (
        <Opcoes titulo={nomeDasOpcoes(tamanhosAntigos)} opcoes={tamanhosAntigos} valor={tamanho} aoEscolher={setTamanho} alerta={alerta && faltaTamanho} />
      )}
      {produto.cores.length > 0 && (
        <Opcoes titulo="Cor" opcoes={produto.cores} valor={cor} aoEscolher={setCor} alerta={alerta && faltaCor} />
      )}

      <div className="fixed inset-x-0 bottom-0 z-40 border-t border-linho/70 bg-creme/90 px-4 pb-[calc(0.75rem+env(safe-area-inset-bottom))] pt-3 backdrop-blur-xl md:static md:border-0 md:bg-transparent md:p-0 md:backdrop-blur-none">
        <div className="mx-auto flex max-w-6xl gap-2.5">
          <button
            type="button"
            onClick={adicionar}
            className={cn(
              "flex h-13 flex-1 items-center justify-center gap-2 rounded-[4px] text-[12.5px] uppercase tracking-[0.12em] transition active:scale-[0.98]",
              adicionado ? "bg-cobre text-white" : "text-chocolate ring-1 ring-chocolate/70",
            )}
          >
            {adicionado ? <Check className="size-5" /> : <ShoppingBag className="size-5" strokeWidth={1.7} />}
            {adicionado ? "Na sacola" : "Sacola"}
          </button>
          <a
            href={linkWhatsapp(whatsapp, mensagemDeUmProduto({ ...item, quantidade: 1 }))}
            onClick={(e) => {
              if (!conferir()) return e.preventDefault();
              const codigo = novoCodigo();
              e.currentTarget.href = linkWhatsapp(whatsapp, mensagemDeUmProduto({ ...item, quantidade: 1 }, codigo));
              registrarPedido(codigo, [{ ...item, quantidade: 1 }]);
            }}
            target="_blank"
            rel="noopener noreferrer"
            className="flex h-13 flex-1 items-center justify-center gap-2 rounded-[4px] bg-chocolate px-4 text-[12.5px] uppercase tracking-[0.12em] text-creme transition active:scale-[0.98]"
            aria-label="Pedir pelo WhatsApp"
          >
            <IconeWhatsapp className="size-5" />
            <span>Pedir</span>
          </a>
          <button
            type="button"
            onClick={compartilhar}
            className="grid size-13 shrink-0 place-items-center rounded-[4px] ring-1 ring-linho transition active:scale-95"
            aria-label="Compartilhar"
          >
            <Share2 className="size-5" strokeWidth={1.6} />
          </button>
        </div>
      </div>
    </div>
  );
}
