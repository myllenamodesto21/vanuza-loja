"use client";

import { Check, Share2, ShoppingBag } from "lucide-react";
import { useState } from "react";

import { nomeDasOpcoes, precoAtual, type Produto } from "@/lib/produtos";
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

export function Comprar({ produto, whatsapp }: { produto: Produto; whatsapp: string }) {
  const sacola = useSacola();
  const [tamanho, setTamanho] = useState<string | null>(produto.tamanhos.length === 1 ? produto.tamanhos[0] : null);
  const [cor, setCor] = useState<string | null>(produto.cores.length === 1 ? produto.cores[0] : null);
  const [alerta, setAlerta] = useState(false);
  const [adicionado, setAdicionado] = useState(false);

  const faltaTamanho = produto.tamanhos.length > 0 && !tamanho;
  const faltaCor = produto.cores.length > 0 && !cor;
  const item = {
    produtoId: produto.id,
    nome: produto.nome,
    preco: precoAtual(produto),
    foto: produto.fotos[0] ?? null,
    tamanho,
    cor,
  };

  function conferir() {
    if (faltaTamanho || faltaCor) {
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
    const url = `${enderecoDoSite()}/produto/${produto.id}`;
    if (navigator.share) {
      await navigator.share({ title: produto.nome, url }).catch(() => {});
    } else {
      await navigator.clipboard.writeText(url);
    }
  }

  if (produto.esgotado) {
    return (
      <div className="space-y-3">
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
      {produto.tamanhos.length > 0 && (
        <Opcoes titulo={nomeDasOpcoes(produto.tamanhos)} opcoes={produto.tamanhos} valor={tamanho} aoEscolher={setTamanho} alerta={alerta && faltaTamanho} />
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
