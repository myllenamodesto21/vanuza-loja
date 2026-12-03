"use client";

import { ArrowDown, ArrowUp, ImagePlus, Plus, Trash2, X } from "@/components/icones";
import { useState } from "react";

import { formatarMoeda, lerPreco, precoParaCampo } from "@/lib/formatacao";
import { NOMES_DE_OPCOES, urlFoto, type Variacao } from "@/lib/produtos";
import { cn } from "@/lib/utils";

import { Bloco, classeCampo, Pilula } from "./campos";

function novaId() {
  return crypto.randomUUID().slice(0, 8);
}

// Opções do produto (ex.: as fragrâncias do Kaiak): um cadastro só, cada opção com foto,
// preço e esgotado próprios. A foto vem das fotos do produto (o bloco Fotos, no alto).
export function OpcoesDoProduto({
  nomeGrupo,
  aoMudarNome,
  opcoes,
  aoMudar,
  fotos,
  precoBase,
}: {
  nomeGrupo: string;
  aoMudarNome: (n: string) => void;
  opcoes: Variacao[];
  aoMudar: (v: Variacao[]) => void;
  fotos: string[];
  precoBase: number | null;
}) {
  const [novas, setNovas] = useState("");
  const [escolhendoFoto, setEscolhendoFoto] = useState<string | null>(null);
  const [precos, setPrecos] = useState<Record<string, string>>(() => Object.fromEntries(opcoes.map((o) => [o.id, precoParaCampo(o.preco)])));

  function mudar(id: string, mudanca: Partial<Variacao>) {
    aoMudar(opcoes.map((o) => (o.id === id ? { ...o, ...mudanca } : o)));
  }

  function adicionar(e?: React.FormEvent) {
    e?.preventDefault();
    const nomes = novas
      .split(/[,;\n]/)
      .map((n) => n.trim().slice(0, 40))
      .filter((n) => n && !opcoes.some((o) => o.nome.toLowerCase() === n.toLowerCase()));
    if (!nomes.length) return setNovas("");
    aoMudar([...opcoes, ...nomes.map((nome) => ({ id: novaId(), nome, preco: null, foto: null, esgotado: false }))].slice(0, 30));
    setNovas("");
  }

  function mover(i: number, para: number) {
    if (para < 0 || para >= opcoes.length) return;
    const lista = [...opcoes];
    const [o] = lista.splice(i, 1);
    lista.splice(para, 0, o);
    aoMudar(lista);
  }

  return (
    <Bloco titulo="Opções do produto" dica="Fragrâncias, cores, modelos... da mesma linha, num cadastro só. A cliente escolhe na página do produto.">
      <p className="mb-2 text-sm text-cacau">As opções são de:</p>
      <div className="sem-rolagem -mx-4 mb-4 flex gap-2 overflow-x-auto px-4">
        {NOMES_DE_OPCOES.map(([n]) => (
          <Pilula key={n} ativa={nomeGrupo === n} onClick={() => aoMudarNome(n)}>
            {n}
          </Pilula>
        ))}
      </div>

      {opcoes.length > 0 && (
        <ul className="mb-3 space-y-2">
          {opcoes.map((o, i) => {
            const foto = urlFoto(o.foto ?? undefined, true);
            return (
              <li key={o.id} className={cn("rounded-2xl bg-creme p-2.5 ring-1 ring-linho", o.esgotado && "opacity-70")}>
                <div className="flex items-center gap-2">
                  <button
                    type="button"
                    onClick={() => setEscolhendoFoto(escolhendoFoto === o.id ? null : o.id)}
                    className="grid h-14 w-11 shrink-0 place-items-center overflow-hidden rounded-lg bg-areia ring-1 ring-linho"
                    aria-label="Escolher a foto desta opção"
                  >
                    {foto ? (
                      // eslint-disable-next-line @next/next/no-img-element
                      <img src={foto} alt="" className="size-full object-cover" />
                    ) : (
                      <ImagePlus className="size-5 text-cacau" />
                    )}
                  </button>
                  <input value={o.nome} onChange={(e) => mudar(o.id, { nome: e.target.value.slice(0, 40) })} className={cn(classeCampo, "h-11 text-base")} />
                  <div className="flex shrink-0 flex-col">
                    <button type="button" onClick={() => mover(i, i - 1)} disabled={i === 0} className="grid size-6 place-items-center disabled:opacity-25" aria-label="Subir">
                      <ArrowUp className="size-3.5" />
                    </button>
                    <button type="button" onClick={() => mover(i, i + 1)} disabled={i === opcoes.length - 1} className="grid size-6 place-items-center disabled:opacity-25" aria-label="Descer">
                      <ArrowDown className="size-3.5" />
                    </button>
                  </div>
                </div>

                {escolhendoFoto === o.id && (
                  <div className="mt-2 animate-surgir">
                    {fotos.length ? (
                      <div className="sem-rolagem flex gap-1.5 overflow-x-auto">
                        <button type="button" onClick={() => { mudar(o.id, { foto: null }); setEscolhendoFoto(null); }} className="grid h-14 w-11 shrink-0 place-items-center rounded-lg text-[10px] text-cacau ring-1 ring-inset ring-linho">
                          <X className="size-4" />
                        </button>
                        {fotos.map((f) => (
                          <button key={f} type="button" onClick={() => { mudar(o.id, { foto: f }); setEscolhendoFoto(null); }} className={cn("h-14 w-11 shrink-0 overflow-hidden rounded-lg ring-2", o.foto === f ? "ring-cobre" : "ring-transparent")}>
                            {/* eslint-disable-next-line @next/next/no-img-element */}
                            <img src={urlFoto(f, true) ?? ""} alt="" className="size-full object-cover" />
                          </button>
                        ))}
                      </div>
                    ) : (
                      <p className="text-xs text-cacau">Ponha as fotos no bloco Fotos, lá no alto, e depois escolha aqui qual é desta opção.</p>
                    )}
                  </div>
                )}

                <div className="mt-2 flex items-center gap-2">
                  <span className="flex h-10 flex-1 items-center rounded-xl bg-white/80 ring-1 ring-linho focus-within:ring-2 focus-within:ring-rose">
                    <span className="pl-3 text-sm text-cacau">R$</span>
                    <input
                      value={precos[o.id] ?? ""}
                      onChange={(e) => {
                        const texto = e.target.value.replace(/[^\d,.]/g, "");
                        setPrecos((p) => ({ ...p, [o.id]: texto }));
                        mudar(o.id, { preco: lerPreco(texto) });
                      }}
                      inputMode="decimal"
                      placeholder={precoBase ? `${formatarMoeda(precoBase).replace("R$ ", "")} (o mesmo)` : "mesmo preço"}
                      className="h-full w-full bg-transparent px-2 text-sm outline-none"
                    />
                  </span>
                  <button
                    type="button"
                    onClick={() => mudar(o.id, { esgotado: !o.esgotado })}
                    className={cn("h-10 shrink-0 rounded-xl px-3 text-xs", o.esgotado ? "bg-chocolate text-creme" : "bg-white/80 text-cacau ring-1 ring-linho")}
                  >
                    {o.esgotado ? "Esgotada" : "Tem"}
                  </button>
                  <button type="button" onClick={() => aoMudar(opcoes.filter((x) => x.id !== o.id))} className="grid size-10 shrink-0 place-items-center rounded-xl text-promo" aria-label="Tirar opção">
                    <Trash2 className="size-4" />
                  </button>
                </div>
              </li>
            );
          })}
        </ul>
      )}

      <form onSubmit={adicionar} className="flex gap-2">
        <input value={novas} onChange={(e) => setNovas(e.target.value)} placeholder="Ex.: Aventura, Vai dar onda, Clássico" className={cn(classeCampo, "h-11 text-base")} />
        <button type="submit" className="flex h-11 shrink-0 items-center gap-1 rounded-2xl bg-chocolate px-4 text-sm text-creme">
          <Plus className="size-4" /> Pôr
        </button>
      </form>
      <p className="mt-1.5 text-xs text-cacau">Pode escrever várias de uma vez, separadas por vírgula. O preço vazio usa o preço do produto (e a promoção vale para todas).</p>
    </Bloco>
  );
}
