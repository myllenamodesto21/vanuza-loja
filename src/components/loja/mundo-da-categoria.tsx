import { ArrowRight } from "@/components/icones";
import Link from "next/link";

import { campanhaDoProduto, fotosParaCapa } from "@/lib/destaques";
import { estaNaCategoriaOuFilhas, produtoEsgotado, subcategorias, todasAsFotos, urlFoto, type Categoria, type Produto } from "@/lib/produtos";

import { FundoMontado, PecasSoltas } from "./capa-montada";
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

// Fotos de campanha feitas para banner: a larga no computador (texto do lado livre da foto)
// e a quadrada no celular (foto em cima, texto embaixo). `x` é onde fica o produto na larga.
const BANNERS: Record<string, { largo: string; quadrado: string; x: number; fundo: string }> = {
  perfumaria: { largo: "/banners/perfumaria-largo.webp", quadrado: "/banners/perfumaria-quadrado.webp", x: 30, fundo: "#5b2a22" },
  "corpo-e-banho": { largo: "/banners/corpo-e-banho-largo.webp", quadrado: "/banners/corpo-e-banho-quadrado.webp", x: 33, fundo: "#2b1a10" },
  cabelos: { largo: "/banners/cabelos-largo.webp", quadrado: "/banners/cabelos-quadrado.webp", x: 55, fundo: "#3a3128" },
  infantil: { largo: "/banners/infantil-largo.webp", quadrado: "/banners/infantil-quadrado.webp", x: 30, fundo: "#1f4f86" },
};

export type Mundo = { categoria: Categoria; produtos: Produto[]; foto: string | null; pecas: string[] };

// Escolhe as categorias com mais produtos e uma foto de campanha diferente para cada uma.
// Sem campanha, o banner é montado com três peças em arcos (nunca a foto crua de fundo branco).
export function montarMundos(categorias: Categoria[], produtos: Produto[], quantos = 4): Mundo[] {
  const usadas = new Set<string>();
  const dia = Math.floor(Date.now() / 86_400_000);
  return categorias
    .filter((c) => !c.pai_id)
    .map((c) => ({ categoria: c, produtos: produtos.filter((p) => estaNaCategoriaOuFilhas(p, c, categorias) && !produtoEsgotado(p) && todasAsFotos(p).length) }))
    .filter((m) => m.produtos.length >= 3)
    .sort((a, b) => b.produtos.length - a.produtos.length)
    .slice(0, quantos)
    .map((m) => {
      const opcoes = [...new Set(m.produtos.map(campanhaDoProduto).filter((f): f is string => Boolean(f) && !usadas.has(f as string)))];
      const foto = opcoes.length ? opcoes[dia % opcoes.length] : null;
      if (foto) usadas.add(foto);
      const pecas = foto ? [] : fotosParaCapa(m.produtos, 3, usadas);
      pecas.forEach((f) => usadas.add(f));
      return { ...m, foto, pecas };
    });
}

