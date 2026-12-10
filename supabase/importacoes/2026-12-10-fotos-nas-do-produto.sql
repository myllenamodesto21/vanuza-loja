-- Toda foto de opção (a principal e as extras) também fica nas fotos do produto: a gestão só guarda
-- a foto da opção que está lá. Rodar depois de cada parte de fotos.
update public.produtos p set fotos = coalesce(p.fotos, '{}') || array(
  select distinct f from jsonb_array_elements(p.variacoes) v,
    lateral (select v->>'foto' f union all select jsonb_array_elements_text(coalesce(v->'fotos', '[]'))) x
  where coalesce(f, '') <> '' and not (f = any(coalesce(p.fotos, '{}'))))
where exists (
  select 1 from jsonb_array_elements(p.variacoes) v,
    lateral (select v->>'foto' f union all select jsonb_array_elements_text(coalesce(v->'fotos', '[]'))) x
  where coalesce(f, '') <> '' and not (f = any(coalesce(p.fotos, '{}'))));
