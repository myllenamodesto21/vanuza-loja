import { urlFoto } from "@/lib/produtos";
import { cn } from "@/lib/utils";

// Capas montadas de moda, no estilo de revista: fundo creme quente, palavra manuscrita bem
// suave ao fundo e as peças soltas, sem moldura. O branco da foto some no fundo (multiply)
// e as bordas são esfumadas, então a peça parece fotografada ali mesmo.
export function FundoMontado({ manuscrito, className }: { manuscrito?: string; className?: string }) {
  return (
    <div aria-hidden className={cn("absolute inset-0 overflow-hidden bg-[#f1e9df]", className)}>
      <div className="absolute inset-0 bg-[radial-gradient(80%_60%_at_50%_35%,#fbf8f4_0%,#f1e9df_55%,#e5d6c5_100%)]" />
      {manuscrito && (
        <span className="absolute inset-x-0 top-[3%] select-none text-center font-manuscrita text-[clamp(90px,32vw,230px)] leading-none text-cobre/15">
          {manuscrito}
        </span>
      )}
    </div>
  );
}

function Peca({ foto, className, mini }: { foto: string; className?: string; mini?: boolean }) {
  return (
    <div className={cn("absolute mix-blend-multiply", className)}>
      {/* eslint-disable-next-line @next/next/no-img-element */}
      <img
        src={urlFoto(foto, mini) ?? ""}
        alt=""
        loading="lazy"
        draggable={false}
        className="size-full select-none object-contain mix-blend-multiply brightness-[1.04] contrast-[1.06] [mask-image:radial-gradient(ellipse_72%_78%_at_50%_50%,black_70%,transparent_100%)]"
      />
    </div>
  );
}

// As peças lado a lado: a do meio maior e à frente, as dos lados um pouco atrás.
// Tudo em multiply (o grupo e cada peça), sem z-index nem opacidade, para o branco sumir no fundo.
export function PecasSoltas({ fotos, mini = false, className }: { fotos: string[]; mini?: boolean; className?: string }) {
  const [a, b, c] = fotos;
  return (
    <div className={cn("absolute mix-blend-multiply", className)}>
      {fotos.length >= 3 ? (
        <>
          <Peca foto={b} mini={mini} className="left-[-4%] top-[14%] h-[82%] w-[42%]" />
          <Peca foto={c} mini={mini} className="right-[-4%] top-[14%] h-[82%] w-[42%]" />
          <Peca foto={a} mini={mini} className="left-[22%] top-0 h-full w-[56%]" />
        </>
      ) : fotos.length === 2 ? (
        <>
          <Peca foto={b} mini={mini} className="right-0 top-[10%] h-[88%] w-[54%]" />
          <Peca foto={a} mini={mini} className="left-0 top-0 h-full w-[58%]" />
        </>
      ) : a ? (
        <Peca foto={a} mini={mini} className="inset-0" />
      ) : null}
    </div>
  );
}
