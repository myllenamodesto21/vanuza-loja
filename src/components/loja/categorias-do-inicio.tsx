"use client";

import { useState } from "react";

import { categoriasDoDepartamento, DEPARTAMENTOS, type Categoria, type Departamento, type Produto } from "@/lib/produtos";
import { cn } from "@/lib/utils";

import { VitrineCategorias } from "./categorias";

// Início: as categorias de Beleza ou de Moda, trocando por abas.
export function CategoriasDoInicio({ categorias, produtos }: { categorias: Categoria[]; produtos: Produto[] }) {
  const mundos = DEPARTAMENTOS.filter((d) => categoriasDoDepartamento(categorias, d.id).length);
  const [mundo, setMundo] = useState<Departamento>(mundos[0]?.id ?? "beleza");
  return (
    <div>
      {mundos.length > 1 && (
        <div className="mb-4 flex gap-6 border-b border-linho">
          {mundos.map((d) => (
            <button
              key={d.id}
              type="button"
              onClick={() => setMundo(d.id)}
              className={cn("relative pb-2.5 text-[12px] uppercase tracking-[0.24em] transition", mundo === d.id ? "text-chocolate" : "text-cacau/60")}
            >
              {d.nome}
              {mundo === d.id && <span className="absolute inset-x-0 -bottom-px h-px bg-chocolate" />}
            </button>
          ))}
        </div>
      )}
      <div key={mundo} className="animate-surgir">
        <VitrineCategorias categorias={categoriasDoDepartamento(categorias, mundo)} todas={categorias} produtos={produtos} />
      </div>
    </div>
  );
}
