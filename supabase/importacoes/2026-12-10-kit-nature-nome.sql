-- Kit Naturé: nome mais curto para "Catavento" e "Toin Oin Oin" aparecerem no cartão.
update public.produtos set nome = 'Kit Naturé Shampoo + Condicionador',
  variacoes = (select jsonb_agg(case v->>'id' when 'o1' then jsonb_set(v,'{nome}','"Toin Oin Oin"') when 'o2' then jsonb_set(v,'{nome}','"Catavento"') else v end order by o) from jsonb_array_elements(variacoes) with ordinality e(v,o))
where id = 'dc1f46cd-5464-4808-ab7d-153b1701fdf3';
select descricao from public.produtos where id = 'dc1f46cd-5464-4808-ab7d-153b1701fdf3';
