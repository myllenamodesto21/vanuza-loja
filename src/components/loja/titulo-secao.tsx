import { ArrowRight } from "@/components/icones";
import Link from "next/link";

import { cn } from "@/lib/utils";

export function TituloSecao({ titulo, detalhe, href, escuro = false }: { titulo: string; detalhe?: string; href?: string; escuro?: boolean }) {
  return (
    <div className="mb-5 flex items-end justify-between gap-3">
      <div>
        {detalhe && (
          <p className={cn("mb-1.5 text-[10.5px] uppercase tracking-[0.3em]", escuro ? "text-rose" : "text-cobre")}>{detalhe}</p>
        )}
        <h2 className={cn("font-titulo text-[30px] font-light leading-none tracking-tight", escuro && "text-creme")}>{titulo}</h2>
      </div>
      {href && (
        <Link href={href} className={cn("flex shrink-0 items-center gap-1 pb-0.5 text-[13px]", escuro ? "text-rose" : "text-cobre-escuro")}>
          Ver tudo <ArrowRight className="size-3.5" />
        </Link>
      )}
    </div>
  );
}
