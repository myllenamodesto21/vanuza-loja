-- Loja Vanuza: atualiza o banco (se ainda não foi) e cadastra os 50 itens da lista de 04/12/2026.
-- Pode rodar inteiro no SQL Editor do Supabase; rodar de novo não duplica nada.
-- Os produtos entram ESCONDIDOS (sem foto ainda): ponha as fotos na gestão e mostre na loja.

-- Atualização única do banco da loja: junta todas as migrações depois da primeira.
-- Pode rodar inteira no SQL Editor do Supabase, mais de uma vez, sem erro.

grant usage on schema public to anon, authenticated;

grant select on public.loja, public.categorias, public.produtos to anon, authenticated;
grant insert, update, delete on public.categorias, public.produtos to authenticated;
grant update on public.loja to authenticated;
grant select on public.administradores to authenticated;

alter table public.loja
  alter column endereco set default 'Rua Louro, nº 02, Honório Roldão, Presidente Figueiredo (AM)';

update public.loja
   set endereco = 'Rua Louro, nº 02, Honório Roldão, Presidente Figueiredo (AM)'
 where id = 1 and endereco = 'Rua Louro, nº 02, Honório Roldão, Manaus';

alter table public.produtos
  add column if not exists categorias_extras uuid[] not null default '{}';

alter table public.produtos
  drop constraint if exists ate_quatro_categorias_extras;
alter table public.produtos
  add constraint ate_quatro_categorias_extras check (cardinality(categorias_extras) <= 4);

create index if not exists produtos_categorias_extras on public.produtos using gin (categorias_extras);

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

create table if not exists public.pedidos (
  id uuid primary key default gen_random_uuid(),
  codigo text not null unique check (codigo ~ '^[A-Z0-9]{4,8}$'),
  itens jsonb not null check (jsonb_typeof(itens) = 'array'),
  total numeric(10, 2) not null,
  situacao text not null default 'novo' check (situacao in ('novo', 'vendido', 'nao_fechou')),
  cliente text check (char_length(cliente) <= 80),
  observacao text check (char_length(observacao) <= 500),
  estoque_baixado boolean not null default false,
  criado_em timestamptz not null default now(),
  atualizado_em timestamptz not null default now()
);
alter table public.pedidos enable row level security;
create index if not exists pedidos_criado on public.pedidos (criado_em desc);

drop policy if exists "pedidos: gestão lê" on public.pedidos;
create policy "pedidos: gestão lê" on public.pedidos
  for select to authenticated using (public.eh_admin());
drop policy if exists "pedidos: gestão edita" on public.pedidos;
create policy "pedidos: gestão edita" on public.pedidos
  for update to authenticated using (public.eh_admin()) with check (public.eh_admin());
drop policy if exists "pedidos: gestão apaga" on public.pedidos;
create policy "pedidos: gestão apaga" on public.pedidos
  for delete to authenticated using (public.eh_admin());

grant select, update, delete on public.pedidos to authenticated;

drop trigger if exists pedidos_atualizado on public.pedidos;
create trigger pedidos_atualizado before update on public.pedidos
  for each row execute function public.tocar_atualizado_em();

create or replace function public.registrar_pedido(p_codigo text, p_itens jsonb)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_hoje date := (now() at time zone 'America/Manaus')::date;
  v_itens jsonb := '[]'::jsonb;
  v_total numeric(10, 2) := 0;
  v_item jsonb;
  v_prod public.produtos%rowtype;
  v_qtd int;
  v_preco numeric(10, 2);
