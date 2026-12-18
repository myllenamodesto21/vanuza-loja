import { ArrowRight } from "@/components/icones";
import Link from "next/link";
import { connection } from "next/server";

import { IconeCategoria } from "@/components/icone-categoria";
import { VitrineCategorias } from "@/components/loja/categorias";
import { FundoMontado, PecasSoltas } from "@/components/loja/capa-montada";
import { CarrosselProdutos } from "@/components/loja/carrossel-produtos";
import { GradeProdutos } from "@/components/loja/cartao-produto";
import { IconeWhatsapp } from "@/components/loja/icone-whatsapp";
import { MarcasQueRevendemos } from "@/components/loja/marcas";
import { Revelar } from "@/components/loja/revelar";
import { TituloSecao } from "@/components/loja/titulo-secao";
import { Versiculo } from "@/components/loja/versiculo";
import { MundoDaCategoria, montarMundos } from "@/components/loja/mundo-da-categoria";
import { Vitrine } from "@/components/loja/vitrine";
import { CAPA_BELEZA, fotosParaCapa, montarDestaques } from "@/lib/destaques";
import { listarCategorias, listarProdutos, listarTemas, obterLoja } from "@/lib/dados";
import {
  categoriasDoDepartamento,
  emPromocao,
  estaNoDepartamento,
  expandirOpcoes,
  produtoEsgotado,
  type Categoria,
  type Departamento,
  type Produto,
  type Tema,
} from "@/lib/produtos";
import { cn } from "@/lib/utils";
import { versiculoDaHora } from "@/lib/versiculos";
import { linkWhatsapp } from "@/lib/whatsapp";

// Coleções (Natal, Ano novo...) separadas por departamento: os kits de Natal na Beleza, os vestidos na Moda.
function colecoesDo(temas: Tema[], produtos: Produto[]) {
  return temas
    .map((t) => ({ tema: t, pecas: produtos.filter((p) => p.temas.includes(t.id) && !produtoEsgotado(p)) }))
    .filter((c) => c.pecas.length > 0);
}

const FRASES: Record<Departamento, { chamada: string; colecao: string }> = {
  beleza: { chamada: "perfumes, maquiagem, corpo e cabelos", colecao: "presentes de beleza" },
  moda: { chamada: "vestidos, looks e bolsas", colecao: "looks da coleção" },
};

