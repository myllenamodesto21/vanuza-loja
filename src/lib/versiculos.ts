// Versículos do início (NVI): amor, Jesus, paz, força e prosperidade.
export const VERSICULOS: { texto: string; referencia: string }[] = [
  { texto: "Reveste-se de força e dignidade; sorri diante do futuro.", referencia: "Provérbios 31:25" },
  { texto: "Porque Deus tanto amou o mundo que deu o seu Filho Unigênito, para que todo o que nele crer não pereça, mas tenha a vida eterna.", referencia: "João 3:16" },
  { texto: "O amor é paciente, o amor é bondoso. Não inveja, não se vangloria, não se orgulha.", referencia: "1 Coríntios 13:4" },
  { texto: "Porque sou eu que conheço os planos que tenho para vocês, planos de fazê-los prosperar e não de causar dano, planos de dar a vocês esperança e um futuro.", referencia: "Jeremias 29:11" },
  { texto: "Venham a mim, todos os que estão cansados e sobrecarregados, e eu lhes darei descanso.", referencia: "Mateus 11:28" },
  { texto: "Nós amamos porque ele nos amou primeiro.", referencia: "1 João 4:19" },
  { texto: "Consagre ao Senhor tudo o que você faz, e os seus planos serão bem-sucedidos.", referencia: "Provérbios 16:3" },
  { texto: "Deixo-lhes a paz; a minha paz lhes dou. Não a dou como o mundo a dá. Não se perturbe o seu coração, nem tenham medo.", referencia: "João 14:27" },
  { texto: "Tudo posso naquele que me fortalece.", referencia: "Filipenses 4:13" },
  { texto: "Amado, oro para que você tenha boa saúde e tudo lhe corra bem, assim como vai bem a sua alma.", referencia: "3 João 1:2" },
  { texto: "Deleite-se no Senhor, e ele atenderá aos desejos do seu coração.", referencia: "Salmos 37:4" },
  { texto: "Sobretudo, amem-se sinceramente uns aos outros, porque o amor perdoa muitíssimos pecados.", referencia: "1 Pedro 4:8" },
  { texto: "O meu Deus suprirá todas as necessidades de vocês, de acordo com as suas gloriosas riquezas em Cristo Jesus.", referencia: "Filipenses 4:19" },
  { texto: "O Senhor é o meu pastor; de nada terei falta.", referencia: "Salmos 23:1" },
  { texto: "Sabemos que Deus age em todas as coisas para o bem daqueles que o amam, dos que foram chamados de acordo com o seu propósito.", referencia: "Romanos 8:28" },
  { texto: "Não fui eu que ordenei a você? Seja forte e corajoso! Não se apavore nem desanime, pois o Senhor, o seu Deus, estará com você por onde você andar.", referencia: "Josué 1:9" },
  { texto: "Graças ao grande amor do Senhor é que não somos consumidos, pois as suas misericórdias são inesgotáveis. Renovam-se cada manhã; grande é a tua fidelidade!", referencia: "Lamentações 3:22-23" },
  { texto: "Por isso não tema, pois estou com você; não tenha medo, pois sou o seu Deus. Eu o fortalecerei e o ajudarei.", referencia: "Isaías 41:10" },
];

// O versículo da hora: o dia é dividido em blocos de 80 minutos (18 no dia, um por versículo)
// e a ordem anda um passo por dia, para a mesma hora não repetir o mesmo versículo.
export function versiculoDaHora(agora = new Date()) {
  const partes = new Intl.DateTimeFormat("en-CA", {
    timeZone: "America/Manaus",
    year: "numeric",
    month: "2-digit",
    day: "2-digit",
    hour: "2-digit",
    minute: "2-digit",
    hourCycle: "h23",
  }).formatToParts(agora);
  const v = (t: string) => Number(partes.find((p) => p.type === t)?.value ?? 0);
  const minutos = v("hour") * 60 + v("minute");
  const dia = Math.floor(Date.UTC(v("year"), v("month") - 1, v("day")) / 86_400_000);
  return (Math.floor(minutos / 80) + dia * 7) % VERSICULOS.length;
}