begin
  if p_codigo !~ '^[A-Z0-9]{4,8}$' then raise exception 'Código inválido.'; end if;
  if jsonb_typeof(p_itens) <> 'array' or jsonb_array_length(p_itens) = 0 or jsonb_array_length(p_itens) > 30 then
    raise exception 'Itens inválidos.';
  end if;
  if (select count(*) from public.pedidos where criado_em >= v_hoje::timestamp at time zone 'America/Manaus') >= 300 then
    raise exception 'Limite de pedidos do dia.';
  end if;

  for v_item in select * from jsonb_array_elements(p_itens) loop
    select * into v_prod from public.produtos
     where id = (v_item ->> 'produto_id')::uuid and visivel;
    if not found then continue; end if;
    v_qtd := least(greatest(coalesce((v_item ->> 'quantidade')::int, 1), 1), 20);
    v_preco := case
      when v_prod.preco_promocional is not null and v_prod.preco_promocional < v_prod.preco
       and (v_prod.promocao_ate is null or v_prod.promocao_ate >= v_hoje)
      then v_prod.preco_promocional else v_prod.preco end;
    v_itens := v_itens || jsonb_build_object(
      'produto_id', v_prod.id,
      'nome', v_prod.nome,
      'foto', v_prod.fotos[1],
      'tamanho', nullif(left(coalesce(v_item ->> 'tamanho', ''), 20), ''),
      'cor', nullif(left(coalesce(v_item ->> 'cor', ''), 20), ''),
      'quantidade', v_qtd,
      'preco', v_preco
    );
    v_total := v_total + v_preco * v_qtd;
  end loop;

  if jsonb_array_length(v_itens) = 0 then return; end if;
  insert into public.pedidos (codigo, itens, total) values (p_codigo, v_itens, v_total)
  on conflict (codigo) do nothing;
end;
$$;

revoke all on function public.registrar_pedido(text, jsonb) from public;
grant execute on function public.registrar_pedido(text, jsonb) to anon, authenticated;

create or replace function public.marcar_pedido(p_id uuid, p_situacao text, p_baixar_estoque boolean default true)
returns void
language plpgsql
security invoker
set search_path = public
as $$
declare
  v_pedido public.pedidos%rowtype;
  v_item jsonb;
begin
  if not public.eh_admin() then raise exception 'Sem permissão.'; end if;
  if p_situacao not in ('novo', 'vendido', 'nao_fechou') then raise exception 'Situação inválida.'; end if;
  select * into v_pedido from public.pedidos where id = p_id for update;
  if not found then raise exception 'Pedido não encontrado.'; end if;

  if p_situacao = 'vendido' and p_baixar_estoque and not v_pedido.estoque_baixado then
    for v_item in select * from jsonb_array_elements(v_pedido.itens) loop
      update public.produtos
         set quantidade = greatest(quantidade - (v_item ->> 'quantidade')::int, 0)
       where id = (v_item ->> 'produto_id')::uuid and quantidade is not null;
    end loop;
    update public.pedidos set situacao = p_situacao, estoque_baixado = true where id = p_id;
  else
    update public.pedidos set situacao = p_situacao where id = p_id;
  end if;
end;
$$;

revoke all on function public.marcar_pedido(uuid, text, boolean) from public, anon;
grant execute on function public.marcar_pedido(uuid, text, boolean) to authenticated;

alter table public.categorias
  add column if not exists departamento text not null default 'beleza',
  add column if not exists pai_id uuid references public.categorias (id) on delete set null;
alter table public.categorias drop constraint if exists categorias_departamento_valido;
alter table public.categorias add constraint categorias_departamento_valido check (departamento in ('beleza', 'moda'));
alter table public.categorias drop constraint if exists categorias_pai_nao_ela_mesma;
alter table public.categorias add constraint categorias_pai_nao_ela_mesma check (pai_id is null or pai_id <> id);

update public.categorias set departamento = 'moda'
 where departamento = 'beleza'
   and slug ~ '^(feminino|masculino|calcados|bolsas|moda|roupas|acessorios)';