export default async function Inicio() {
  await connection();
  // No início cada produto aparece uma vez só (com "4 fragrâncias" no cartão); as opções ficam dentro dele.
  const [loja, categorias, produtos, temas] = await Promise.all([obterLoja(), listarCategorias(), listarProdutos(), listarTemas()]);

  const promocoes = produtos.filter((p) => !produtoEsgotado(p) && emPromocao(p));
  const beleza = produtos.filter((p) => estaNoDepartamento(p, "beleza", categorias));
  const moda = produtos.filter((p) => estaNoDepartamento(p, "moda", categorias) && !estaNoDepartamento(p, "beleza", categorias));
  const catBeleza = categorias.filter((c) => c.departamento === "beleza");
  const catModa = categorias.filter((c) => c.departamento === "moda");
  // Kits e Presentes fica fora dos banners: os kits já aparecem na coleção de Natal logo acima.
  const mundosBeleza = montarMundos(catBeleza.filter((c) => c.slug !== "kits-e-presentes"), beleza, 4);
  const mundosModa = montarMundos(catModa, moda, 2);
  // Banner do topo: campanhas mais bonitas e banners montados de moda (não mais as novidades).
  const destaques = montarDestaques(produtos, categorias, moda);
  // A porta "Moda" usa peças diferentes das que já estão no banner do topo.
  const noTopo = new Set(destaques.flatMap((d) => (d.tipo === "montado" ? d.fotos : [])));
  const capaModa = fotosParaCapa(moda, 3, noTopo);

  return (
    <div>
      {destaques.length > 0 && (
        <div className="pt-1">
          <Vitrine destaques={destaques} />
        </div>
      )}

      {/* As duas portas da loja: cada uma leva à sua parte da página. */}
      {moda.length > 0 && beleza.length > 0 && (
        <Revelar className="mt-8 px-4">
          <p className="mb-3 text-center text-[10.5px] uppercase tracking-[0.3em] text-cobre">o que você procura hoje?</p>
          <div className="grid grid-cols-2 gap-3 md:gap-5">
            <Porta href="#beleza" nome="Beleza" detalhe={`${expandirOpcoes(beleza).length} produtos`} foto={CAPA_BELEZA} />
            <Porta href="#moda" nome="Moda" detalhe={`${moda.length} peças`} montadas={capaModa.length >= 3 ? capaModa : fotosParaCapa(moda, 3)} />
          </div>
        </Revelar>
      )}

      <ParteDaLoja
        id="beleza"
        nome="Beleza"
        produtos={beleza}
        categorias={categorias}
        doDepartamento={categoriasDoDepartamento(categorias, "beleza")}
        temas={temas}
        mundos={mundosBeleza}
        marcas
      />

      <div className="mt-12 px-4">
        <Versiculo inicial={versiculoDaHora()} />
      </div>

      {moda.length > 0 && (
        <ParteDaLoja
          id="moda"
          nome="Moda"
          produtos={moda}
          categorias={categorias}
          doDepartamento={categoriasDoDepartamento(categorias, "moda")}
          temas={temas}
          mundos={mundosModa}
          destacado
        />
      )}

      {promocoes.length > 0 && (
        <Revelar className="mt-12 px-4">
          <div className="relative -mx-4 overflow-hidden bg-chocolate px-4 py-9 md:mx-0 md:rounded-md md:px-8">
            <TituloSecao titulo="Promoções" detalhe="por tempo limitado" href="/promocoes" escuro />
            <CarrosselProdutos produtos={promocoes.slice(0, 12)} escuro />
          </div>
        </Revelar>
      )}

      {produtos.length > 0 && (
        <Link href="/buscar" className="mx-auto mt-10 flex h-12 w-fit items-center gap-2.5 rounded-[4px] px-7 text-[11.5px] uppercase tracking-[0.18em] text-chocolate ring-1 ring-chocolate/60 transition hover:bg-chocolate hover:text-creme">
          Ver todos os {expandirOpcoes(produtos).length} produtos <ArrowRight className="size-4" />
        </Link>
      )}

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

// Porta com foto de campanha ou, sem campanha (moda), com as peças montadas em arcos.
function Porta({ href, nome, detalhe, foto, montadas }: { href: string; nome: string; detalhe: string; foto?: string; montadas?: string[] }) {
  return (
    <a href={href} className="group relative block aspect-[4/5] overflow-hidden rounded-md bg-areia md:aspect-[16/9]">
      {foto ? (
        // eslint-disable-next-line @next/next/no-img-element
        <img src={foto} alt="" className="absolute inset-0 size-full object-cover transition duration-700 group-hover:scale-[1.03]" />
      ) : (
        <>
          <FundoMontado />
          <PecasSoltas fotos={montadas ?? []} mini className="inset-x-[2%] top-[5%] h-[64%] transition duration-700 group-hover:scale-[1.03] md:inset-x-[18%] md:h-[72%]" />
        </>
      )}
      {foto && <span className="absolute inset-0 bg-gradient-to-t from-chocolate/85 via-chocolate/20 to-transparent" />}
      <span className={`absolute inset-x-0 bottom-0 p-4 md:p-6 ${foto ? "text-creme" : "text-chocolate"}`}>
        <span className="block font-titulo text-[30px] font-light leading-none tracking-tight md:text-[44px]">{nome}</span>
        <span className={`mt-2 flex items-center gap-1.5 text-[11px] uppercase tracking-[0.2em] ${foto ? "text-creme/85" : "text-cobre-escuro"}`}>
          {detalhe} <ArrowRight className="size-3.5" />
        </span>
      </span>
    </a>
  );
}

type Mundos = ReturnType<typeof montarMundos>;

// Uma parte inteira da loja (Beleza ou Moda): abertura, categorias, coleções, banners e novidades, sem misturar.
function ParteDaLoja({
  id,
  nome,
  produtos,
  categorias,
  doDepartamento,
  temas,
  mundos,
  marcas = false,
  destacado = false,
}: {
  id: Departamento;
  nome: string;
  produtos: Produto[];
  categorias: Categoria[];
  doDepartamento: Categoria[];
  temas: Tema[];
  mundos: Mundos;
  marcas?: boolean;
  destacado?: boolean;
}) {
  if (!produtos.length) return null;
  const colecoes = colecoesDo(temas, produtos);
  const novidades = produtos.slice(0, 8);
  const ver = `/buscar?departamento=${id}`;

  return (
    <section id={id} className={cn("scroll-mt-20", destacado ? "mt-12 bg-areia/70 pb-12 pt-10" : "mt-12")}>
      <div className="px-4">
        <div className="flex items-end justify-between gap-3 border-b border-chocolate/15 pb-4">
          <div>
            <p className="mb-1 text-[10.5px] uppercase tracking-[0.3em] text-cobre">{FRASES[id].chamada}</p>
            <h2 className="font-titulo text-[44px] font-light leading-none tracking-tight md:text-[56px]">{nome}</h2>
          </div>
          <Link href={ver} className="flex shrink-0 items-center gap-1 pb-1 text-[13px] text-cobre-escuro">
            Ver tudo <ArrowRight className="size-3.5" />
          </Link>
        </div>
        <div className="mt-5">
          <VitrineCategorias categorias={doDepartamento} todas={categorias} produtos={produtos} />
        </div>
      </div>

      {mundos[0] && <MundoDaCategoria mundo={mundos[0]} todas={categorias} />}

      {colecoes.map(({ tema, pecas }) => (
        <Revelar key={tema.id} className="mt-10 px-4">
          <div className="mb-5 flex items-end justify-between gap-3">
            <div className="flex items-center gap-3">
              <span className={cn("grid size-11 place-items-center rounded-full text-cobre", destacado ? "bg-creme" : "bg-areia")}>
                <IconeCategoria icone={tema.icone} className="size-6" />
              </span>
              <div>
                <p className="mb-1 text-[10.5px] uppercase tracking-[0.3em] text-cobre">{FRASES[id].colecao}</p>
                <h3 className="font-titulo text-[30px] font-light leading-none tracking-tight">{tema.nome}</h3>
              </div>
            </div>
            <Link href={`/buscar?tema=${tema.slug}&departamento=${id}`} className="flex shrink-0 items-center gap-1 pb-0.5 text-[13px] text-cobre-escuro">
              Ver tudo <ArrowRight className="size-3.5" />
            </Link>
          </div>
          <CarrosselProdutos produtos={pecas.slice(0, 12)} />
        </Revelar>
      ))}

      {mundos[1] && <MundoDaCategoria mundo={mundos[1]} todas={categorias} />}

      {marcas && (
        <div className="mt-10 px-4">
          <MarcasQueRevendemos />
        </div>
      )}

      {mundos[2] && <MundoDaCategoria mundo={mundos[2]} todas={categorias} />}

      <Revelar className="mt-10 px-4">
        <TituloSecao titulo={`Novidades em ${nome.toLowerCase()}`} detalhe="acabou de chegar" href={ver} />
        <GradeProdutos produtos={novidades} />
      </Revelar>

      {mundos[3] && <MundoDaCategoria mundo={mundos[3]} todas={categorias} />}
    </section>
  );
}
