"use client";

import { ArrowDown, ArrowUp, Check, Loader2, Plus, Trash2 } from "@/components/icones";
import { useState } from "react";

import { TopoGestao } from "@/components/gestao/casca";
import { classeCampo, Interruptor } from "@/components/gestao/campos";
import { useGestao } from "@/components/gestao/provedor";
import { ICONES_TEMA, IconeCategoria } from "@/components/icone-categoria";
import { salvarTemas } from "@/lib/gestao";
import { slugificar, type Tema } from "@/lib/produtos";
import { cn } from "@/lib/utils";

// Temas: coleções da época (Natal, Dia das Mães, Verão). Ligado, aparece no início e no menu do site.
export default function Temas() {
  const { temas, produtos, menuNovo, recarregar, avisar } = useGestao();
  const [lista, setLista] = useState<Tema[]>(temas);
  const [removidos, setRemovidos] = useState<string[]>([]);
  const [escolhendoIcone, setEscolhendoIcone] = useState<string | null>(null);
  const [salvando, setSalvando] = useState(false);

  function mudar(id: string, mudanca: Partial<Tema>) {
    setLista((l) => l.map((t) => (t.id === id ? { ...t, ...mudanca } : t)));
  }

  function mover(i: number, para: number) {
    if (para < 0 || para >= lista.length) return;
    const nova = [...lista];
    const [t] = nova.splice(i, 1);
    nova.splice(para, 0, t);
    setLista(nova);
  }

  function remover(t: Tema) {
    const qtd = produtos.filter((p) => p.temas.includes(t.id)).length;
    if (!confirm(`Tirar o tema "${t.nome}"?${qtd ? ` ${qtd} produto${qtd > 1 ? "s saem" : " sai"} dele (o produto continua na loja).` : ""}`)) return;
    setLista((l) => l.filter((x) => x.id !== t.id));
    if (temas.some((x) => x.id === t.id)) setRemovidos((r) => [...r, t.id]);
  }

  function adicionar() {
    const id = crypto.randomUUID();
    setLista((l) => [...l, { id, nome: "", slug: "", icone: "sparkles", ativo: true, ordem: l.length + 1 }]);
    setTimeout(() => document.getElementById(`tema-${id}`)?.focus(), 50);
  }

  async function salvar() {
    const prontos = lista.map((t) => ({ ...t, nome: t.nome.trim() }));
    if (prontos.some((t) => !t.nome)) return avisar("Todo tema precisa de um nome.", "erro");
    const usados = new Set<string>();
    const comSlug = prontos.map((t) => {
      let slug = slugificar(t.nome) || "tema";
      let n = 2;
      while (usados.has(slug)) slug = `${slugificar(t.nome)}-${n++}`;
      usados.add(slug);
      return { ...t, slug };
    });
    setSalvando(true);
    try {
      await salvarTemas(comSlug, removidos);
      await recarregar();
      setRemovidos([]);
      avisar("Temas salvos!");
    } catch (e) {
      avisar((e as Error).message, "erro");
    } finally {
      setSalvando(false);
    }
  }

  if (!menuNovo) {
    return (
      <div className="px-4">
        <TopoGestao titulo="Temas" voltar="/gestao/loja" />
        <p className="rounded-3xl bg-areia/70 p-5 text-sm text-cacau">Os temas aparecem aqui depois que o banco for atualizado (o SQL de 04/12).</p>
      </div>
    );
  }

  return (
    <div className="px-4 pb-48">
      <TopoGestao titulo="Temas" voltar="/gestao/loja" />
      <p className="-mt-1 mb-4 text-sm text-cacau">
        Coleções da época. Ligado, o tema aparece no início e no menu do site, com os produtos marcados nele (no cadastro do produto, bloco Temas).
      </p>
      <ul className="space-y-2">
        {lista.map((t, i) => (
          <li key={t.id} className={cn("rounded-2xl bg-white/70 p-2.5 ring-1 ring-linho/60", !t.ativo && "opacity-70")}>
            <div className="flex items-center gap-2">
              <button type="button" onClick={() => setEscolhendoIcone((a) => (a === t.id ? null : t.id))} className="grid size-12 shrink-0 place-items-center rounded-full bg-creme text-cobre-escuro ring-1 ring-linho" aria-label="Trocar ícone">
                <IconeCategoria icone={t.icone} className="size-6" />
              </button>
              <input id={`tema-${t.id}`} value={t.nome} onChange={(e) => mudar(t.id, { nome: e.target.value.slice(0, 40) })} placeholder="Ex.: Natal" className={cn(classeCampo, "h-12 text-base")} />
            </div>
            {escolhendoIcone === t.id && (
              <div className="mt-2 grid animate-surgir grid-cols-5 gap-1.5">
                {ICONES_TEMA.map((ic) => (
                  <button key={ic.chave} type="button" onClick={() => { mudar(t.id, { icone: ic.chave }); setEscolhendoIcone(null); }} className={cn("flex flex-col items-center gap-0.5 rounded-xl py-2 text-[10px]", t.icone === ic.chave ? "bg-chocolate text-creme" : "bg-creme")}>
                    <IconeCategoria icone={ic.chave} className="size-5" />
                    {ic.nome}
                  </button>
                ))}
              </div>
            )}
            <div className="mt-1 px-1">
              <Interruptor ligado={t.ativo} aoMudar={(v) => mudar(t.id, { ativo: v })} rotulo={t.ativo ? "Ligado no site" : "Desligado"} detalhe={`${produtos.filter((p) => p.temas.includes(t.id)).length} produtos neste tema`} />
            </div>
            <div className="mt-1 flex items-center gap-1 text-cacau">
              <button type="button" onClick={() => mover(i, i - 1)} disabled={i === 0} className="grid size-9 place-items-center rounded-full bg-creme disabled:opacity-30" aria-label="Subir"><ArrowUp className="size-4" /></button>
              <button type="button" onClick={() => mover(i, i + 1)} disabled={i === lista.length - 1} className="grid size-9 place-items-center rounded-full bg-creme disabled:opacity-30" aria-label="Descer"><ArrowDown className="size-4" /></button>
              <span className="flex-1" />
              <button type="button" onClick={() => remover(t)} className="grid size-9 place-items-center rounded-full bg-creme text-promo" aria-label="Tirar tema"><Trash2 className="size-4" /></button>
            </div>
          </li>
        ))}
      </ul>
      <button type="button" onClick={adicionar} className="mt-3 flex h-14 w-full items-center justify-center gap-2 rounded-2xl border-2 border-dashed border-rose/70 text-cobre-escuro">
        <Plus className="size-5" /> Novo tema
      </button>
      <div className="fixed inset-x-3 bottom-24 z-40 mx-auto max-w-md" style={{ marginBottom: "env(safe-area-inset-bottom)" }}>
        <button type="button" onClick={salvar} disabled={salvando} className="flex h-14 w-full items-center justify-center gap-2 rounded-full bg-chocolate text-lg text-creme shadow-xl active:scale-[0.98] disabled:opacity-60">
          {salvando ? <Loader2 className="size-5 animate-spin" /> : <Check className="size-5" />} Salvar temas
        </button>
      </div>
    </div>
  );
}
