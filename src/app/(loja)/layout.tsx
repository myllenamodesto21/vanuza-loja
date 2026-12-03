import { Suspense } from "react";

import { BarraInferior } from "@/components/loja/barra-inferior";
import { Cabecalho } from "@/components/loja/cabecalho";
import { GavetaSacola } from "@/components/loja/gaveta-sacola";
import { Rodape } from "@/components/loja/rodape";
import { ProvedorSacola } from "@/components/loja/sacola";
import { MenuLoja } from "@/components/loja/menu-loja";
import { listarCategorias, listarProdutos, listarTemas, obterLoja } from "@/lib/dados";
import { MARCAS } from "@/lib/marcas";
import { estaNaCategoriaOuFilhas, PUBLICOS } from "@/lib/produtos";
import { connection } from "next/server";

async function RodapeDaLoja() {
  await connection();
  return <Rodape loja={await obterLoja()} />;
}

async function SacolaDaLoja() {
  await connection();
  const loja = await obterLoja();
  return <GavetaSacola whatsapp={loja.whatsapp} />;
}

async function MenuDaLoja() {
  await connection();
  const [categorias, produtos, temas] = await Promise.all([listarCategorias(), listarProdutos(), listarTemas()]);
  // Marcas: as da faixa de revendedora e as que aparecem nos produtos.
  const marcas = [...new Set([...MARCAS.map((m) => m.nome), ...produtos.map((p) => p.marca).filter((m): m is string => Boolean(m))])];
  const comProdutos = Object.fromEntries(categorias.map((c) => [c.id, produtos.filter((p) => estaNaCategoriaOuFilhas(p, c, categorias)).length]));
  return (
    <MenuLoja
      dados={{
        categorias,
        temas: temas.filter((t) => produtos.some((p) => p.temas.includes(t.id))),
        marcas,
        publicos: PUBLICOS.map((p) => p.id).filter((id) => produtos.some((p) => p.publico.includes(id))),
        comProdutos,
      }}
    />
  );
}

export default function LayoutDaLoja({ children }: { children: React.ReactNode }) {
  return (
    <ProvedorSacola>
      {/* Coluna da altura da tela: em página com pouco conteúdo, o rodapé fica embaixo, sem buraco. */}
      <div className="flex min-h-dvh flex-col">
        <Cabecalho />
        <main className="mx-auto w-full max-w-6xl flex-1">{children}</main>
        <Suspense>
          <RodapeDaLoja />
        </Suspense>
      </div>
      <Suspense>
        <SacolaDaLoja />
        <MenuDaLoja />
      </Suspense>
      <BarraInferior />
    </ProvedorSacola>
  );
}
