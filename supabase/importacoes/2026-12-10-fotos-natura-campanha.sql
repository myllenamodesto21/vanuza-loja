-- Fotos de campanha da Natura (as mais produzidas) e organização das fotos das opções.
begin;

-- 1. Toda foto de opção também fica nas fotos do produto (a gestão só guarda a foto da opção que está lá).
update public.produtos p set fotos = coalesce(p.fotos, '{}') || array(
  select f from (select distinct v->>'foto' f from jsonb_array_elements(p.variacoes) v) x
  where coalesce(f, '') <> '' and not (f = any(coalesce(p.fotos, '{}'))))
where exists (select 1 from jsonb_array_elements(p.variacoes) v where coalesce(v->>'foto','') <> '' and not ((v->>'foto') = any(coalesce(p.fotos, '{}'))));

-- 2. Fotos de campanha: as das opções ficam em variacoes[].fotos.
update public.produtos set fotos = fotos || array(select unnest(array['/fotos-catalogo/natura-homem-sagaz-2.webp']) except select unnest(fotos)) where id = '4514ecd9-56b3-477a-8e7a-063638d354de';
update public.produtos set fotos = fotos || array(select unnest(array['/fotos-catalogo/natura-biografia-caminhos-2.webp','/fotos-catalogo/natura-biografia-caminhos-3.webp']) except select unnest(fotos)) where id = '36db23ec-711c-459c-a368-f63425790099';
update public.produtos set fotos = fotos || array(select unnest(array['/fotos-catalogo/natura-ekos-oleo-baunilha-2.webp','/fotos-catalogo/natura-ekos-oleo-baunilha-3.webp']) except select unnest(fotos)) where id = '191811c2-8704-4c1c-ba35-a87f516d50df';
update public.produtos set fotos = fotos || array(select unnest(array['/fotos-catalogo/natura-lumina-kit-forca-2.webp','/fotos-catalogo/natura-lumina-kit-forca-4.webp']) except select unnest(fotos)) where id = 'b70a346a-8fd6-4ce3-9213-862f94b9de58';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o1' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-luna-fascinante-2.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = '61950bc6-aa97-490b-b2fe-0e9190e0f2cb';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o2' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-luna-confiante-2.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = '61950bc6-aa97-490b-b2fe-0e9190e0f2cb';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o1' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-una-blush-2.webp", "/fotos-catalogo/natura-una-blush-3.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = '5fb88d4b-2d0c-4c9e-9161-11df9bd8122b';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o2' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-una-nude-2.webp", "/fotos-catalogo/natura-una-nude-3.webp", "/fotos-catalogo/natura-una-nude-4.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = '5fb88d4b-2d0c-4c9e-9161-11df9bd8122b';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o1' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-tododia-manga-rosa-2.webp", "/fotos-catalogo/natura-tododia-manga-rosa-3.webp", "/fotos-catalogo/natura-tododia-manga-rosa-4.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = 'a18687ca-a1b5-4ef2-8b00-5b21dd95e526';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o2' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-tododia-acerola-hibisco-2.webp", "/fotos-catalogo/natura-tododia-acerola-hibisco-3.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = 'a18687ca-a1b5-4ef2-8b00-5b21dd95e526';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o3' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-tododia-amora-noites-de-verao-2.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = 'a18687ca-a1b5-4ef2-8b00-5b21dd95e526';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o4' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-tododia-amora-noites-de-verao-2.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = 'a18687ca-a1b5-4ef2-8b00-5b21dd95e526';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o1' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-nature-colonia-catavento-2.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = '77703ec9-44fd-4274-ab52-878df999e991';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o2' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-nature-colonia-pique-pega-2.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = '77703ec9-44fd-4274-ab52-878df999e991';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o1' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-nature-kit-cachos-2.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = 'dc1f46cd-5464-4808-ab7d-153b1701fdf3';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o2' and coalesce(jsonb_array_length(v->'fotos'),0) = 0 then v || jsonb_build_object('fotos', '["/fotos-catalogo/natura-nature-kit-lisos-2.webp", "/fotos-catalogo/natura-nature-kit-lisos-3.webp"]'::jsonb) else v end order by i) from jsonb_array_elements(variacoes) with ordinality t(v, i)) where id = 'dc1f46cd-5464-4808-ab7d-153b1701fdf3';

-- 3. As fotos de campanha das opções também entram nas fotos do produto.
update public.produtos p set fotos = p.fotos || array(
  select distinct f from jsonb_array_elements(p.variacoes) v, jsonb_array_elements_text(coalesce(v->'fotos','[]')) f
  where not (f = any(p.fotos)))
where marca = 'Natura';

commit;
select count(*) from public.produtos p where exists (select 1 from jsonb_array_elements(p.variacoes) v where coalesce(v->>'foto','') <> '' and not ((v->>'foto') = any(p.fotos)));
