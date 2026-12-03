import { ArrowRight } from "lucide-react";
import Link from "next/link";
import { connection } from "next/server";

import { VitrineCategorias } from "@/components/loja/categorias";
import { CarrosselProdutos } from "@/components/loja/carrossel-produtos";
import { GradeProdutos } from "@/components/loja/cartao-produto";
import { IconeWhatsapp } from "@/components/loja/icone-whatsapp";
import { Revelar } from "@/components/loja/revelar";
import { TituloSecao } from "@/components/loja/titulo-secao";
import { Versiculo } from "@/components/loja/versiculo";
import { Vitrine } from "@/components/loja/vitrine";
import { listarCategorias, listarProdutos, obterLoja } from "@/lib/dados";
import { emPromocao, type Produto } from "@/lib/produtos";
import { linkWhatsapp } from "@/lib/whatsapp";

// Peças da vitrine: destaques, depois promoções, depois as mais novas (só as com foto).
function pecasDaVitrine(produtos: Produto[]) {
  const comFoto = produtos.filter((p) => p.fotos.length && !p.esgotado);
  const ordem = [...comFoto.filter((p) => p.destaque), ...comFoto.filter((p) => emPromocao(p)), ...comFoto];
  return [...new Map(ordem.map((p) => [p.id, p])).values()].slice(0, 6);
}

export default async function Inicio() {
  await connection();
  const [loja, categorias, produtos] = await Promise.all([obterLoja(), listarCategorias(), listarProdutos()]);

  const vitrine = pecasDaVitrine(produtos);
  const promocoes = produtos.filter((p) => !p.esgotado && emPromocao(p));
  const novidades = produtos.slice(0, 12);

  return (
    <div className="pb-barra md:pb-0">
      {vitrine.length > 0 ? (
        <div className="pt-1">
          <Vitrine produtos={vitrine} categorias={categorias} />
        </div>
      ) : (
        <section className="px-4 pt-2">
          <div className="relative overflow-hidden rounded-[30px] bg-gradient-to-br from-[#f3e6d9] via-[#f8efe7] to-[#ead6c4] px-6 py-10 text-center ring-1 ring-white/70">
            <div className="pointer-events-none absolute -right-16 -top-16 size-56 rounded-full bg-rose/25 blur-3xl" />
            {/* eslint-disable-next-line @next/next/no-img-element */}
            <img src="/marca.webp" alt="Vanuza Empreendimentos" className="relative mx-auto size-40 animate-surgir rounded-full shadow-[0_18px_50px_-18px_rgba(134,80,58,0.55)] md:size-52" />
            <p className="relative mt-5 text-[11px] uppercase tracking-[0.3em] text-cobre">Catálogo</p>
            <p className="relative mt-1 text-cacau">Escolha aqui e peça direto pelo WhatsApp.</p>
          </div>
        </section>
      )}

      <Revelar className="mt-9 px-4">
        <TituloSecao titulo="Categorias" detalhe="encontre o seu estilo" href="/buscar" />
        <VitrineCategorias categorias={categorias} produtos={produtos} />
      </Revelar>

      <div className="mt-10 px-4">
        <Versiculo />
      </div>

      {promocoes.length > 0 && (
        <Revelar className="mt-10 px-4">
          <div className="relative -mx-4 overflow-hidden bg-chocolate px-4 py-8 md:mx-0 md:rounded-[28px] md:px-8">
            <div className="brilho-rose pointer-events-none absolute inset-0 animate-brilho opacity-20" />
            <div className="relative">
              <TituloSecao titulo="Promoções" detalhe="por tempo limitado" href="/promocoes" escuro />
              <CarrosselProdutos produtos={promocoes.slice(0, 12)} escuro />
            </div>
          </div>
        </Revelar>
      )}

      <Revelar className="mt-10 px-4">
        <TituloSecao titulo="Novidades" detalhe="acabou de chegar" href="/buscar" />
        {novidades.length > 0 ? (
          <GradeProdutos produtos={novidades} />
        ) : (
          <div className="rounded-3xl bg-areia/60 px-6 py-12 text-center">
            <p className="font-titulo text-2xl font-light">Novidades chegando</p>
            <p className="mt-1 text-sm text-cacau">Os produtos aparecem aqui assim que forem cadastrados.</p>
          </div>
        )}
        {produtos.length > novidades.length && (
          <Link href="/buscar" className="mx-auto mt-8 flex h-12 w-fit items-center gap-2 rounded-full px-6 text-sm text-chocolate ring-1 ring-chocolate/25 transition hover:bg-chocolate hover:text-creme">
            Ver todos os produtos <ArrowRight className="size-4" />
          </Link>
        )}
      </Revelar>

      <Revelar className="mt-12 px-4">
        <a
          href={linkWhatsapp(loja.whatsapp, "Oi, Vanuza! Vim pelo catálogo.")}
          target="_blank"
          rel="noopener noreferrer"
          className="flex items-center gap-4 rounded-[24px] bg-areia/70 p-5 ring-1 ring-linho/70 transition active:scale-[0.99]"
        >
          <span className="grid size-12 shrink-0 place-items-center rounded-full bg-whatsapp text-white">
            <IconeWhatsapp className="size-6" />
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
