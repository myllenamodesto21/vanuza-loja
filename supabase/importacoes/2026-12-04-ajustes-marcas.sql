begin;
update public.produtos set marca = 'Eudora' where marca is null and nome ~* '(si[aà]ge|niina secrets)';
update public.produtos set marca = 'O Boticário' where marca is null and nome ~* '(\mmatch\M|dr\.? ?botica)';
update public.produtos set marca = 'Natura' where marca is null and nome ~* '\mekos\M';
update public.produtos set categoria_id = (select id from public.categorias where slug = 'cabelos')
 where nome ilike 'Kit Siàge Men Shampo%' and categoria_id = (select id from public.categorias where slug = 'perfumaria');
commit;
select nome, marca, (select nome from public.categorias c where c.id = p.categoria_id) as cat
from public.produtos p where p.criado_em < now() - interval '1 hour' order by nome;
