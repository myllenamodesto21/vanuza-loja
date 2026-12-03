-- Correções da lista 4 (03/12/2026): Instalip é da linha Intense (O Boticário); Super Tint é batom líquido matte 4 ml.
begin;
update public.produtos set
  nome = $t$Intense Lápis Batom Instalip Mate Vinho Intenso 1,2 g$t$,
  marca = $t$O Boticário$t$,
  descricao = $t$Lápis batom Instalip, da linha Intense, de O Boticário, na cor Vinho Intenso. É 2 em 1: contorna e preenche os lábios com um só produto, com acabamento matte.

• Alta pigmentação já na primeira passada
• Textura macia, que desliza fácil
• Cor vinho intensa

Como usar: contorne os lábios e depois preencha toda a boca com o próprio lápis.
Tamanho: 1,2 g.$t$
where nome = $t$Lápis Batom Instalip Mate Vinho Intenso$t$;

update public.produtos set
  nome = $t$Super Tint Rosadotint Batom Líquido Matte 4 ml$t$,
  descricao = $t$Batom líquido Super Tint, da Quem disse, Berenice?, na cor rosa Rosadotint. Efeito matte com alta cobertura e longa duração.

• Até 16 horas de duração
• Alta cobertura, cor rosa
• Acabamento matte

Como usar: contorne os lábios com o aplicador e preencha. Espere secar antes de fechar a boca.
Tamanho: 4 ml.$t$
where nome = $t$Super Tint Rosadotint$t$;
commit;
select nome, marca from public.produtos where nome like '%Instalip%' or nome like '%Rosadotint%';
