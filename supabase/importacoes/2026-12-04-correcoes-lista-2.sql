begin;
-- Cuide-se Bem: tudo por R$ 95 (a Nuvem deixa de ter preço próprio)
update public.produtos set preco = 95.00,
  variacoes = (select jsonb_agg(jsonb_set(v, '{preco}', 'null'::jsonb) order by o) from jsonb_array_elements(variacoes) with ordinality e(v, o))
where nome = 'Cuide-se Bem Body Splash Desodorante Colônia 200 ml';

-- Imensi Alive: Eudora, feminino (confirmado na internet)
update public.produtos set marca = 'Eudora', publico = array['ela'], descricao = $t$Desodorante colônia feminina Imensi Alive, da linha Imensi, da Eudora. Uma fragrância floriental frutal, inspirada na orquídea tailandesa, com notas frutais, florais e amadeiradas.

• Família olfativa: floriental frutal
• Cruelty free

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$
where nome = 'Imensi Alive Desodorante Colônia 100 ml';

-- Elysée: 50 ml
update public.produtos set nome = 'Elysée Eau de Parfum 50 ml', descricao = $t$Eau de parfum feminino Elysée, de O Boticário, elegante e sofisticado, da família chypre floral amadeirada, com alta concentração e longa duração para ocasiões especiais.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 50 ml.$t$
where nome = 'Elysée Eau de Parfum';

-- Lyra: as duas são 75 ml
update public.produtos set nome = 'Eudora Lyra Desodorante Colônia 75 ml', descricao = $t$Desodorante colônia feminina da linha Lyra, da Eudora, com fragrâncias alegres e luminosas.

Fragrâncias:
• Lyra Happy
• Lyra Joy: leve, fresca, floral e frutal (chipre frutal)

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$
where nome = 'Eudora Lyra Desodorante Colônia';
commit;
select nome, preco, marca, publico from public.produtos where nome ~ '(Cuide-se Bem Body|Imensi|Elysée|Lyra)';
