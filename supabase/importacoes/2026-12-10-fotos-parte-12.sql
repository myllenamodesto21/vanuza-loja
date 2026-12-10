-- Parte 12 das fotos: lápis Turbo e sabonetes líquidos Nativa SPA.
-- Fotos dos produtos (prints dos sites das marcas), só onde a foto estava vazia.
begin;
update produtos set fotos = array['/fotos-catalogo/lapis-sobrancelha-turbo-medio.webp'] where nome = 'Eudora Make Lápis para Sobrancelhas Turbo Marrom Médio 1,1 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Quinoa' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/nativa-spa-sab-liquido-quinoa.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Nativa SPA Sabonete Líquido Perfumado 250 ml';
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Orquídea Noire' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/nativa-spa-sab-liquido-orquidea.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Nativa SPA Sabonete Líquido Perfumado 250 ml';
-- Produto com foto aparece na loja.
update produtos set visivel = true where nome in ('Eudora Make Lápis para Sobrancelhas Turbo Marrom Médio 1,1 g', 'Nativa SPA Sabonete Líquido Perfumado 250 ml');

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
