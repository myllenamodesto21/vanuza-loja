import { Revelar } from "./revelar";

// Provérbios 31:25 (NVI): a mulher que trabalha, vestida de força.
export const VERSICULO = {
  texto: "Reveste-se de força e dignidade; sorri diante do futuro.",
  referencia: "Provérbios 31:25",
};

export function Versiculo() {
  return (
    <Revelar>
      <figure className="relative mx-auto max-w-2xl overflow-hidden rounded-[28px] bg-gradient-to-br from-[#f3e6d9] via-[#f9f2ec] to-[#ead6c4] px-7 py-11 text-center text-chocolate ring-1 ring-white/80 md:py-14">
        <div className="pointer-events-none absolute -left-16 -top-16 size-48 rounded-full bg-rose/30 blur-3xl" />
        <div className="pointer-events-none absolute -bottom-20 -right-10 size-56 rounded-full bg-white/80 blur-3xl" />
        <div className="relative mx-auto mb-6 flex items-center justify-center gap-3 text-cobre">
          <span className="h-px w-10 bg-gradient-to-r from-transparent to-cobre/70" />
          <svg viewBox="0 0 24 24" className="size-4" fill="currentColor" aria-hidden>
            <path d="M12 2.5 13.6 10.4 21.5 12 13.6 13.6 12 21.5 10.4 13.6 2.5 12 10.4 10.4Z" />
          </svg>
          <span className="h-px w-10 bg-gradient-to-l from-transparent to-cobre/70" />
        </div>
        <blockquote className="relative font-titulo text-[25px] font-light leading-snug md:text-[32px]">
          “{VERSICULO.texto}”
        </blockquote>
        <figcaption className="relative mt-5 text-[11px] uppercase tracking-[0.32em] text-cobre">
          {VERSICULO.referencia}
        </figcaption>
      </figure>
    </Revelar>
  );
}
