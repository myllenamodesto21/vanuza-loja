import { ArrowRight } from "@/components/icones";
import Link from "next/link";

import { estaNaCategoriaOuFilhas, fotoDeCampanha, produtoEsgotado, subcategorias, urlFoto, type Categoria, type Produto } from "@/lib/produtos";

import { CarrosselProdutos } from "./carrossel-produtos";
import { Revelar } from "./revelar";

// Frase de cada categoria no banner (as que não estão aqui usam a padrão).
const CHAMADAS: Record<string, string> = {
  perfumaria: "Fragrâncias que contam quem você é, do dia a dia às noites especiais.",
  "corpo-e-banho": "Hidratação, perfume e aquele cuidado gostoso depois do banho.",
  maquiagem: "Cor, brilho e acabamento para todos os momentos.",
  cabelos: "Cuidado do fio à ponta, para todos os tipos de cabelo.",
  rosto: "Skincare para uma pele bonita e cuidada todos os dias.",
  "kits-e-presentes": "Presentes prontos para encantar quem você ama.",
  infantil: "Carinho, cheirinho e diversão para os pequenos.",
  feminino: "Peças para você se sentir linda em cada ocasião.",
  masculino: "Estilo e conforto para o dia a dia.",
  calcados: "Do passeio ao trabalho, o par certo para cada momento.",
  bolsas: "Para levar tudo o que importa, com charme.",
};

export type Mundo = { categoria: Categoria; produtos: Produto[]; foto: string | null };

// Escolhe as categorias com mais produtos e uma foto de campanha diferente para cada uma.
export function montarMundos(categorias: Categoria[], produtos: Produto[], quantos = 4): Mundo[] {
  const usadas = new Set<string>();
  const dia = Math.floor(Date.now() / 86_400_000);
  return categorias
    .filter((c) => !c.pai_id)
    .map((c) => ({ categoria: c, produtos: produtos.filter((p) => estaNaCategoriaOuFilhas(p, c, categorias) && !produtoEsgotado(p) && p.fotos.length) }))
    .filter((m) => m.produtos.length >= 3)
    .sort((a, b) => b.produtos.length - a.produtos.length)
    .slice(0, quantos)
    .map((m) => {
      const opcoes = m.produtos.map(fotoDeCampanha).filter((f): f is string => Boolean(f) && !usadas.has(f as string));
      const foto = opcoes.length ? opcoes[dia % opcoes.length] : (m.produtos.find((p) => !usadas.has(p.fotos[0]))?.fotos[0] ?? null);
      if (foto) usadas.add(foto);
      return { ...m, foto };
    });
}

// Banner grande da categoria (foto de campanha, frase e os tipos), com as peças logo abaixo.
export function MundoDaCategoria({ mundo, todas }: { mundo: Mundo; todas: Categoria[] }) {
  const { categoria, produtos, foto } = mundo;
  const tipos = subcategorias(todas, categoria.id);
  const href = `/categoria/${categoria.slug}`;
  const imagem = urlFoto(foto ?? undefined);
  return (
    <Revelar className="mt-12">
      <div className="relative -mx-0 overflow-hidden bg-chocolate md:mx-4 md:rounded-md">
        <Link href={href} className="group block" aria-label={`Ver ${categoria.nome}`}>
          <div className="relative aspect-[4/5] sm:aspect-[16/10] md:aspect-[21/8]">
            {imagem && (
              // eslint-disable-next-line @next/next/no-img-element
              <img src={imagem} alt="" loading="lazy" className="absolute inset-0 size-full object-cover transition duration-[1200ms] group-hover:scale-[1.03] md:left-auto md:w-[62%]" />
            )}
            <div className="absolute inset-0 bg-gradient-to-t from-chocolate via-chocolate/30 to-transparent md:bg-gradient-to-r md:from-chocolate md:via-chocolate/60 md:to-transparent" />
          </div>
        </Link>
        <div className="pointer-events-none absolute inset-x-0 bottom-0 p-6 pb-7 text-creme md:inset-y-0 md:right-auto md:flex md:w-[46%] md:flex-col md:justify-center md:p-12">
          <p className="text-[10.5px] uppercase tracking-[0.3em] text-rose">{categoria.departamento === "moda" ? "Moda" : "Beleza"}</p>
          <h2 className="mt-2 font-titulo text-[38px] font-extralight leading-none tracking-tight md:text-6xl">{categoria.nome}</h2>
          <p className="mt-3 max-w-sm text-[14px] leading-relaxed text-creme/80">{CHAMADAS[categoria.slug] ?? `Conheça tudo de ${categoria.nome.toLowerCase()} que chegou na loja.`}</p>
          {tipos.length > 0 && (
            <div className="pointer-events-auto mt-4 flex flex-wrap gap-2">
              {tipos.map((t) => (
                <Link key={t.id} href={`/categoria/${t.slug}`} className="rounded-full px-3.5 py-2 text-[11.5px] tracking-wide text-creme ring-1 ring-creme/45 backdrop-blur-sm transition active:bg-creme/20 md:hover:bg-creme/15">
                  {t.nome}
                </Link>
              ))}
            </div>
          )}
          <Link href={href} className="pointer-events-auto mt-5 inline-flex h-11 w-fit items-center gap-2.5 rounded-[3px] bg-creme px-5 text-[11.5px] uppercase tracking-[0.16em] text-chocolate active:scale-[0.97]">
            Ver {produtos.length} {produtos.length === 1 ? "produto" : "produtos"} <ArrowRight className="size-4" />
          </Link>
        </div>
      </div>
      <div className="mt-5 px-4">
        <CarrosselProdutos produtos={produtos.slice(0, 12)} />
      </div>
    </Revelar>
  );
}