create table if not exists public.temas (
  id uuid primary key default gen_random_uuid(),
  nome text not null check (char_length(trim(nome)) between 1 and 40),
  slug text not null unique check (slug ~ '^[a-z0-9-]+$'),
  icone text not null default 'sparkles',
  ativo boolean not null default true,
  ordem int not null default 0,
  criado_em timestamptz not null default now()
);
alter table public.temas enable row level security;
drop policy if exists "temas: todos leem os ativos" on public.temas;
create policy "temas: todos leem os ativos" on public.temas for select using (ativo or public.eh_admin());
drop policy if exists "temas: gestão cria" on public.temas;
create policy "temas: gestão cria" on public.temas for insert to authenticated with check (public.eh_admin());
drop policy if exists "temas: gestão edita" on public.temas;
create policy "temas: gestão edita" on public.temas for update to authenticated using (public.eh_admin()) with check (public.eh_admin());
drop policy if exists "temas: gestão apaga" on public.temas;
create policy "temas: gestão apaga" on public.temas for delete to authenticated using (public.eh_admin());
grant select on public.temas to anon, authenticated;
grant insert, update, delete on public.temas to authenticated;

insert into public.temas (nome, slug, icone, ativo, ordem) values
  ('Natal', 'natal', 'natal', true, 1),
  ('Dia das Mães', 'dia-das-maes', 'coracao', false, 2),
  ('Dia dos Namorados', 'dia-dos-namorados', 'coracao', false, 3),
  ('Dia dos Pais', 'dia-dos-pais', 'estrela', false, 4),
  ('Verão', 'verao', 'sol', false, 5)
on conflict (slug) do nothing;

alter table public.produtos
  add column if not exists publico text[] not null default '{}',
  add column if not exists marca text,
  add column if not exists temas uuid[] not null default '{}',
  add column if not exists nome_variacoes text,
  add column if not exists variacoes jsonb not null default '[]';
alter table public.produtos drop constraint if exists produtos_publico_valido;
alter table public.produtos add constraint produtos_publico_valido check (publico <@ array['ela', 'ele', 'infantil', 'unissex']);
alter table public.produtos drop constraint if exists produtos_marca_tamanho;
alter table public.produtos add constraint produtos_marca_tamanho check (marca is null or char_length(marca) <= 40);
alter table public.produtos drop constraint if exists produtos_nome_variacoes_tamanho;
alter table public.produtos add constraint produtos_nome_variacoes_tamanho check (nome_variacoes is null or char_length(nome_variacoes) <= 20);
alter table public.produtos drop constraint if exists produtos_variacoes_lista;
alter table public.produtos add constraint produtos_variacoes_lista check (jsonb_typeof(variacoes) = 'array' and jsonb_array_length(variacoes) <= 30);
create index if not exists produtos_temas on public.produtos using gin (temas);

update public.produtos set marca = 'Natura' where marca is null and nome ~* '\mnatura\M';
update public.produtos set marca = 'O Boticário' where marca is null and nome ~* 'botic[aá]rio';
update public.produtos set marca = 'Eudora' where marca is null and nome ~* '\meudora\M';
update public.produtos set publico = array['ele']
 where publico = '{}' and nome ~* '(masculin|\mmen\M|for man|\mhomem)';
update public.produtos set publico = array['ela']
 where publico = '{}' and nome ~* '(feminin|for woman|\mmulher)';
update public.produtos set publico = array['infantil']
 where publico = '{}' and nome ~* '(infantil|\mbaby\M|\mkids\M|crian[cç]a)';

create or replace function public.temas_tirar_dos_produtos()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  update public.produtos set temas = array_remove(temas, old.id) where old.id = any (temas);
  return old;
end;
$$;
drop trigger if exists temas_tirar_dos_produtos on public.temas;
create trigger temas_tirar_dos_produtos after delete on public.temas
  for each row execute function public.temas_tirar_dos_produtos();

