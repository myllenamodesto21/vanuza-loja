-- Lista 6 (04/12/2026): quase toda a perfumaria já estava cadastrada. Só preços e opções atualizados.
-- Regra: diferença de até R$ 1 entre listas fica com o maior; diferença maior fica com o preço da lista mais nova.
begin;

create or replace function pg_temp.preco_da_opcao(v jsonb, nome text, preco numeric) returns jsonb language sql as
$$ select jsonb_agg(case when e->>'nome' = nome then jsonb_set(e, '{preco}', coalesce(to_jsonb(preco), 'null'::jsonb)) else e end order by i)
   from jsonb_array_elements(v) with ordinality as x(e, i) $$;

create or replace function pg_temp.nome_da_opcao(v jsonb, antigo text, novo text) returns jsonb language sql as
$$ select jsonb_agg(case when e->>'nome' = antigo then jsonb_set(e, '{nome}', to_jsonb(novo)) else e end order by i)
   from jsonb_array_elements(v) with ordinality as x(e, i) $$;

-- Uomini: Spirit e Black a R$ 209,90; Infinite fica em R$ 210 (R$ 0,10 de diferença).
update public.produtos set preco = 209.90, variacoes = pg_temp.preco_da_opcao(variacoes, 'Black', null)
where nome = 'Uomini Desodorante Colônia 100 ml';

-- O.U.i: Hôtel de Ville 193 R$ 389,90 (era 389), L'Or de Méditerranée R$ 339,90 (era 330), Mon Amie 037.
update public.produtos set preco = 334,
  variacoes = pg_temp.nome_da_opcao(pg_temp.preco_da_opcao(pg_temp.preco_da_opcao(variacoes, 'Hôtel de Ville 193', 389.90), $t$L'Or de Méditerranée$t$, 339.90), 'Mon Amie', 'Mon Amie 037'),
  descricao = replace(descricao, 'Paradis Rouge, Mon Amie, ', 'Paradis Rouge, Mon Amie 037, ')
where nome = 'O.U.i Eau de Parfum 75 ml';

-- Club 6 Voyage: R$ 154,90 (era 157).
update public.produtos set variacoes = pg_temp.preco_da_opcao(variacoes, 'Voyage', 154.90)
where nome = 'Eudora Club 6 Perfume Masculino 95 ml';

-- Her Code Climax: R$ 255.
update public.produtos set variacoes = pg_temp.preco_da_opcao(variacoes, 'Climax', 255)
where nome = 'Her Code Eau de Parfum 50 ml';

-- Liz: entra o Novo Liz; todas a R$ 175 (R$ 174,90 arredondado para cima).
update public.produtos set preco = 175,
  variacoes = jsonb_build_array(jsonb_build_object('id', 'o4', 'nome', 'Novo Liz', 'preco', null, 'foto', null, 'esgotado', false)) || variacoes,
  descricao = replace(descricao, $t$Fragrâncias: Liz D'Essence, Liz Sublime e Liz Aura.$t$, $t$Fragrâncias: Novo Liz, Liz D'Essence, Liz Sublime e Liz Aura.$t$)
where nome = 'Liz Desodorante Colônia 100 ml' and not variacoes @> '[{"id": "o4"}]';

commit;
