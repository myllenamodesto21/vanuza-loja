import Link from "next/link";

import { MARCAS, type Marca } from "@/lib/marcas";

import { Revelar } from "./revelar";

function LogoDaMarca({ marca }: { marca: Marca }) {
  if (marca.logo) {
    // A logo vira máscara: assume a cor do texto, igual às outras marcas da faixa.
    const altura = 22;
    return (
      <span
        role="img"
        aria-label={marca.nome}
        className="block bg-current"
        style={{
          height: altura,
          width: (marca.logo.largura / marca.logo.altura) * altura,
          maskImage: `url(${marca.logo.arquivo})`,
          WebkitMaskImage: `url(${marca.logo.arquivo})`,
          maskSize: "contain",
          WebkitMaskSize: "contain",
          maskRepeat: "no-repeat",
          WebkitMaskRepeat: "no-repeat",
          maskPosition: "center",
          WebkitMaskPosition: "center",
        }}
      />
    );
  }
  return <span className={marca.estilo}>{marca.nome}</span>;
}

// Selo que gira devagar: texto em volta e o "visto" no meio.
function SeloOriginais() {
  return (
    <div className="relative grid size-[76px] shrink-0 place-items-center" aria-label="Revendedora oficial, produtos originais">
      <svg viewBox="0 0 100 100" className="absolute inset-0 size-full animate-[girar_24s_linear_infinite] motion-reduce:animate-none text-cobre" aria-hidden>
        <defs>
          <path id="circulo-selo" d="M50,50 m-38,0 a38,38 0 1,1 76,0 a38,38 0 1,1 -76,0" />
        </defs>
        {/* textLength: o texto dá exatamente uma volta no círculo (2π × 38), sem sobrar nem encavalar */}
        <text className="fill-current text-[9.5px] uppercase">
          <textPath href="#circulo-selo" textLength={236} lengthAdjust="spacing">
            Revendedora oficial · Originais ·
          </textPath>
        </text>
      </svg>
      <span className="grid size-9 place-items-center rounded-full bg-chocolate text-creme">
        <svg viewBox="0 0 24 24" className="size-4" fill="none" stroke="currentColor" strokeWidth={1.6} strokeLinecap="round" strokeLinejoin="round" aria-hidden>
          <path d="M12 3 4.5 6v5.5c0 4.5 3.2 8.3 7.5 9.5 4.3-1.2 7.5-5 7.5-9.5V6L12 3Z" />
          <path d="m8.8 12.2 2.2 2.2 4.2-4.4" />
        </svg>
      </span>
    </div>
  );
}

// Faixa das marcas: o selo de revendedora oficial e as logos passando devagar (para ao tocar).
// Tocar numa marca busca os produtos dela.
export function MarcasQueRevendemos() {
  const faixa = [...MARCAS, ...MARCAS];
  return (
    <Revelar>
      <section className="flex items-center gap-4 border-y border-linho py-5" aria-label="Marcas que revendemos">
        <SeloOriginais />
        <div className="min-w-0 flex-1">
          <p className="text-[10.5px] uppercase tracking-[0.3em] text-cobre">Revendedora oficial</p>
          <div className="group relative mt-2.5 overflow-hidden [mask-image:linear-gradient(to_right,transparent,black_8%,black_92%,transparent)]">
            <div className="flex w-max animate-[deslizar_48s_linear_infinite] motion-reduce:animate-none items-center gap-9 group-hover:[animation-play-state:paused] group-active:[animation-play-state:paused]">
              {faixa.map((m, i) => (
                <Link
                  key={`${m.nome}-${i}`}
                  href={`/buscar?marca=${encodeURIComponent(m.nome)}`}
                  aria-hidden={i >= MARCAS.length}
                  tabIndex={i >= MARCAS.length ? -1 : 0}
                  className="flex h-9 shrink-0 items-center whitespace-nowrap text-chocolate/70 transition hover:text-chocolate active:scale-95"
                >
                  <LogoDaMarca marca={m} />
                </Link>
              ))}
            </div>
          </div>
        </div>
      </section>
    </Revelar>
  );
}
