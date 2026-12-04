-- Lista 5 (04/12/2026): produtos que já existiam ganham as cores e fragrâncias novas como opções.
-- Quando um produto sozinho vira grupo, a foto que ele já tinha fica na opção original.
begin;

-- Opção nova (sem foto).
create or replace function pg_temp.op(i text, n text, p numeric default null, f text default null) returns jsonb language sql as
$$ select jsonb_build_object('id', i, 'nome', n, 'preco', p, 'foto', f, 'esgotado', false) $$;

update public.produtos set
  nome = $t$Eudora Glam Duo Clinical Batom Líquido Micropigmentação 3,5 g$t$, preco = 64.90, nome_variacoes = 'Cor',
  variacoes = jsonb_build_array(pg_temp.op('o1', 'Magenta Enigmático', null, fotos[1]), pg_temp.op('o2', 'Rosado Essencial')),
  descricao = $t$Batom líquido Duo Clinical Micropigmentação, da Eudora Glam. Efeito de lábios pigmentados de longa duração, com cuidado para a boca.

• Alta pigmentação e longa duração
• Magenta Enigmático: magenta intenso e marcante
• Rosado Essencial: rosado natural, para o dia a dia

Como usar: contorne os lábios com o aplicador e preencha.
Tamanho: 3,5 g.$t$
where nome = 'Eudora Duo Clinical Batom Líquido Micropigmentação Magenta Enigmático 3,5 g';

update public.produtos set
  nome = $t$Eudora Instance Sabonete Vegetal em Barra 4 x 80 g$t$, nome_variacoes = 'Fragrância',
  variacoes = jsonb_build_array(pg_temp.op('o1', 'Cereja e Amêndoas', null, fotos[1]), pg_temp.op('o2', 'Morango Irresistível'),
                                pg_temp.op('o3', 'Rosa Absoluta'), pg_temp.op('o4', 'Sortidos')),
  descricao = $t$Sabonete vegetal em barra da linha Instance, da Eudora. Fórmula vegana, com espuma cremosa e perfumes gostosos que ficam na pele depois do banho.

• Cereja e Amêndoas: floral oriental adocicado
• Morango Irresistível: frutado e doce
• Rosa Absoluta: floral e delicado
• Sortidos: uma caixa com fragrâncias variadas
• Fórmula vegetal e vegana

Como usar: faça espuma com água e aplique no corpo durante o banho.
O kit tem: 4 sabonetes de 80 g.$t$
where nome = 'Eudora Instance Cereja e Amêndoas Sabonete Vegetal 4 x 80 g';

update public.produtos set
  nome = $t$Cuide-se Bem Sabonete em Barra 4 x 80 g$t$, preco = 40, nome_variacoes = 'Fragrância',
  variacoes = jsonb_build_array(pg_temp.op('o1', 'Deleite', 38.90, fotos[1]), pg_temp.op('o2', 'Nuvem'), pg_temp.op('o3', 'Doçura na Pessegura')),
  descricao = $t$Sabonete em barra da linha Cuide-se Bem, de O Boticário. Limpa a pele com suavidade e deixa o banho perfumado com as fragrâncias queridinhas da linha.

• Deleite: perfume gourmand de chocolate
• Nuvem: suave e aconchegante
• Doçura na Pessegura: frutado de pêssego
• Caixa com 4 sabonetes

Como usar: faça espuma com água e aplique no corpo durante o banho.
O kit tem: 4 sabonetes de 80 g.$t$
where nome = 'Cuide-se Bem Deleite Sabonete em Barra 4 x 80 g';

update public.produtos set
  variacoes = variacoes || jsonb_build_array(pg_temp.op('o3', 'Ameixa Negra: loção hidratante 350 ml', 69.90)),
  descricao = $t$Refil da loção desodorante corporal Nativa SPA, de O Boticário. Hidrata, perfuma e deixa a pele macia, com menos plástico que a embalagem comum.

• Cereja Rouge: loção aveludada com óleo de quinoa e extrato de cereja, fragrância oriental frutal (350 ml)
• Ameixa: loção nutritiva, um clássico da linha (400 ml)
• Ameixa Negra: loção hidratante de perfume intenso (350 ml)

Como usar: coloque no frasco da loção ou use direto, aplicando no corpo após o banho.$t$
where nome = 'Nativa SPA Refil Loção Corporal' and not variacoes @> '[{"id": "o3"}]';