create or replace function public.registrar_pedido(p_codigo text, p_itens jsonb)
returns void
language plpgsql
security definer
set search_path = public
as $$
declare
  v_hoje date := (now() at time zone 'America/Manaus')::date;
  v_itens jsonb := '[]'::jsonb;
  v_total numeric(10, 2) := 0;
  v_item jsonb;
  v_prod public.produtos%rowtype;
  v_var jsonb;
  v_qtd int;
  v_base numeric(10, 2);
  v_preco numeric(10, 2);
  v_promo boolean;
begin
  if p_codigo !~ '^[A-Z0-9]{4,8}$' then raise exception 'Código inválido.'; end if;
  if jsonb_typeof(p_itens) <> 'array' or jsonb_array_length(p_itens) = 0 or jsonb_array_length(p_itens) > 30 then
    raise exception 'Itens inválidos.';
  end if;
  if (select count(*) from public.pedidos where criado_em >= v_hoje::timestamp at time zone 'America/Manaus') >= 300 then
    raise exception 'Limite de pedidos do dia.';
  end if;

  for v_item in select * from jsonb_array_elements(p_itens) loop
    select * into v_prod from public.produtos
     where id = (v_item ->> 'produto_id')::uuid and visivel;
    if not found then continue; end if;
    v_var := null;
    if coalesce(v_item ->> 'variacao', '') <> '' then
      select e into v_var from jsonb_array_elements(v_prod.variacoes) e where e ->> 'id' = v_item ->> 'variacao' limit 1;
    end if;
    v_qtd := least(greatest(coalesce((v_item ->> 'quantidade')::int, 1), 1), 20);
    v_promo := v_prod.preco_promocional is not null and v_prod.preco_promocional < v_prod.preco
      and (v_prod.promocao_ate is null or v_prod.promocao_ate >= v_hoje);
    v_base := coalesce(nullif(v_var ->> 'preco', '')::numeric, v_prod.preco);
    v_preco := case when v_promo then round(v_base * v_prod.preco_promocional / v_prod.preco, 2) else v_base end;
    v_itens := v_itens || jsonb_build_object(
      'produto_id', v_prod.id,
      'nome', v_prod.nome,
      'variacao', v_var ->> 'nome',
      'foto', coalesce(nullif(v_var ->> 'foto', ''), v_prod.fotos[1]),
      'tamanho', nullif(left(coalesce(v_item ->> 'tamanho', ''), 20), ''),
      'cor', nullif(left(coalesce(v_item ->> 'cor', ''), 20), ''),
      'quantidade', v_qtd,
      'preco', v_preco
    );
    v_total := v_total + v_preco * v_qtd;
  end loop;

  if jsonb_array_length(v_itens) = 0 then return; end if;
  insert into public.pedidos (codigo, itens, total) values (p_codigo, v_itens, v_total)
  on conflict (codigo) do nothing;
end;
$$;

revoke all on function public.registrar_pedido(text, jsonb) from public;
grant execute on function public.registrar_pedido(text, jsonb) to anon, authenticated;



-- Infantil é perfumaria infantil: fica em Beleza.
update public.categorias set departamento = 'beleza' where slug = 'infantil';

-- Categoria nova para os desodorantes.
insert into public.categorias (nome, slug, icone, ordem, departamento)
values ('Desodorantes', 'desodorantes', 'banho', 20, 'beleza')
on conflict (slug) do nothing;

