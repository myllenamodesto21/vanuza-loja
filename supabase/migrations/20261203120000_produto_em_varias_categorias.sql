-- Um produto em mais de uma categoria (ex.: um perfume em Perfumaria, Kit presente e Infantil).
-- categoria_id continua sendo a principal; as outras ficam em categorias_extras.
alter table public.produtos
  add column if not exists categorias_extras uuid[] not null default '{}';

alter table public.produtos
  drop constraint if exists ate_quatro_categorias_extras;
alter table public.produtos
  add constraint ate_quatro_categorias_extras check (cardinality(categorias_extras) <= 4);

create index if not exists produtos_categorias_extras on public.produtos using gin (categorias_extras);

-- Categoria apagada sai também das extras dos produtos.
create or replace function public.categorias_tirar_dos_produtos()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  update public.produtos
     set categorias_extras = array_remove(categorias_extras, old.id)
   where old.id = any (categorias_extras);
  return old;
end;
$$;

drop trigger if exists categorias_tirar_dos_produtos on public.categorias;
create trigger categorias_tirar_dos_produtos after delete on public.categorias
  for each row execute function public.categorias_tirar_dos_produtos();