update public.produtos set
  variacoes = variacoes || jsonb_build_array(pg_temp.op('o3', 'Rosa Nude Conforto', 44.90)),
  descricao = replace(descricao, $t$• Rosa Nude Delicado: nude rosado para o dia a dia$t$,
    $t$• Rosa Nude Delicado: nude rosado para o dia a dia
• Rosa Nude Conforto: nude rosado suave$t$)
where nome = 'Eudora Matte Supreme Batom Líquido 4 ml' and not variacoes @> '[{"id": "o3"}]';

update public.produtos set
  nome_variacoes = 'Cor',
  variacoes = jsonb_build_array(pg_temp.op('o1', 'Marrom', null, fotos[1]), pg_temp.op('o2', 'Rosa')),
  descricao = $t$Gloss labial Chocolatudo, da Quem disse, Berenice?, inspirado na linha Deleite. Brilho com cor e cheirinho de chocolate.

• Marrom: chocolate, quentinho e elegante
• Rosa: rosado suave
• Pode ser usado sozinho ou por cima do batom

Como usar: aplique nos lábios com o aplicador.
Tamanho: 4 ml.$t$
where nome = 'Gloss Labial Deleite Chocolatudo 4 ml' and variacoes = '[]'::jsonb;

update public.produtos set
  variacoes = variacoes || jsonb_build_array(pg_temp.op('o3', 'Vinildex')),
  descricao = $t$Gloss labial da linha dos Sonhos, da Quem disse, Berenice?. Brilho de efeito espelhado, confortável e sem grudar.

• Cerejex: rosa cereja
• Douradex: dourado iluminado
• Vinildex: transparente, efeito vinil
• Use sozinho ou por cima do batom

Como usar: aplique nos lábios com o aplicador.
Tamanho: 4 ml.$t$
where nome = 'Gloss Labial dos Sonhos 4 ml' and not variacoes @> '[{"id": "o3"}]';

update public.produtos set
  nome = $t$Batom Hidratante 3,8 g$t$, nome_variacoes = 'Cor',
  variacoes = jsonb_build_array(pg_temp.op('o1', 'Rosax', null, fotos[1]), pg_temp.op('o2', 'Nudelina')),
  descricao = $t$Batom hidratante da Quem disse, Berenice?. Dá cor e cuida dos lábios ao mesmo tempo, com textura macia e confortável.

• Hidrata enquanto colore
• Rosax: rosa para usar todos os dias
• Nudelina: nude natural

Como usar: aplique direto nos lábios.
Tamanho: 3,8 g.$t$
where nome = 'Batom Hidratante Rosa Rosax 3,8 g';

update public.produtos set
  variacoes = variacoes || jsonb_build_array(pg_temp.op('o4', 'Noites de Verão')),
  descricao = replace(descricao, $t$• Amora e Flor de Pêssego: frutado e delicado$t$,
    $t$• Amora e Flor de Pêssego: frutado e delicado
• Noites de Verão: leve e refrescante$t$)
where nome = 'Natura Tododia Creme Hidratante Corporal 400 ml' and not variacoes @> '[{"id": "o4"}]';

update public.produtos set
  variacoes = jsonb_build_array(variacoes->0, variacoes->1, pg_temp.op('o4', '175F'), variacoes->2),
  descricao = replace(descricao, 'Cores: 100F, 160Q e 185F', 'Cores: 100F, 160Q, 175F e 185F')
where nome = 'Base Líquida Instamatte 30 ml' and not variacoes @> '[{"id": "o4"}]';

update public.produtos set
  nome = $t$Natura Una Deo Parfum 75 ml$t$, nome_variacoes = 'Fragrância',
  variacoes = jsonb_build_array(pg_temp.op('o1', 'Blush', null, fotos[1]), pg_temp.op('o2', 'Nude')),
  descricao = $t$Deo parfum feminino da linha Una, a perfumaria mais sofisticada da Natura, com fragrâncias elegantes e de assinatura marcante.

• Blush: delicada e envolvente
• Nude: suave, sensual e próxima da pele

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$
where nome = 'Natura Una Blush Deo Parfum 75 ml';

update public.produtos set preco = 59.90 where nome = 'Supermate Batom Líquido Vermelho Beijo que Fica 4 ml';

commit;