-- Os produtos (29 cadastros; as linhas com fragrâncias viram opções, que aparecem como cartões próprios).
insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Impression Desodorante Body Spray 100 ml$t$, $t$Desodorante body spray Impression, 100 ml. Perfuma e refresca no dia a dia.$t$, 48.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria' or nome ilike 'perfum%' order by (slug = 'perfumaria') desc limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Impression Desodorante Body Spray 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Bruma Nutri Fresh 110 ml$t$, $t$Bruma Nutri Fresh da linha Niina Secrets, 110 ml.$t$, 75.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug in ('cosmeticos', 'corpo-e-banho') or nome ilike 'cosm%' or nome ilike 'corpo%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Bruma Nutri Fresh 110 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Skin Demaquilante Cleansing Oil 100 ml$t$, $t$Óleo demaquilante (cleansing oil) da linha Niina Secrets Skin, 100 ml.$t$, 64.95, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug in ('cosmeticos', 'corpo-e-banho') or nome ilike 'cosm%' or nome ilike 'corpo%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Skin Demaquilante Cleansing Oil 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Siàge Men Condicionador Hidratação Intensa 200 ml$t$, $t$Condicionador Siàge Men Hidratação Intensa, 200 ml.$t$, 35.00, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug in ('cabelos', 'cabelo') or nome ilike 'cabelo%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Siàge Men Condicionador Hidratação Intensa 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Dream Body Splash Desodorante Colônia 200 ml$t$, $t$Body splash desodorante colônia Dream, 200 ml. Escolha a fragrância.$t$, 119.90, null, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria' or nome ilike 'perfum%' order by (slug = 'perfumaria') desc limit 1), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Céu de Baunilha", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Amor no Ar", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Dream Body Splash Desodorante Colônia 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Siàge Men Gel Capilar Efeito Molhado 150 g$t$, $t$Gel capilar Siàge Men Model com efeito molhado, 150 g.$t$, 45.00, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug in ('cabelos', 'cabelo') or nome ilike 'cabelo%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Siàge Men Gel Capilar Efeito Molhado 150 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Berêstick 3 em 1 Friends Rachel I Got Off the Plane 4 g$t$, $t$Berêstick 3 em 1 da coleção Friends, cor Rachel I Got Off the Plane, 4 g.$t$, 54.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem' or nome ilike 'maquiag%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Berêstick 3 em 1 Friends Rachel I Got Off the Plane 4 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$O.U.i Homme Creme Multifuncional Pós-Barba 6 em 1 50 g$t$, $t$Creme multifuncional pós-barba 6 em 1 da linha O.U.i Homme, 50 g.$t$, 109.00, $t$O.U.i Paris$t$, array['ele']::text[], (select id from public.categorias where slug in ('cosmeticos', 'corpo-e-banho') or nome ilike 'cosm%' or nome ilike 'corpo%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$O.U.i Homme Creme Multifuncional Pós-Barba 6 em 1 50 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Necessaire Infantil Spider-Man e Spider-Gwen$t$, $t$Necessaire infantil do Homem-Aranha e da Spider-Gwen, O Boticário.$t$, 89.90, $t$O Boticário$t$, array['infantil']::text[], (select id from public.categorias where slug like 'kit%' or nome ilike 'kit%' limit 1), array_remove(array[(select id from public.categorias where slug = 'infantil' limit 1)]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Necessaire Infantil Spider-Man e Spider-Gwen$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Skin.q Solução Renovadora Facial Duplo Combate 110 ml$t$, $t$Solução renovadora facial Duplo Combate da linha Skin.q, 110 ml.$t$, 69.90, $t$Quem disse, Berenice?$t$, '{}'::text[], (select id from public.categorias where slug in ('cosmeticos', 'corpo-e-banho') or nome ilike 'cosm%' or nome ilike 'corpo%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Skin.q Solução Renovadora Facial Duplo Combate 110 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$O.U.i Homme Creme de Barbear Crème à Raser 100 g$t$, $t$Creme de barbear (crème à raser) da linha O.U.i Homme, 100 g.$t$, 60.00, $t$O.U.i Paris$t$, array['ele']::text[], (select id from public.categorias where slug in ('cosmeticos', 'corpo-e-banho') or nome ilike 'cosm%' or nome ilike 'corpo%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$O.U.i Homme Creme de Barbear Crème à Raser 100 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Match Máscara Capilar Escudo de Força 250 g$t$, $t$Máscara capilar Match Escudo de Força, 250 g.$t$, 67.90, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug in ('cabelos', 'cabelo') or nome ilike 'cabelo%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Match Máscara Capilar Escudo de Força 250 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Balm Pós-Barba Men 110 g$t$, $t$Balm pós-barba Men, 110 g.$t$, 64.90, null, array['ele']::text[], (select id from public.categorias where slug in ('cosmeticos', 'corpo-e-banho') or nome ilike 'cosm%' or nome ilike 'corpo%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Balm Pós-Barba Men 110 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit Siàge Men Cachos e Crespos: Creme, Condicionador e Shampoo$t$, $t$Kit Siàge Men Cachos e Crespos com creme 450 g, condicionador 200 ml e shampoo 250 ml.$t$, 156.00, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug in ('cabelos', 'cabelo') or nome ilike 'cabelo%' limit 1), array_remove(array[(select id from public.categorias where slug like 'kit%' or nome ilike 'kit%' limit 1)]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Siàge Men Cachos e Crespos: Creme, Condicionador e Shampoo$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit Siàge Pro Cronology Curvas: Shampoo 250 ml + Condicionador 200 ml$t$, $t$Kit Siàge Pro Cronology Curvas com shampoo 250 ml e condicionador 200 ml.$t$, 103.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug in ('cabelos', 'cabelo') or nome ilike 'cabelo%' limit 1), array_remove(array[(select id from public.categorias where slug like 'kit%' or nome ilike 'kit%' limit 1)]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Siàge Pro Cronology Curvas: Shampoo 250 ml + Condicionador 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Luna Deo Parfum 75 ml$t$, $t$Deo parfum feminino Natura Luna, 75 ml. Escolha a fragrância.$t$, 185.00, $t$Natura$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria' or nome ilike 'perfum%' order by (slug = 'perfumaria') desc limit 1), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Fascinante", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Confiante", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Luna Deo Parfum 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Homem Sagaz Deo Parfum 100 ml$t$, $t$Deo parfum masculino Natura Homem Sagaz, 100 ml.$t$, 245.00, $t$Natura$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria' or nome ilike 'perfum%' order by (slug = 'perfumaria') desc limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Homem Sagaz Deo Parfum 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Una Blush Deo Parfum 75 ml$t$, $t$Deo parfum feminino Natura Una Blush, 75 ml.$t$, 345.00, $t$Natura$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria' or nome ilike 'perfum%' order by (slug = 'perfumaria') desc limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Una Blush Deo Parfum 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Ekos Óleo Corporal Baunilha Amazônica 200 ml$t$, $t$Óleo corporal Natura Ekos Baunilha Amazônica, 200 ml.$t$, 120.00, $t$Natura$t$, '{}'::text[], (select id from public.categorias where slug in ('cosmeticos', 'corpo-e-banho') or nome ilike 'cosm%' or nome ilike 'corpo%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Ekos Óleo Corporal Baunilha Amazônica 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Biografia Caminhos Deo Colônia Masculino 100 ml$t$, $t$Deo colônia masculina Natura Biografia Caminhos, 100 ml.$t$, 220.00, $t$Natura$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria' or nome ilike 'perfum%' order by (slug = 'perfumaria') desc limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Biografia Caminhos Deo Colônia Masculino 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit Natura Lumina Força e Reparação Molecular (3 itens)$t$, $t$Kit Natura Lumina Força e Reparação Molecular com shampoo, condicionador e máscara.$t$, 202.00, $t$Natura$t$, '{}'::text[], (select id from public.categorias where slug in ('cabelos', 'cabelo') or nome ilike 'cabelo%' limit 1), array_remove(array[(select id from public.categorias where slug like 'kit%' or nome ilike 'kit%' limit 1)]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Natura Lumina Força e Reparação Molecular (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Naturé Colônia Infantil 100 ml$t$, $t$Colônia infantil Natura Naturé, 100 ml. Escolha a fragrância.$t$, 120.00, $t$Natura$t$, array['infantil']::text[], (select id from public.categorias where slug = 'perfumaria' or nome ilike 'perfum%' order by (slug = 'perfumaria') desc limit 1), array_remove(array[(select id from public.categorias where slug = 'infantil' limit 1)]::uuid[], null), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Catavento", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Pique-Pega", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Naturé Colônia Infantil 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Coffee Seduction (3 itens)$t$, $t$Kit presente Coffee Seduction com 3 itens, O Boticário.$t$, 149.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug like 'kit%' or nome ilike 'kit%' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Coffee Seduction (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Cuide-se Bem Desodorante Antitranspirante Roll-on Protect and Care 55 ml$t$, $t$Desodorante antitranspirante roll-on Cuide-se Bem Protect and Care, 55 ml.$t$, 27.00, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'desodorantes' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Cuide-se Bem Desodorante Antitranspirante Roll-on Protect and Care 55 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Coffee Man Desodorante Antitranspirante Aerosol 125 ml$t$, $t$Desodorante antitranspirante aerosol Coffee Man, 75 g / 125 ml.$t$, 39.90, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'desodorantes' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Coffee Man Desodorante Antitranspirante Aerosol 125 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora H Flow Desodorante Antitranspirante Aerosol$t$, $t$Desodorante antitranspirante aerosol Eudora H Flow.$t$, 35.00, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug = 'desodorantes' limit 1), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora H Flow Desodorante Antitranspirante Aerosol$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit 2 Desodorantes Antitranspirantes Aerosol O Boticário$t$, $t$Kit com 2 desodorantes antitranspirantes aerosol O Boticário. Escolha a fragrância.$t$, 80.00, $t$O Boticário$t$, array['ela', 'ele']::text[], (select id from public.categorias where slug = 'desodorantes' limit 1), array_remove(array[(select id from public.categorias where slug like 'kit%' or nome ilike 'kit%' limit 1)]::uuid[], null), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Nativa SPA Ameixa", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Cuide-se Bem Rosa e Algodão", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Egeo Dolce", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Liz", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Malbec Magnetic", "preco": null, "foto": null, "esgotado": false}, {"id": "o6", "nome": "Egeo Blue", "preco": null, "foto": null, "esgotado": false}, {"id": "o7", "nome": "Cuide-se Bem Zero Alumínio (jato seco)", "preco": null, "foto": null, "esgotado": false}, {"id": "o8", "nome": "Elysée", "preco": null, "foto": null, "esgotado": false}, {"id": "o9", "nome": "Lily", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit 2 Desodorantes Antitranspirantes Aerosol O Boticário$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit 2 Desodorantes Antitranspirantes Aerosol Eudora 150 ml$t$, $t$Kit com 2 desodorantes antitranspirantes aerosol Eudora, 150 ml / 90 g cada. Escolha a fragrância.$t$, 70.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'desodorantes' limit 1), array_remove(array[(select id from public.categorias where slug like 'kit%' or nome ilike 'kit%' limit 1)]::uuid[], null), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Diva", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Instance Algodão e Jasmim", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Instance Karité", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Instance Frutas Vermelhas", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Sem Cheiro", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit 2 Desodorantes Antitranspirantes Aerosol Eudora 150 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Body Splash Desodorante Colônia 200 ml$t$, $t$Body splash desodorante colônia Nativa SPA, 200 ml. Escolha a fragrância.$t$, 109.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria' or nome ilike 'perfum%' order by (slug = 'perfumaria') desc limit 1), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Cereja Rouge", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Orquídea Lumière", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Lilac", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Ameixa Intensa", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Ameixa", "preco": null, "foto": null, "esgotado": false}, {"id": "o6", "nome": "Ameixa Negra", "preco": null, "foto": null, "esgotado": false}, {"id": "o7", "nome": "Morango Ruby", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Body Splash Desodorante Colônia 200 ml$t$));
