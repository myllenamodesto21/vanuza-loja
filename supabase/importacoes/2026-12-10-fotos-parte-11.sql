-- Parte 11 das fotos: kits O Boticário e Eudora, bolsa.
-- Fotos dos produtos (prints dos sites das marcas), só onde a foto estava vazia.
begin;
update produtos set fotos = array['/fotos-catalogo/kit-arbo-3.webp'] where nome = 'Kit Presente Arbo (3 itens)' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/kit-coffee-seduction-3.webp'] where nome = 'Kit Presente Coffee Seduction (3 itens)' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/kit-nativa-sabonetes-collection.webp'] where nome = 'Kit Nativa SPA Sabonetes em Barra Collection (3 itens)' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/mini-kit-nativa-ameixa.webp'] where nome = 'Mini Kit Presente Nativa SPA Ameixa: 3 Loções Nutritivas' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/kit-pais-portinari.webp'] where nome = 'Kit Presente Dia dos Pais Portinari: Colônia + Body Splash' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/kit-siage-scalp.webp'] where nome = 'Kit Siàge Scalp Rebalance Anticaspa: Shampoo 300 ml + Condicionador 280 ml' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/kit-natal-siage-nutri-rose.webp'] where nome = 'Kit Presente Natal Siàge Nutri Rosé (3 itens)' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/bolsa-marrom-alca.webp'] where nome = 'Bolsa Marrom com Alça O Boticário' and coalesce(cardinality(fotos), 0) = 0;
-- Produto com foto aparece na loja.
update produtos set visivel = true where nome in ('Kit Presente Arbo (3 itens)', 'Kit Presente Coffee Seduction (3 itens)', 'Kit Nativa SPA Sabonetes em Barra Collection (3 itens)', 'Mini Kit Presente Nativa SPA Ameixa: 3 Loções Nutritivas', 'Kit Presente Dia dos Pais Portinari: Colônia + Body Splash', 'Kit Siàge Scalp Rebalance Anticaspa: Shampoo 300 ml + Condicionador 280 ml', 'Kit Presente Natal Siàge Nutri Rosé (3 itens)', 'Bolsa Marrom com Alça O Boticário');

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
