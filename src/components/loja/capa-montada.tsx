import { urlFoto } from "@/lib/produtos";
import { cn } from "@/lib/utils";

// Fundo das capas montadas: chocolate com um brilho rose gold, como as fotos de campanha.
export function FundoMontado({ manuscrito, className }: { manuscrito?: string; className?: string }) {
  return (
    <div aria-hidden className={cn("absolute inset-0 overflow-hidden bg-chocolate", className)}>
      <div className="absolute inset-0 bg-[radial-gradient(90%_70%_at_50%_30%,#7a5a44_0%,#4a362b_45%,#2b211c_100%)]" />
      <div className="absolute -left-1/4 top-[8%] size-[90%] rounded-full bg-rose/15 blur-3xl" />
      {manuscrito && (
        <span className="absolute inset-x-0 top-[2%] select-none text-center font-manuscrita text-[clamp(84px,30vw,220px)] leading-none text-rose/20">
          {manuscrito}
        </span>
      )}
    </div>
  );
}

// Uma moldura em arco, com filete rose gold, para a foto da peça (fundo branco vira o "papel" do arco).
function Arco({ foto, className, mini }: { foto: string; className?: string; mini?: boolean }) {
  return (
    <div className={cn("absolute rounded-t-full bg-gradient-to-b from-[#e7cdb4] via-rose to-cobre p-[3px] shadow-[0_24px_40px_-14px_rgba(0,0,0,0.7)]", className)}>
      <div className="size-full overflow-hidden rounded-t-full bg-white">
        {/* eslint-disable-next-line @next/next/no-img-element */}
        <img src={urlFoto(foto, mini) ?? ""} alt="" loading="lazy" draggable={false} className="size-full select-none object-cover" />
      </div>
    </div>
  );
}

// Peças em arcos: três (o do meio maior, à frente), duas ou uma.
export function ArcosDasPecas({ fotos, mini = false, className }: { fotos: string[]; mini?: boolean; className?: string }) {
  const [a, b, c] = fotos;
  return (
    <div className={cn("absolute", className)}>
      {fotos.length >= 3 ? (
        <>
          <Arco foto={b} mini={mini} className="left-0 top-[20%] h-[70%] w-[34%] -rotate-[4deg] opacity-95" />
          <Arco foto={c} mini={mini} className="right-0 top-[20%] h-[70%] w-[34%] rotate-[4deg] opacity-95" />
          <Arco foto={a} mini={mini} className="left-[25%] top-0 z-10 h-full w-[50%]" />
        </>
      ) : fotos.length === 2 ? (
        <>
          <Arco foto={b} mini={mini} className="right-[4%] top-[14%] h-[80%] w-[46%] rotate-[4deg]" />
          <Arco foto={a} mini={mini} className="left-[4%] top-0 z-10 h-[92%] w-[52%] -rotate-[2deg]" />
        </>
      ) : a ? (
        <Arco foto={a} mini={mini} className="left-[17%] top-0 h-full w-[66%]" />
      ) : null}
    </div>
  );
}
