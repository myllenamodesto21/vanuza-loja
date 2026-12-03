import type { Icon } from "@phosphor-icons/react";
import {
  Baby,
  Backpack,
  Bathtub,
  Confetti,
  Crown,
  Diamond,
  Dress,
  Eyeglasses,
  Flower,
  Gift,
  HairDryer,
  Handbag,
  Heart,
  HighHeel,
  Leaf,
  Sneaker,
  Snowflake,
  Sparkle,
  Star,
  Sun,
  TreeEvergreen,
  TShirt,
  Watch,
} from "@phosphor-icons/react/ssr";

type Props = { className?: string; strokeWidth?: number };

function Vestido(props: Props) {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={props.strokeWidth ?? 1.5} strokeLinecap="round" strokeLinejoin="round" className={props.className} aria-hidden>
      <path d="M9 2.5v3.2c0 .8-.4 1.5-1 2l-.3.2L9.5 11 5 21h14l-4.5-10 1.8-3.1-.3-.2c-.6-.5-1-1.2-1-2V2.5" />
      <path d="M9 2.5c1 1 2 1.5 3 1.5s2-.5 3-1.5" />
      <path d="M9.5 11h5" />
    </svg>
  );
}

function Perfume(props: Props) {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={props.strokeWidth ?? 1.5} strokeLinecap="round" strokeLinejoin="round" className={props.className} aria-hidden>
      <rect x="10" y="2.5" width="4" height="3" rx="0.6" />
      <path d="M10.5 5.5v2.2M13.5 5.5v2.2" />
      <rect x="5.5" y="7.7" width="13" height="13.8" rx="3.2" />
      <path d="M9 13.5c1.8-1.5 4.2-1.5 6 0" />
      <path d="M17 3.5h2.5M18.25 2.25v2.5" />
    </svg>
  );
}

function Salto(props: Props) {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={props.strokeWidth ?? 1.5} strokeLinecap="round" strokeLinejoin="round" className={props.className} aria-hidden>
      <path d="M3 9.5c0-1 .8-1.6 1.7-1.3 2.4.8 4 2.6 5.5 4.9 1 1.6 2.6 2.4 4.5 2.4H19c1.4 0 2.5 1.1 2.5 2.5v.5H8.5" />
      <path d="M3 9.5v3.5c0 1.5.6 3 1.6 4.1L5.5 18" />
      <path d="M5.5 18v3.5" />
    </svg>
  );
}

function Batom(props: Props) {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={props.strokeWidth ?? 1.5} strokeLinecap="round" strokeLinejoin="round" className={props.className} aria-hidden>
      <path d="M9.5 9.5V5.2c0-.5.3-.9.7-1.1L14 2.5v7" />
      <rect x="8.5" y="9.5" width="6.5" height="3.5" rx="0.6" />
      <path d="M8 13h7.5v7.5c0 .6-.4 1-1 1h-5.5c-.6 0-1-.4-1-1V13Z" />
    </svg>
  );
}

function Pincel(props: Props) {
  return (
    <svg viewBox="0 0 24 24" fill="none" stroke="currentColor" strokeWidth={props.strokeWidth ?? 1.5} strokeLinecap="round" strokeLinejoin="round" className={props.className} aria-hidden>
      <path d="M14.5 3.5c2 0 3.5 1.8 3.5 4.2 0 1.6-.8 3-2 3.8h-3c-1.2-.8-2-2.2-2-3.8 0-2.4 1.5-4.2 3.5-4.2Z" />
      <path d="M13 11.5h3l-.6 3h-1.8z" />
      <path d="M14.5 14.5 9 21" />
    </svg>
  );
}