// Banner grande da categoria (foto de campanha, frase e os tipos), com as peças logo abaixo.
export function MundoDaCategoria({ mundo, todas }: { mundo: Mundo; todas: Categoria[] }) {
  const { categoria, produtos, foto } = mundo;
  const tipos = subcategorias(todas, categoria.id);
  const href = `/categoria/${categoria.slug}`;
  const imagem = urlFoto(foto ?? undefined);
  const banner = BANNERS[categoria.slug];
  if (banner) return <MundoComBanner mundo={mundo} tipos={tipos} banner={banner} />;
  if (!imagem) return <MundoMontado mundo={mundo} tipos={tipos} />;
  return (
    <Revelar className="mt-12">
      <div className="relative -mx-0 overflow-hidden bg-chocolate md:mx-4 md:rounded-md">
        <Link href={href} className="group block" aria-label={`Ver ${categoria.nome}`}>
          <div className="relative aspect-[4/5] sm:aspect-[16/10] md:aspect-[21/8]">
            {imagem && (
              <>
                {/* eslint-disable-next-line @next/next/no-img-element */}
                <img src={imagem} alt="" loading="lazy" className="absolute inset-0 size-full object-cover transition duration-[1200ms] group-hover:scale-[1.03] md:left-auto md:w-[62%]" />
                <div className="absolute inset-0 bg-gradient-to-t from-chocolate via-chocolate/30 to-transparent md:bg-gradient-to-r md:from-chocolate md:via-chocolate/60 md:to-transparent" />
              </>
            )}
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

// Banner com foto de campanha: no celular a foto quadrada em cima e o texto embaixo, na cor do fundo
// da foto; no computador a foto larga inteira e o texto do lado em que não há produto.
function MundoComBanner({ mundo, tipos, banner }: { mundo: Mundo; tipos: Categoria[]; banner: (typeof BANNERS)[string] }) {
  const { categoria, produtos } = mundo;
  const href = `/categoria/${categoria.slug}`;
  const textoNaDireita = banner.x < 50;
  return (
    <Revelar className="mt-12">
      <div className="relative overflow-hidden text-creme md:mx-4 md:rounded-md" style={{ backgroundColor: banner.fundo }}>
        <Link href={href} className="group relative block overflow-hidden" aria-label={`Ver ${categoria.nome}`}>
          <picture>
            <source media="(min-width: 768px)" srcSet={banner.largo} />
            { }
            <img src={banner.quadrado} alt="" loading="lazy" className="block aspect-square w-full object-cover transition duration-[1400ms] group-hover:scale-[1.02] md:aspect-[2000/867]" />
          </picture>
          <div className="absolute inset-x-0 bottom-0 h-2/5 md:hidden" style={{ background: `linear-gradient(to top, ${banner.fundo}, transparent)` }} />
          <div
            className="absolute inset-0 hidden md:block"
            style={{ background: `linear-gradient(${textoNaDireita ? "to left" : "to right"}, ${banner.fundo} 0%, ${banner.fundo}cc 30%, transparent 58%)` }}
          />
        </Link>
        <div
          className={`relative -mt-10 px-6 pb-8 md:pointer-events-none md:absolute md:inset-y-0 md:mt-0 md:flex md:w-[42%] md:flex-col md:justify-center md:px-12 md:pb-0 ${
            textoNaDireita ? "md:right-0" : "md:left-0"
          }`}
        >
          <p className="text-[10.5px] uppercase tracking-[0.3em] text-creme/70">{categoria.departamento === "moda" ? "Moda" : "Beleza"}</p>
          <h2 className="mt-2 font-titulo text-[38px] font-extralight leading-none tracking-tight md:text-6xl">{categoria.nome}</h2>
          <p className="mt-3 max-w-sm text-[14px] leading-relaxed text-creme/85">{CHAMADAS[categoria.slug] ?? `Conheça tudo de ${categoria.nome.toLowerCase()} que chegou na loja.`}</p>
          {tipos.length > 0 && (
            <div className="-mx-6 mt-4 flex gap-2 overflow-x-auto px-6 [scrollbar-width:none] md:pointer-events-auto md:mx-0 md:flex-wrap md:overflow-visible md:px-0">
              {tipos.map((t) => (
                <Link key={t.id} href={`/categoria/${t.slug}`} className="shrink-0 rounded-full px-3.5 py-2 text-[11.5px] tracking-wide text-creme ring-1 ring-creme/45 transition active:bg-creme/20 md:hover:bg-creme/15">
                  {t.nome}
                </Link>
              ))}
            </div>
          )}
          <Link href={href} className="mt-5 inline-flex h-11 w-fit items-center gap-2.5 rounded-[3px] bg-creme px-5 text-[11.5px] uppercase tracking-[0.16em] text-chocolate active:scale-[0.97] md:pointer-events-auto">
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

// Sem foto de campanha (moda): fundo creme com as peças soltas, como página de revista,
// e o texto embaixo (no computador, do lado).
function MundoMontado({ mundo, tipos }: { mundo: Mundo; tipos: Categoria[] }) {
  const { categoria, produtos, pecas } = mundo;
  const href = `/categoria/${categoria.slug}`;
  return (
    <Revelar className="mt-12">
      <div className="relative overflow-hidden bg-[#f1e9df] text-chocolate md:mx-4 md:flex md:min-h-[440px] md:flex-row-reverse md:rounded-md">
        <FundoMontado manuscrito={categoria.nome.split(" ")[0]} />
        <Link href={href} className="group relative block aspect-[5/4] md:aspect-auto md:flex-1" aria-label={`Ver ${categoria.nome}`}>
          <PecasSoltas fotos={pecas} className="inset-x-[3%] top-[8%] bottom-0 transition duration-[1200ms] group-hover:scale-[1.02] md:inset-x-[4%] md:top-[6%] md:bottom-[4%]" />
        </Link>
        <div className="relative px-6 pb-8 pt-2 md:flex md:w-[42%] md:flex-col md:justify-center md:p-12">
          <p className="text-[10.5px] uppercase tracking-[0.3em] text-cobre">{categoria.departamento === "moda" ? "Moda" : "Beleza"}</p>
          <h2 className="mt-2 font-titulo text-[38px] font-light leading-none tracking-tight md:text-6xl">{categoria.nome}</h2>
          <p className="mt-3 max-w-sm text-[14px] leading-relaxed text-cacau">{CHAMADAS[categoria.slug] ?? `Conheça tudo de ${categoria.nome.toLowerCase()} que chegou na loja.`}</p>
          {tipos.length > 0 && (
            <div className="-mx-6 mt-4 flex gap-2 overflow-x-auto px-6 [scrollbar-width:none] md:mx-0 md:flex-wrap md:overflow-visible md:px-0">
              {tipos.map((t) => (
                <Link key={t.id} href={`/categoria/${t.slug}`} className="shrink-0 rounded-full px-3.5 py-2 text-[11.5px] tracking-wide text-chocolate ring-1 ring-chocolate/25 transition active:bg-chocolate/10 md:hover:bg-chocolate/5">
                  {t.nome}
                </Link>
              ))}
            </div>
          )}
          <Link href={href} className="mt-5 inline-flex h-11 w-fit items-center gap-2.5 rounded-[3px] bg-chocolate px-5 text-[11.5px] uppercase tracking-[0.16em] text-creme active:scale-[0.97]">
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
