-- Nativa SPA Refil: as duas fotos de campanha da Ameixa (a bolsinha rosa) ficam na opção Ameixa,
-- para não aparecerem na Ameixa Negra e na Orquídea Lumière, que ainda não têm foto.
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id' = 'o2'
  then v || jsonb_build_object('fotos', '["2026-12/40558872-c399-4228-8d53-9e1127e59d6f.jpg","2026-12/9ca14a3b-1c1e-439d-8014-45dd174f8d09.jpg"]'::jsonb) else v end order by i)
  from jsonb_array_elements(variacoes) with ordinality t(v, i))
where id = '2bfaacbd-a092-47bf-8792-456e214a1d8e';
