-- Parte 13 das fotos do catálogo (últimas encontradas).
-- Fotos dos produtos (prints dos sites das marcas), só onde a foto estava vazia.
begin;
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Lavanda' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/avon-aquavibe-lavanda.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Avon Aquavibe Body Splash 1 Litro';
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Baby Smell' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/avon-aquavibe-baby-smell.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Avon Aquavibe Body Splash 1 Litro';
update produtos set fotos = array['/fotos-catalogo/avon-care-gel-6em1.webp'] where nome = 'Avon Care Face Gel de Limpeza Facial 6 em 1 120 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/boticario-men-balm-pos-barba.webp'] where nome = 'Balm Pós-Barba Men 110 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/boticario-arbo-shower-gel.webp'] where nome = 'Arbo Shower Gel Cabelo e Corpo 200 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/qdb-guarana-sabonete-liquido.webp'] where nome = 'Guaraná Antarctica Sabonete Líquido Corporal 200 ml' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/boticario-match-mascara-escudo-forca.webp'] where nome = 'Match Máscara Capilar Escudo de Força 250 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/boticario-kit-floratta-rose.webp'] where nome = 'Kit Presente Floratta Rose (3 itens)' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/eudora-kit-natal-instance-morango.webp'] where nome = 'Kit Presente Natal Instance Morango Irresistível (2 itens)' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/boticario-kit-natal-pessegura.webp'] where nome = 'Kit Presente Natal Cuide-se Bem Pessegura: Body Splash + Creme para Mãos' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/boticario-kit-natal-pessegura-2.webp'] where nome = 'Kit Presente Natal Cuide-se Bem Pessegura: Body Splash + Creme para Mãos' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/boticario-mini-kit-nuvem.webp'] where nome = 'Mini Kit Presente Cuide-se Bem Nuvem (3 itens)' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/qdb-egeo-lip-cheek-lilac.webp'] where nome = 'Lip & Cheek 3 em 1 Egeo Ube Obsession Lilac Lavanda 2,5 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/eudora-siage-men-cachos-kit.webp'] where nome = 'Kit Siàge Men Cachos e Crespos: Creme, Condicionador e Shampoo' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/eudora-siage-men-cachos-kit-2.webp'] where nome = 'Kit Siàge Men Cachos e Crespos: Creme, Condicionador e Shampoo' and coalesce(cardinality(fotos), 0) = 0;
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Dolce Colors' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/boticario-egeo-dolce-colors.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Egeo Desodorante Colônia 90 ml';
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Quinoa' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/boticario-nspa-glorioso-85-quinoa.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Nativa SPA Óleo Multifuncional Glorioso Corpo e Cabelo 85 ml';
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Cereja e Amêndoas' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/eudora-instance-sabonete-cereja.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Eudora Instance Sabonete Vegetal em Barra 4 x 80 g';
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Instance Karité' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/eudora-aerossol-instance-karite.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Kit 2 Desodorantes Antitranspirantes Aerosol Eudora 150 ml';
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Nativa SPA Ameixa' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/boticario-aerossol-nspa-ameixa.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Kit 2 Desodorantes Antitranspirantes Aerosol O Boticário';
update produtos set fotos = array['/fotos-catalogo/qdb-batom-terracota-to-ousada.webp'] where nome = 'Batom Líquido Terracota Tô Ousando' and coalesce(cardinality(fotos), 0) = 0;
-- Produto com foto aparece na loja.
update produtos set visivel = true where nome in ('Avon Aquavibe Body Splash 1 Litro', 'Avon Care Face Gel de Limpeza Facial 6 em 1 120 g', 'Balm Pós-Barba Men 110 g', 'Arbo Shower Gel Cabelo e Corpo 200 g', 'Guaraná Antarctica Sabonete Líquido Corporal 200 ml', 'Match Máscara Capilar Escudo de Força 250 g', 'Kit Presente Floratta Rose (3 itens)', 'Kit Presente Natal Instance Morango Irresistível (2 itens)', 'Kit Presente Natal Cuide-se Bem Pessegura: Body Splash + Creme para Mãos', 'Mini Kit Presente Cuide-se Bem Nuvem (3 itens)', 'Lip & Cheek 3 em 1 Egeo Ube Obsession Lilac Lavanda 2,5 g', 'Kit Siàge Men Cachos e Crespos: Creme, Condicionador e Shampoo', 'Egeo Desodorante Colônia 90 ml', 'Nativa SPA Óleo Multifuncional Glorioso Corpo e Cabelo 85 ml', 'Eudora Instance Sabonete Vegetal em Barra 4 x 80 g', 'Kit 2 Desodorantes Antitranspirantes Aerosol Eudora 150 ml', 'Kit 2 Desodorantes Antitranspirantes Aerosol O Boticário', 'Batom Líquido Terracota Tô Ousando');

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
