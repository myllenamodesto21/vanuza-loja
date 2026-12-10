-- Lista 7 (10/12/2026): opções novas e preços em produtos que já existiam.
begin;

-- O.U.i Iconique 001: preço mais alto (pedido da Myllena).
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id'='n2' then jsonb_set(v,'{preco}','344.9') else v end) from jsonb_array_elements(variacoes) v)
where id = '8f97d0f1-5515-4738-b694-495bca25c076';

-- Nativa SPA Body Splash: Jasmim Sambac.
update public.produtos set variacoes = variacoes || '[{"id":"o8","nome":"Jasmim Sambac","preco":null,"foto":null,"esgotado":false}]'::jsonb
where id = 'ae72100e-4f34-4ba7-9a26-7230d7cd2fca' and not variacoes::text ilike '%Jasmim%';

-- Nativa SPA Refil Loção: Orquídea Lumière 350 ml.
update public.produtos set variacoes = variacoes || '[{"id":"o4","nome":"Orquídea Lumière: creme perfumado 350 ml","preco":null,"foto":null,"esgotado":false}]'::jsonb
where id = '2bfaacbd-a092-47bf-8792-456e214a1d8e' and not variacoes::text ilike '%Lumi%';

-- Skin.q Delícia: Cor 01.
update public.produtos set variacoes = variacoes || '[{"id":"o3","nome":"Cor 01","preco":null,"foto":null,"esgotado":false}]'::jsonb
where id = 'cd795a04-3bd3-4f92-9cfb-35f067e29713' and not variacoes::text ilike '%Cor 01%';

-- Gloss dos Sonhos: Rosadex; preço do grupo 50 (diferença de centavos, arredonda para cima).
update public.produtos set preco = 50, variacoes = variacoes || '[{"id":"o4","nome":"Rosadex","preco":null,"foto":null,"esgotado":false}]'::jsonb
where id = '6bc154a0-e776-4f0e-997e-3714c0cc4267' and not variacoes::text ilike '%Rosadex%';

-- O.U.i Creme Riche: Paradis Rouge.
update public.produtos set variacoes = variacoes || '[{"id":"o3","nome":"Paradis Rouge","preco":null,"foto":null,"esgotado":false}]'::jsonb
where id = '785b494a-7f62-444e-965f-7df893326bc9' and not variacoes::text ilike '%Paradis%';

-- Preços novos.
update public.produtos set preco = 89 where id = '0618da62-e48f-4d4f-9a5c-841c87497deb';
update public.produtos set preco = 59.9 where id = '25d2adf2-3e8b-415a-9886-e3694629f4ec';
update public.produtos set variacoes = (select jsonb_agg(case when v->>'id'='o2' then jsonb_set(v,'{preco}','50') else v end) from jsonb_array_elements(variacoes) v)
where id = 'f31eba1f-0f5e-40d3-b7a8-5b994b986fd8';

-- Berêstick Friends: Rachel e Ross no mesmo produto.
update public.produtos set nome = 'Berêstick 3 em 1 Friends 4 g', preco = 70, nome_variacoes = 'Personagem',
  variacoes = jsonb_build_array(
    jsonb_build_object('id','o1','nome','Rachel: I Got Off the Plane','preco',54.9,'foto',fotos[1],'esgotado',false),
    jsonb_build_object('id','o2','nome','Ross: I''m Fine','preco',null,'foto',null,'esgotado',false))
where id = '385b4c07-0088-483a-9ac0-82f2da6df516' and coalesce(jsonb_array_length(variacoes),0) = 0;

-- Cuide-se Bem Manteiga: Deleite e Deleite Caramelizado.
update public.produtos set nome = 'Cuide-se Bem Manteiga Hidratante Corporal 200 g', nome_variacoes = 'Fragrância',
  variacoes = jsonb_build_array(
    jsonb_build_object('id','o1','nome','Deleite','preco',null,'foto',fotos[1],'esgotado',false),
    jsonb_build_object('id','o2','nome','Deleite Caramelizado','preco',58,'foto',null,'esgotado',false))
where id = 'fe2bebe7-4199-4e93-9383-6118a6b2002a' and coalesce(jsonb_array_length(variacoes),0) = 0;

commit;
select count(*) total, sum(greatest(1, jsonb_array_length(variacoes))) itens from public.produtos;
