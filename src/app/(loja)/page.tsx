import { ArrowRight } from "@/components/icones";
import Link from "next/link";
import { connection } from "next/server";

import { CategoriasDoInicio } from "@/components/loja/categorias-do-inicio";
import { IconeCategoria } from "@/components/icone-categoria";
import { CarrosselProdutos } from "@/components/loja/carrossel-produtos";
import { GradeProdutos } from "@/components/loja/cartao-produto";
import { IconeWhatsapp } from "@/components/loja/icone-whatsapp";
import { MarcasQueRevendemos } from "@/components/loja/marcas";
import { Revelar } from "@/components/loja/revelar";
import { TituloSecao } from "@/components/loja/titulo-secao";
import { Versiculo } from "@/components/loja/versiculo";
import { MundoDaCategoria, montarMundos } from "@/components/loja/mundo-da-categoria";
import { Vitrine } from "@/components/loja/vitrine";
import { listarCategorias, listarProdutos, listarTemas, obterLoja } from "@/lib/dados";
import { chaveDoCartao, emPromocao, expandirOpcoes, produtoEsgotado, type Produto } from "@/lib/produtos";
import { versiculoDaHora } from "@/lib/versiculos";
import { linkWhatsapp } from "@/lib/whatsapp";

// Peças da vitrine: destaques, depois promoções, depois as mais novas (só as com foto).
function pecasDaVitrine(produtos: Produto[]) {
  const comFoto = produtos.filter((p) => p.fotos.length && !produtoEsgotado(p));
  const ordem = [...comFoto.filter((p) => p.destaque), ...comFoto.filter((p) => emPromocao(p)), ...comFoto];
  return [...new Map(ordem.map((p) => [chaveDoCartao(p), p])).values()].slice(0, 6);
}

export default async function Inicio() {
  await connection();
  // No início cada produto aparece uma vez só (com "4 fragrâncias" no cartão); as opções ficam dentro dele.
  const [loja, categorias, produtos, temas] = await Promise.all([obterLoja(), listarCategorias(), listarProdutos(), listarTemas()]);
  const mundos = montarMundos(categorias, produtos);

  const vitrine = pecasDaVitrine(produtos);
  const promocoes = produtos.filter((p) => !produtoEsgotado(p) && emPromocao(p));
  // Temas ligados (Natal, Dia das Mães...) que já têm peças.
  const colecoes = temas
    .map((t) => ({ tema: t, pecas: produtos.filter((p) => p.temas.includes(t.id) && !produtoEsgotado(p)) }))
    .filter((c) => c.pecas.length > 0);
  const novidades = produtos.slice(0, 12);

  return (
    <div>
      {vitrine.length > 0 ? (
        <div className="pt-1">
          <Vitrine produtos={vitrine} categorias={categorias} />
        </div>
      ) : (
        <section className="px-4 pt-2">
          <div className="relative overflow-hidden rounded-md border border-linho px-6 py-10 text-center">
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img src="/marca.webp" alt="Vanuza Empreendimentos" className="relative mx-auto size-40 animate-surgir rounded-full shadow-[0_18px_50px_-18px_rgba(134,80,58,0.55)] md:size-52" />
            <p className="relative mt-5 text-[11px] uppercase tracking-[0.3em] text-cobre">Catálogo</p>
            <p className="relative mt-1 text-cacau">Escolha aqui e peça direto pelo WhatsApp.</p>
          </div>
        </section>
      )}

      <div className="mt-6 px-4">
        <MarcasQueRevendemos />
      </div>

      <Revelar className="mt-9 px-4">
        <TituloSecao titulo="Categorias" detalhe="encontre o seu estilo" href="/buscar" />
        <CategoriasDoInicio categorias={categorias} produtos={produtos} />
      </Revelar>

      {mundos[0] && <MundoDaCategoria mundo={mundos[0]} todas={categorias} />}

      <div className="mt-10 px-4">
        <Versiculo inicial={versiculoDaHora()} />
      </div>

      {colecoes.map(({ tema, pecas }) => (
        <Revelar key={tema.id} className="mt-10 px-4">
          <div className="mb-5 flex items-end justify-between gap-3">
            <div className="flex items-center gap-3">
              <span className="grid size-11 place-items-center rounded-full bg-areia text-cobre">
                <IconeCategoria icone={tema.icone} className="size-6" />
              </span>
              <div>
                <p className="mb-1 text-[10.5px] uppercase tracking-[0.3em] text-cobre">coleção</p>
                <h2 className="font-titulo text-[30px] font-light leading-none tracking-tight">{tema.nome}</h2>
              </div>
            </div>
            <Link href={`/buscar?tema=${tema.slug}`} className="flex shrink-0 items-center gap-1 pb-0.5 text-[13px] text-cobre-escuro">
              Ver tudo <ArrowRight className="size-3.5" />
            </Link>
          </div>
          <CarrosselProdutos produtos={pecas.slice(0, 12)} />
        </Revelar>
      ))}

      {mundos[1] && <MundoDaCategoria mundo={mundos[1]} todas={categorias} />}

      {promocoes.length > 0 && (
        <Revelar className="mt-10 px-4">
          <div className="relative -mx-4 overflow-hidden bg-chocolate px-4 py-9 md:mx-0 md:rounded-md md:px-8">
            <div className="relative">
              <TituloSecao titulo="Promoções" detalhe="por tempo limitado" href="/promocoes" escuro />
              <CarrosselProdutos produtos={promocoes.slice(0, 12)} escuro />
            </div>
          </div>
        </Revelar>
      )}

      {mundos[2] && <MundoDaCategoria mundo={mundos[2]} todas={categorias} />}

      <Revelar className="mt-10 px-4">
        <TituloSecao titulo="Novidades" detalhe="acabou de chegar" href="/buscar" />
        {novidades.length > 0 ? (
          <GradeProdutos produtos={novidades} />
        ) : (
          <div className="rounded-md border border-linho px-6 py-12 text-center">
            <p className="font-titulo text-2xl font-light">Novidades chegando</p>
            <p className="mt-1 text-sm text-cacau">Os produtos aparecem aqui assim que forem cadastrados.</p>
          </div>
        )}
        {produtos.length > novidades.length && (
          <Link href="/buscar" className="mx-auto mt-9 flex h-12 w-fit items-center gap-2.5 rounded-[4px] px-7 text-[11.5px] uppercase tracking-[0.18em] text-chocolate ring-1 ring-chocolate/60 transition hover:bg-chocolate hover:text-creme">
            Ver todos os {expandirOpcoes(produtos).length} produtos <ArrowRight className="size-4" />
          </Link>
        )}
      </Revelar>

      {mundos[3] && <MundoDaCategoria mundo={mundos[3]} todas={categorias} />}

      <Revelar className="mt-12 px-4">
        <a
          href={linkWhatsapp(loja.whatsapp, "Oi, Vanuza! Vim pelo catálogo.")}
          target="_blank"
          rel="noopener noreferrer"
          className="flex items-center gap-4 rounded-md border border-linho p-5 transition hover:bg-areia/60 active:scale-[0.99]"
        >
          <span className="grid size-11 shrink-0 place-items-center rounded-full bg-chocolate text-creme">
            <IconeWhatsapp className="size-5" />
          </span>
          <span className="flex-1">
            <span className="block font-medium">Não achou o que procura?</span>
            <span className="block text-sm text-cacau">Chama a Vanuza no WhatsApp: sempre chega novidade.</span>
          </span>
          <ArrowRight className="size-5 text-cobre" />
        </a>
      </Revelar>
    </div>
  );
}
