-- Parte 9 das fotos: Quem disse Berenice, necessaires, Siàge, O.U.i e Eudora.
-- Fotos dos produtos (prints dos sites das marcas), só onde a foto estava vazia.
begin;
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Marrom' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/qdb-gloss-chocolatudo-marrom.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Gloss Labial Deleite Chocolatudo 4 ml';
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Rosa' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/qdb-gloss-chocolatudo-rosa.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Gloss Labial Deleite Chocolatudo 4 ml';
update produtos set fotos = array['/fotos-catalogo/qdb-mascara-lavanda.webp'] where nome = 'Máscara para Cílios e Sobrancelhas Lavanda Toda Colorida 10 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/qdb-lapiseira-clarete.webp'] where nome = 'Lapiseira para Sobrancelhas Clarete' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/qdb-meninas-hidratante-labial.webp'] where nome = 'As Meninas Superpoderosas Hidratante Labial Uma Heroína o Tempo Todo 9 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/qdb-harry-potter-paleta.webp'] where nome = 'Harry Potter Paleta Multifuncional Bem-vindo a Hogwarts' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/qdb-batom-rosa-250.webp'] where nome = 'Batom Cremoso Rosa 250 3,8 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/necessaire-pink-niina.webp'] where nome = 'Necessaire Pink Niina Secrets' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/glam-amulips-case-rosa.webp'] where nome = 'Eudora Glam Amulips Case para Batom Rosa Glamour' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/siage-scalp-serum.webp'] where nome = 'Siàge Scalp Rebalance Sérum Capilar Multidimensional 48 ml' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/niina-gloss-turmalina.webp'] where nome = 'Niina Secrets Gloss Crystal Cream Turmalina 7 ml' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/necessaire-dourada-transparente.webp'] where nome = 'Necessaire Dourada Transparente Eudora Collection' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/kit-siage-curvas.webp'] where nome = 'Kit Siàge Pro Cronology Curvas: Shampoo 250 ml + Condicionador 200 ml' and coalesce(cardinality(fotos), 0) = 0;
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Iconique 001 Intense' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/oui-iconique-intense.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'O.U.i Eau de Parfum 75 ml';
update produtos set fotos = array['/fotos-catalogo/oui-lamour-esse-sabonete.webp'] where nome = 'O.U.i L''Amour-Esse 142 Sabonete em Barra 90 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Désir Parisien 750' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/oui-locao-desir-parisien.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'O.U.i Loção Hidratante Corporal 200 ml';
-- Produto com foto aparece na loja.
update produtos set visivel = true where nome in ('Gloss Labial Deleite Chocolatudo 4 ml', 'Máscara para Cílios e Sobrancelhas Lavanda Toda Colorida 10 g', 'Lapiseira para Sobrancelhas Clarete', 'As Meninas Superpoderosas Hidratante Labial Uma Heroína o Tempo Todo 9 g', 'Harry Potter Paleta Multifuncional Bem-vindo a Hogwarts', 'Batom Cremoso Rosa 250 3,8 g', 'Necessaire Pink Niina Secrets', 'Eudora Glam Amulips Case para Batom Rosa Glamour', 'Siàge Scalp Rebalance Sérum Capilar Multidimensional 48 ml', 'Niina Secrets Gloss Crystal Cream Turmalina 7 ml', 'Necessaire Dourada Transparente Eudora Collection', 'Kit Siàge Pro Cronology Curvas: Shampoo 250 ml + Condicionador 200 ml', 'O.U.i Eau de Parfum 75 ml', 'O.U.i L''Amour-Esse 142 Sabonete em Barra 90 g', 'O.U.i Loção Hidratante Corporal 200 ml');

-- Fotos das opções também nas do produto (igual a 2026-12-10-fotos-nas-do-produto.sql).
update public.produtos p set fotos = coalesce(p.fotos, '{}') || array(
  select distinct f from jsonb_array_elements(p.variacoes) v,
    lateral (select v->>'foto' f union all select jsonb_array_elements_text(coalesce(v->'fotos', '[]'))) x
  where coalesce(f, '') <> '' and not (f = any(coalesce(p.fotos, '{}'))))
where exists (
  select 1 from jsonb_array_elements(p.variacoes) v,
    lateral (select v->>'foto' f union all select jsonb_array_elements_text(coalesce(v->'fotos', '[]'))) x
  where coalesce(f, '') <> '' and not (f = any(coalesce(p.fotos, '{}'))));
commit;
