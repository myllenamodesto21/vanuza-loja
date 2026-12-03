-- Pedidos: cada vez que a cliente toca em "Pedir" ou "Finalizar pedido no WhatsApp", o site guarda
-- o que ela escolheu, com um código curto que vai junto na mensagem (ex.: Pedido #K7Q2).
-- A gestão vê a lista e marca se vendeu ou não; ao marcar vendido, pode dar baixa no estoque.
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

-- Quem grava é só esta função (a cliente não tem login). O preço e o nome vêm do banco, nunca
-- do navegador; produto escondido ou inexistente fica de fora.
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

-- Marca o pedido e, se vendido, dá baixa no estoque dos produtos que contam peças (uma vez só).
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
