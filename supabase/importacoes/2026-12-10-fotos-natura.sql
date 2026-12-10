-- Fotos dos produtos Natura (site da Natura), em public/fotos-catalogo.
-- Só preenche onde está vazio e mostra na loja o produto que ficou com foto.
begin;

create temp table f (produto uuid, opcao text, foto text) on commit drop;
insert into f values
 ('4514ecd9-56b3-477a-8e7a-063638d354de', null, '/fotos-catalogo/natura-homem-sagaz.webp'),
 ('36db23ec-711c-459c-a368-f63425790099', null, '/fotos-catalogo/natura-biografia-caminhos.webp'),
 ('191811c2-8704-4c1c-ba35-a87f516d50df', null, '/fotos-catalogo/natura-ekos-oleo-baunilha.webp'),
 ('b70a346a-8fd6-4ce3-9213-862f94b9de58', null, '/fotos-catalogo/natura-lumina-kit-forca.webp'),
 ('61950bc6-aa97-490b-b2fe-0e9190e0f2cb', 'o1', '/fotos-catalogo/natura-luna-fascinante.webp'),
 ('61950bc6-aa97-490b-b2fe-0e9190e0f2cb', 'o2', '/fotos-catalogo/natura-luna-confiante.webp'),
 ('5fb88d4b-2d0c-4c9e-9161-11df9bd8122b', 'o1', '/fotos-catalogo/natura-una-blush.webp'),
 ('5fb88d4b-2d0c-4c9e-9161-11df9bd8122b', 'o2', '/fotos-catalogo/natura-una-nude.webp'),
 ('a18687ca-a1b5-4ef2-8b00-5b21dd95e526', 'o1', '/fotos-catalogo/natura-tododia-manga-rosa.webp'),
 ('a18687ca-a1b5-4ef2-8b00-5b21dd95e526', 'o2', '/fotos-catalogo/natura-tododia-acerola-hibisco.webp'),
 ('a18687ca-a1b5-4ef2-8b00-5b21dd95e526', 'o3', '/fotos-catalogo/natura-tododia-amora-noites-de-verao.webp'),
 ('a18687ca-a1b5-4ef2-8b00-5b21dd95e526', 'o4', '/fotos-catalogo/natura-tododia-amora-noites-de-verao.webp'),
 ('77703ec9-44fd-4274-ab52-878df999e991', 'o1', '/fotos-catalogo/natura-nature-colonia-catavento.webp'),
 ('77703ec9-44fd-4274-ab52-878df999e991', 'o2', '/fotos-catalogo/natura-nature-colonia-pique-pega.webp'),
 ('dc1f46cd-5464-4808-ab7d-153b1701fdf3', 'o1', '/fotos-catalogo/natura-nature-kit-cachos.webp'),
 ('dc1f46cd-5464-4808-ab7d-153b1701fdf3', 'o2', '/fotos-catalogo/natura-nature-kit-lisos.webp');

-- Foto de cada opção (só onde está vazia).
update public.produtos p set variacoes = (
  select jsonb_agg(case when coalesce(v->>'foto','') = '' and f.foto is not null then jsonb_set(v, '{foto}', to_jsonb(f.foto)) else v end order by ord)
  from jsonb_array_elements(p.variacoes) with ordinality as e(v, ord)
  left join f on f.produto = p.id and f.opcao = v->>'id')
where p.id in (select produto from f where opcao is not null);

-- Foto principal: a do produto ou a da primeira opção.
update public.produtos p set fotos = array[(select foto from f where f.produto = p.id order by f.opcao nulls first limit 1)]
where p.id in (select produto from f) and coalesce(array_length(p.fotos, 1), 0) = 0;

update public.produtos set visivel = true where id in (select produto from f) and coalesce(array_length(fotos, 1), 0) > 0;

commit;
