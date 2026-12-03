-- Perfumaria (03/12/2026): uma categoria só, com subcategorias por tipo.
-- "Perfumes e Colônias" (que ficava em Infantil) vira "Colônias Infantis" dentro de Perfumaria;
-- os produtos dela continuam aparecendo em Infantil pela categoria extra.
begin;

insert into public.categorias (nome, slug, icone, ordem, departamento, pai_id)
select v.nome, v.slug, 'perfume', v.ordem, 'beleza', (select id from public.categorias where slug = 'perfumaria')
from (values ('Eau de Parfum', 'eau-de-parfum', 1), ('Desodorante Colônia', 'desodorante-colonia', 2),
             ('Body Splash e Body Spray', 'body-splash', 3)) v(nome, slug, ordem)
on conflict (slug) do nothing;

update public.categorias set nome = 'Colônias Infantis', slug = 'colonias-infantis', icone = 'perfume', ordem = 4,
  pai_id = (select id from public.categorias where slug = 'perfumaria')
where slug = 'perfumes-e-colonias';

-- Colônia infantil: continua em Infantil como categoria extra.
update public.produtos set categorias_extras = array_append(categorias_extras, (select id from public.categorias where slug = 'infantil'))
where categoria_id = (select id from public.categorias where slug = 'colonias-infantis')
  and not ((select id from public.categorias where slug = 'infantil') = any(categorias_extras));

-- Body splash e body spray.
update public.produtos set categoria_id = (select id from public.categorias where slug = 'body-splash')
where categoria_id = (select id from public.categorias where slug = 'perfumaria')
  and (nome ilike '%body splash%' or nome ilike '%body spray%');

-- Eau de parfum e deo parfum.
update public.produtos set categoria_id = (select id from public.categorias where slug = 'eau-de-parfum')
where categoria_id = (select id from public.categorias where slug = 'perfumaria')
  and (nome ilike '%eau de parfum%' or nome ilike '%deo parfum%');

-- Club 6 tem as duas: colônia (principal) e eau de parfum (extra).
update public.produtos set categoria_id = (select id from public.categorias where slug = 'desodorante-colonia'),
  categorias_extras = array_append(categorias_extras, (select id from public.categorias where slug = 'eau-de-parfum'))
where nome = 'Eudora Club 6 Perfume Masculino 95 ml';

-- O resto da Perfumaria é desodorante colônia (Kaiak incluído).
update public.produtos set categoria_id = (select id from public.categorias where slug = 'desodorante-colonia')
where categoria_id = (select id from public.categorias where slug = 'perfumaria');

commit;

select c.nome categoria, count(*) from public.produtos p join public.categorias c on c.id = p.categoria_id
where c.pai_id = (select id from public.categorias where slug = 'perfumaria') or c.slug = 'perfumaria' group by 1 order by 1;
