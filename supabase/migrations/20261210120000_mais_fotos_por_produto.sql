-- Produto com muitas cores ou fragrâncias guarda a foto (e as fotos de campanha) de cada uma: até 60 fotos.
alter table public.produtos drop constraint if exists ate_dez_fotos;
alter table public.produtos add constraint ate_sessenta_fotos check (cardinality(fotos) <= 60);