const PHOSPHOR: Record<string, Icon> = {
  vestido: Dress,
  camisa: TShirt,
  infantil: Baby,
  sapato: HighHeel,
  tenis: Sneaker,
  bolsa: Handbag,
  mochila: Backpack,
  joia: Diamond,
  relogio: Watch,
  oculos: Eyeglasses,
  presente: Gift,
  coracao: Heart,
  coroa: Crown,
  sparkles: Sparkle,
  cabelo: HairDryer,
  banho: Bathtub,
  natal: TreeEvergreen,
  flor: Flower,
  sol: Sun,
  inverno: Snowflake,
  festa: Confetti,
  estrela: Star,
  folha: Leaf,
};

const PROPRIOS: Record<string, (p: Props) => React.ReactElement> = {
  vestido: Vestido,
  perfume: Perfume,
  sapato: Salto,
  batom: Batom,
  pincel: Pincel,
};

export const ICONES_CATEGORIA: { chave: string; nome: string }[] = [
  { chave: "perfume", nome: "Perfume" },
  { chave: "vestido", nome: "Vestido" },
  { chave: "camisa", nome: "Camisa" },
  { chave: "infantil", nome: "Infantil" },
  { chave: "sapato", nome: "Salto" },
  { chave: "tenis", nome: "Tênis" },
  { chave: "bolsa", nome: "Bolsa" },
  { chave: "batom", nome: "Maquiagem" },
  { chave: "pincel", nome: "Pincel" },
  { chave: "cabelo", nome: "Cabelo" },
  { chave: "banho", nome: "Corpo e banho" },
  { chave: "mochila", nome: "Mochila" },
  { chave: "joia", nome: "Joia" },
  { chave: "relogio", nome: "Relógio" },
  { chave: "oculos", nome: "Óculos" },
  { chave: "presente", nome: "Presente" },
  { chave: "coracao", nome: "Coração" },
  { chave: "coroa", nome: "Coroa" },
  { chave: "sparkles", nome: "Brilho" },
];

// Categoria com o ícone padrão (brilho): adivinha pelo nome (ex.: "Maquiagem" vira o batom).
const PELO_NOME: [RegExp, string][] = [
  [/maqui|make|batom|beleza/, "batom"],
  [/cabel|hair|capilar/, "cabelo"],
  [/kit|present|gift/, "presente"],
  [/cosm[eé]t|corpo|banho|hidrat|skin/, "banho"],
  [/perfum|fragr/, "perfume"],
  [/femin|vestid|mulher/, "vestido"],
  [/mascul|homem|camis/, "camisa"],
  [/infant|crian|kids|beb/, "infantil"],
  [/cal[cç]ad|sapat|sand/, "sapato"],
  [/t[eê]nis/, "tenis"],
  [/bols/, "bolsa"],
  [/joia|bijou|acess/, "joia"],
  [/rel[oó]g/, "relogio"],
  [/[oó]culos/, "oculos"],
];

export function iconeDaCategoria(c: { icone: string; nome: string; slug?: string }) {
  if (c.icone && c.icone !== "sparkles") return c.icone;
  const texto = `${c.nome} ${c.slug ?? ""}`.toLowerCase();
  return PELO_NOME.find(([re]) => re.test(texto))?.[1] ?? "sparkles";
}

// Ícones dos temas (Natal, Dia das Mães, Verão...).
export const ICONES_TEMA: { chave: string; nome: string }[] = [
  { chave: "natal", nome: "Natal" },
  { chave: "coracao", nome: "Coração" },
  { chave: "flor", nome: "Flor" },
  { chave: "sol", nome: "Verão" },
  { chave: "inverno", nome: "Inverno" },
  { chave: "festa", nome: "Festa" },
  { chave: "estrela", nome: "Estrela" },
  { chave: "presente", nome: "Presente" },
  { chave: "folha", nome: "Natureza" },
  { chave: "sparkles", nome: "Brilho" },
];

export function IconeCategoria({ icone, className }: { icone: string } & Props) {
  const Proprio = PROPRIOS[icone];
  if (Proprio) return <Proprio className={className} strokeWidth={1.2} />;
  const Desenho = PHOSPHOR[icone] ?? Sparkle;
  return <Desenho weight="light" className={className} aria-hidden />;
}
