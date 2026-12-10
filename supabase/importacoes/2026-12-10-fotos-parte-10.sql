-- Parte 10 das fotos: Cuide-se Bem, Intense, Dr. Botica, Boti Baby, necessaire e kit Nativa SPA.
-- Fotos dos produtos (prints dos sites das marcas), só onde a foto estava vazia.
begin;
update produtos set fotos = array['/fotos-catalogo/intense-instalip-vinho.webp'] where nome = 'Intense Lápis Batom Instalip Mate Vinho Intenso 1,2 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/intense-batom-vermelho-310.webp'] where nome = 'Intense Batom Cremoso Vermelho 310 3,8 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/dr-botica-shampoo-cachos.webp'] where nome = 'Dr. Botica Poção da Espuma Shampoo Infantil Cachos 3ABC 400 ml' and coalesce(cardinality(fotos), 0) = 0;
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Cereja de Fases' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/cuide-se-bem-locao-400-cereja-fases.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Cuide-se Bem Loção Hidratante Corporal 400 ml';
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Deleite' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/cuide-se-bem-manteiga-deleite.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Cuide-se Bem Manteiga Hidratante Corporal 200 g';
update produtos set fotos = array['/fotos-catalogo/cuide-se-bem-antitransp-creme.webp'] where nome = 'Cuide-se Bem Antitranspirante em Creme Sem Perfume 80 g' and coalesce(cardinality(fotos), 0) = 0;
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Deleite' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/cuide-se-bem-sabonete-deleite.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Cuide-se Bem Sabonete em Barra 4 x 80 g';
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Nuvem de Alegria' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/cuide-se-bem-sab-nuvem-alegria.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Cuide-se Bem Kit Sabonetes em Barra Sortidos';
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Mixed' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/cuide-se-bem-sab-mixed.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Cuide-se Bem Kit Sabonetes em Barra Sortidos';
update produtos set fotos = array['/fotos-catalogo/boti-baby-refil-locao.webp'] where nome = 'Boti Baby Refil Loção Hidratante Banho e Pós-Banho 350 ml' and coalesce(cardinality(fotos), 0) = 0;
update produtos set variacoes = (select jsonb_agg(case when v->>'nome' = 'Deleite Caramelizado' and coalesce(v->>'foto','') = '' then jsonb_set(v, '{foto}', to_jsonb('/fotos-catalogo/cuide-se-bem-manteiga-caramelizado.webp'::text)) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where nome = 'Cuide-se Bem Manteiga Hidratante Corporal 200 g';
update produtos set fotos = array['/fotos-catalogo/necessaire-spider.webp'] where nome = 'Necessaire Infantil Spider-Man e Spider-Gwen' and coalesce(cardinality(fotos), 0) = 0;
update produtos set fotos = array['/fotos-catalogo/kit-natal-nativa-uva-merlot.webp'] where nome = 'Kit Presente Natal Nativa SPA Uva Merlot: Loção Nutritiva + Body Splash' and coalesce(cardinality(fotos), 0) = 0;
-- Produto com foto aparece na loja.
update produtos set visivel = true where nome in ('Intense Lápis Batom Instalip Mate Vinho Intenso 1,2 g', 'Intense Batom Cremoso Vermelho 310 3,8 g', 'Dr. Botica Poção da Espuma Shampoo Infantil Cachos 3ABC 400 ml', 'Cuide-se Bem Loção Hidratante Corporal 400 ml', 'Cuide-se Bem Manteiga Hidratante Corporal 200 g', 'Cuide-se Bem Antitranspirante em Creme Sem Perfume 80 g', 'Cuide-se Bem Sabonete em Barra 4 x 80 g', 'Cuide-se Bem Kit Sabonetes em Barra Sortidos', 'Boti Baby Refil Loção Hidratante Banho e Pós-Banho 350 ml', 'Necessaire Infantil Spider-Man e Spider-Gwen', 'Kit Presente Natal Nativa SPA Uva Merlot: Loção Nutritiva + Body Splash');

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
