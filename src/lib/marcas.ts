// Marcas que a loja revende. Para trocar o nome escrito pela logo oficial, ponha o arquivo
// (SVG ou PNG com fundo transparente) em public/marcas/ e preencha `logo` com a proporção.
export type Marca = {
  nome: string;
  busca: string; // termo da busca ao tocar na marca
  logo?: { arquivo: string; largura: number; altura: number };
  estilo?: string; // como o nome aparece enquanto não há logo
};

export const MARCAS: Marca[] = [
  // Logo oficial do pacote público do Natura Design System (@naturacosmeticos/natds-themes).
  { nome: "Natura", busca: "natura", logo: { arquivo: "/marcas/natura.svg", largura: 148, altura: 32 } },
  { nome: "O Boticário", busca: "boticário", estilo: "font-titulo text-[19px] font-light italic tracking-tight" },
  { nome: "Eudora", busca: "eudora", estilo: "font-titulo text-[17px] font-light uppercase tracking-[0.32em]" },
  { nome: "Quem disse, Berenice?", busca: "berenice", estilo: "font-titulo text-[16px] font-medium lowercase tracking-tight" },
  { nome: "Avon", busca: "avon", estilo: "font-titulo text-[18px] font-normal uppercase tracking-[0.18em]" },
  { nome: "O.U.i Paris", busca: "o.u.i", estilo: "font-titulo text-[17px] font-light uppercase tracking-[0.22em]" },
  { nome: "Di'Paz Calçados", busca: "di'paz", estilo: "font-titulo text-[17px] font-normal tracking-[0.06em]" },
];
