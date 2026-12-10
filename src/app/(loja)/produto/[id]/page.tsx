import { ChevronLeft } from "@/components/icones";
import type { Metadata } from "next";
import Link from "next/link";
import { notFound } from "next/navigation";
import { connection } from "next/server";

import { Selos } from "@/components/loja/cartao-produto";
import { CarrosselProdutos } from "@/components/loja/carrossel-produtos";
import { Comprar } from "@/components/loja/comprar";
import { Galeria } from "@/components/loja/galeria";
import { TituloSecao } from "@/components/loja/titulo-secao";
import { listarCatalogo, listarCategorias, obterLoja, obterProduto } from "@/lib/dados";
import { formatarMoeda } from "@/lib/formatacao";
import { categoriasDoProduto, estaNaCategoria, faixaDePreco, precoDaVariacao, produtoEsgotado, PUBLICOS, urlFoto } from "@/lib/produtos";

type Props = { params: Promise<{ id: string }>; searchParams: Promise<{ opcao?: string }> };

export async function generateMetadata({ params, searchParams }: Props): Promise<Metadata> {
  await connection();
  const { id } = await params;
  const { opcao: opcaoId } = await searchParams;
  const produto = await obterProduto(id);
  if (!produto) return { title: "Produto" };
  // Link de uma opção (ex.: Kaiak · Aventura): a prévia no WhatsApp mostra a foto e o preço dela.
  const opcao = produto.variacoes.find((v) => v.id === opcaoId);
  const nome = opcao ? `${produto.nome} · ${opcao.nome}` : produto.nome;
  const foto = urlFoto(opcao?.foto ?? produto.fotos[0]);
  const { minimo, variado } = faixaDePreco(produto);
  const preco = opcao ? formatarMoeda(precoDaVariacao(produto, opcao)) : `${variado ? "a partir de " : ""}${formatarMoeda(minimo)}`;
  return {
    title: nome,
    description: `${nome} por ${preco}. Peça pelo WhatsApp.`,
    openGraph: {
      title: `${nome} · ${preco}`,
      description: produto.descricao ?? "Peça pelo WhatsApp.",
      images: foto ? [{ url: foto }] : undefined,
    },
  };
}

export default async function PaginaProduto({ params, searchParams }: Props) {
  await connection();
  const { id } = await params;
  const { opcao: opcaoId } = await searchParams;
  const [produto, loja, categorias, produtos] = await Promise.all([
    obterProduto(id),
    obterLoja(),
    listarCategorias(),
    listarCatalogo(),
  ]);
  if (!produto) notFound();
  const opcao = produto.variacoes.find((v) => v.id === opcaoId && !v.esgotado) ?? null;
  // A foto da opção aberta vem primeiro na galeria.
  // A galeria tem as fotos do produto e a de cada opção, para a escolha da opção mostrar a foto dela.
  const todas = [...produto.fotos, ...produto.variacoes.map((v) => v.foto).filter((f): f is string => Boolean(f))];
  const fotos = [...new Set(opcao?.foto ? [opcao.foto, ...todas] : todas)];

  const categoria = categorias.find((c) => c.id === produto.categoria_id);
  const parecidos = produtos
    .filter((p) => p.id !== produto.id && !produtoEsgotado(p) && categoriasDoProduto(produto).some((id) => estaNaCategoria(p, id)))
    .slice(0, 10);

  return (
    <div className="md:px-4 md:pt-4">
      <div className="md:grid md:grid-cols-2 md:gap-10">
        <div className="relative">
          <Galeria fotos={fotos} nome={produto.nome}>
            <Selos produto={produto} />
          </Galeria>
        </div>

        <div className="px-4 pt-5 md:px-0 md:pt-2">
          {categoria && (
            <Link href={`/categoria/${categoria.slug}`} className="inline-flex items-center gap-1 text-xs uppercase tracking-[0.2em] text-cobre">
              <ChevronLeft className="size-3.5" />
              {categoria.nome}
            </Link>
          )}
          <h1 className="mt-1.5 font-titulo text-[30px] font-light leading-[1.15] tracking-tight">{produto.nome}</h1>
          {(produto.marca || produto.publico.length > 0) && (
            <p className="mt-2 flex flex-wrap gap-x-2 text-[11px] uppercase tracking-[0.18em] text-cacau">
              {produto.marca && (
                <Link href={`/buscar?marca=${encodeURIComponent(produto.marca)}`} className="text-cobre-escuro underline-offset-4 hover:underline">
                  {produto.marca}
                </Link>
              )}
              {produto.marca && produto.publico.length > 0 && <span aria-hidden>·</span>}
              {produto.publico.length > 0 && <span>Para {produto.publico.map((x) => PUBLICOS.find((p) => p.id === x)?.nome.toLowerCase()).join(" e ")}</span>}
            </p>
          )}
          <div className="mt-4">
            <Comprar key={opcao?.id ?? "produto"} produto={produto} whatsapp={loja.whatsapp} opcaoInicial={opcao?.id}>
              {produto.descricao && <p className="whitespace-pre-line leading-relaxed text-cacau">{produto.descricao}</p>}
            </Comprar>
          </div>
        </div>
      </div>

      {parecidos.length > 0 && (
        <section className="mt-12 px-4 md:px-0">
          <TituloSecao titulo="Combina com você" detalhe="veja também" />
          <CarrosselProdutos produtos={parecidos} />
        </section>
      )}
    </div>
  );
}
