"use client";

import { Check } from "@/components/icones";
import { IconeCategoria, iconeDaCategoria } from "@/components/icone-categoria";
import { categoriasDoDepartamento, DEPARTAMENTOS, subcategorias, type Categoria } from "@/lib/produtos";
import { cn } from "@/lib/utils";

// Escolha das categorias do produto em hierarquia: departamento > categoria > tipo.
// Marcar um tipo (ex.: Perfumaria > Eau de Parfum) troca a categoria de cima por ele,
// porque o produto já aparece na de cima pelo tipo.
export function SeletorCategorias({
  categorias,
  ids,
  mudar,
  aoEscolherPrimeira,
  avisar,
}: {
  categorias: Categoria[];
  ids: string[];
  mudar: (ids: string[]) => void;
  aoEscolherPrimeira: (c: Categoria) => void;
  avisar: (texto: string, tipo?: "erro") => void;
}) {
  const nome = (id: string) => {
    const c = categorias.find((x) => x.id === id);
    if (!c) return null;
    const pai = c.pai_id ? categorias.find((x) => x.id === c.pai_id) : null;
    return pai ? `${pai.nome} › ${c.nome}` : c.nome;
  };

  function acrescentar(c: Categoria, lista = ids) {
    if (lista.length >= 5) {
      avisar("No máximo 5 categorias por produto.", "erro");
      return null;
    }
    if (!ids.length) aoEscolherPrimeira(c);
    return [...lista, c.id];
  }

  function tocarCategoria(c: Categoria, filhas: Categoria[]) {
    const daFamilia = [c.id, ...filhas.map((f) => f.id)];
    if (ids.some((id) => daFamilia.includes(id))) return mudar(ids.filter((id) => !daFamilia.includes(id)));
    const nova = acrescentar(c);
    if (nova) mudar(nova);
  }

  function tocarTipo(pai: Categoria, tipo: Categoria, filhas: Categoria[]) {
    if (ids.includes(tipo.id)) {
      const resto = ids.filter((id) => id !== tipo.id);
      // Tirou o último tipo: a categoria de cima volta, no mesmo lugar.
      const sobrouTipo = filhas.some((f) => resto.includes(f.id));
      if (sobrouTipo) return mudar(resto);
      const lista = [...ids];
      lista[ids.indexOf(tipo.id)] = pai.id;
      return mudar(lista);
    }
    if (ids.includes(pai.id)) {
      const lista = [...ids];
      lista[ids.indexOf(pai.id)] = tipo.id;
      return mudar(lista);
    }
    const nova = acrescentar(tipo);
    if (nova) mudar(nova);
  }

  return (
    <div className="space-y-5">
      {DEPARTAMENTOS.map((d) => {
        const raizes = categoriasDoDepartamento(categorias, d.id);
        if (!raizes.length) return null;
        const abertas = raizes.filter((c) => {
          const filhas = subcategorias(categorias, c.id);
          return filhas.length > 0 && [c.id, ...filhas.map((f) => f.id)].some((id) => ids.includes(id));
        });
        return (
          <div key={d.id}>
            <p className="mb-2 text-[11px] font-medium uppercase tracking-[0.18em] text-cacau">{d.nome}</p>
            <div className="grid grid-cols-3 gap-2">
              {raizes.map((c) => {
                const filhas = subcategorias(categorias, c.id);
                const familia = [c.id, ...filhas.map((f) => f.id)];
                const posicao = ids.findIndex((id) => familia.includes(id));
                const marcada = posicao >= 0;
                return (
                  <button
                    key={c.id}
                    type="button"
                    onClick={() => tocarCategoria(c, filhas)}
                    className={cn(
                      "relative flex flex-col items-center gap-1 rounded-2xl px-1 py-3 text-xs transition active:scale-95",
                      marcada ? "bg-chocolate text-creme" : "bg-creme ring-1 ring-linho",
                      !c.ativa && "opacity-60",
                    )}
                  >
                    {marcada && (
                      <span className={cn("absolute right-1.5 top-1.5 rounded-full px-1.5 text-[9px] leading-4", posicao === 0 ? "bg-rose text-chocolate" : "bg-creme/20")}>
                        {posicao === 0 ? "principal" : posicao + 1}
                      </span>
                    )}
                    <IconeCategoria icone={iconeDaCategoria(c)} className="size-6" strokeWidth={1.5} />
                    {c.nome}
                    {filhas.length > 0 && <span className={cn("text-[10px]", marcada ? "text-creme/70" : "text-cacau")}>{filhas.length} tipos</span>}
                  </button>
                );
              })}
            </div>

            {abertas.map((c) => {
              const filhas = subcategorias(categorias, c.id);
              return (
                <div key={c.id} className="mt-2 rounded-2xl bg-creme p-3 ring-1 ring-linho">
                  <p className="text-xs text-cacau">
                    Tipo de <span className="font-medium text-chocolate">{c.nome}</span> (opcional)
                  </p>
                  <div className="mt-2 flex flex-wrap gap-2">
                    {filhas.map((f) => {
                      const ativa = ids.includes(f.id);
                      return (
                        <button
                          key={f.id}
                          type="button"
                          onClick={() => tocarTipo(c, f, filhas)}
                          className={cn(
                            "flex h-9 items-center gap-1.5 rounded-full px-3.5 text-sm transition active:scale-95",
                            ativa ? "bg-chocolate text-creme" : "bg-white ring-1 ring-linho",
                            !f.ativa && "opacity-60",
                          )}
                        >
                          {ativa && <Check className="size-3.5" />}
                          {f.nome}
                        </button>
                      );
                    })}
                  </div>
                </div>
              );
            })}
          </div>
        );
      })}

      {ids.length > 0 && (
        <p className="text-xs text-cacau">
          Aparece em: {ids.map(nome).filter(Boolean).join(", ")}
        </p>
      )}
    </div>
  );
}
