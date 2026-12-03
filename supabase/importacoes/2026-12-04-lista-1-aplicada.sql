-- Lista 1 (04/12/2026), na estrutura de categorias da loja. Produtos entram escondidos (sem foto).
begin;

-- Subcategoria Desodorantes, dentro de Corpo e Banho.
insert into public.categorias (nome, slug, icone, ordem, departamento, pai_id)
select 'Desodorantes', 'desodorantes', 'banho', 30, 'beleza', (select id from public.categorias where slug = 'corpo-e-banho')
on conflict (slug) do nothing;

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Impression Desodorante Body Spray 100 ml$t$, $t$Desodorante body spray Impression, 100 ml. Perfuma e refresca no dia a dia.$t$, 48.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Impression Desodorante Body Spray 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Bruma Nutri Fresh 110 ml$t$, $t$Bruma Nutri Fresh da linha Niina Secrets, 110 ml.$t$, 75.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Bruma Nutri Fresh 110 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Skin Demaquilante Cleansing Oil 100 ml$t$, $t$Óleo demaquilante (cleansing oil) da linha Niina Secrets Skin, 100 ml.$t$, 64.95, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Skin Demaquilante Cleansing Oil 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Siàge Men Condicionador Hidratação Intensa 200 ml$t$, $t$Condicionador Siàge Men Hidratação Intensa, 200 ml.$t$, 35.00, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug = 'cabelos'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Siàge Men Condicionador Hidratação Intensa 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Dream Body Splash Desodorante Colônia 200 ml$t$, $t$Body splash desodorante colônia Dream, 200 ml. Escolha a fragrância.$t$, 119.90, null, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Céu de Baunilha", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Amor no Ar", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Dream Body Splash Desodorante Colônia 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Siàge Men Gel Capilar Efeito Molhado 150 g$t$, $t$Gel capilar Siàge Men Model com efeito molhado, 150 g.$t$, 45.00, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug = 'cabelos'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Siàge Men Gel Capilar Efeito Molhado 150 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Berêstick 3 em 1 Friends Rachel I Got Off the Plane 4 g$t$, $t$Berêstick 3 em 1 da coleção Friends, cor Rachel I Got Off the Plane, 4 g.$t$, 54.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Berêstick 3 em 1 Friends Rachel I Got Off the Plane 4 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$O.U.i Homme Creme Multifuncional Pós-Barba 6 em 1 50 g$t$, $t$Creme multifuncional pós-barba 6 em 1 da linha O.U.i Homme, 50 g.$t$, 109.00, $t$O.U.i Paris$t$, array['ele']::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$O.U.i Homme Creme Multifuncional Pós-Barba 6 em 1 50 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Necessaire Infantil Spider-Man e Spider-Gwen$t$, $t$Necessaire infantil do Homem-Aranha e da Spider-Gwen, O Boticário.$t$, 89.90, $t$O Boticário$t$, array['infantil']::text[], (select id from public.categorias where slug = 'infantil'), array_remove(array[(select id from public.categorias where slug = 'kits-e-presentes')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Necessaire Infantil Spider-Man e Spider-Gwen$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Skin.q Solução Renovadora Facial Duplo Combate 110 ml$t$, $t$Solução renovadora facial Duplo Combate da linha Skin.q, 110 ml.$t$, 69.90, $t$Quem disse, Berenice?$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Skin.q Solução Renovadora Facial Duplo Combate 110 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$O.U.i Homme Creme de Barbear Crème à Raser 100 g$t$, $t$Creme de barbear (crème à raser) da linha O.U.i Homme, 100 g.$t$, 60.00, $t$O.U.i Paris$t$, array['ele']::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$O.U.i Homme Creme de Barbear Crème à Raser 100 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Match Máscara Capilar Escudo de Força 250 g$t$, $t$Máscara capilar Match Escudo de Força, 250 g.$t$, 67.90, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'cabelos'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Match Máscara Capilar Escudo de Força 250 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Balm Pós-Barba Men 110 g$t$, $t$Balm pós-barba Men, 110 g.$t$, 64.90, null, array['ele']::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Balm Pós-Barba Men 110 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit Siàge Men Cachos e Crespos: Creme, Condicionador e Shampoo$t$, $t$Kit Siàge Men Cachos e Crespos com creme 450 g, condicionador 200 ml e shampoo 250 ml.$t$, 156.00, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug = 'cabelos'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Siàge Men Cachos e Crespos: Creme, Condicionador e Shampoo$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit Siàge Pro Cronology Curvas: Shampoo 250 ml + Condicionador 200 ml$t$, $t$Kit Siàge Pro Cronology Curvas com shampoo 250 ml e condicionador 200 ml.$t$, 103.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'cabelos'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Siàge Pro Cronology Curvas: Shampoo 250 ml + Condicionador 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Luna Deo Parfum 75 ml$t$, $t$Deo parfum feminino Natura Luna, 75 ml. Escolha a fragrância.$t$, 185.00, $t$Natura$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Fascinante", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Confiante", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Luna Deo Parfum 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Homem Sagaz Deo Parfum 100 ml$t$, $t$Deo parfum masculino Natura Homem Sagaz, 100 ml.$t$, 245.00, $t$Natura$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Homem Sagaz Deo Parfum 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Una Blush Deo Parfum 75 ml$t$, $t$Deo parfum feminino Natura Una Blush, 75 ml.$t$, 345.00, $t$Natura$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Una Blush Deo Parfum 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Ekos Óleo Corporal Baunilha Amazônica 200 ml$t$, $t$Óleo corporal Natura Ekos Baunilha Amazônica, 200 ml.$t$, 120.00, $t$Natura$t$, '{}'::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Ekos Óleo Corporal Baunilha Amazônica 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Biografia Caminhos Deo Colônia Masculino 100 ml$t$, $t$Deo colônia masculina Natura Biografia Caminhos, 100 ml.$t$, 220.00, $t$Natura$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Biografia Caminhos Deo Colônia Masculino 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit Natura Lumina Força e Reparação Molecular (3 itens)$t$, $t$Kit Natura Lumina Força e Reparação Molecular com shampoo, condicionador e máscara.$t$, 202.00, $t$Natura$t$, '{}'::text[], (select id from public.categorias where slug = 'cabelos'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Natura Lumina Força e Reparação Molecular (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Naturé Colônia Infantil 100 ml$t$, $t$Colônia infantil Natura Naturé, 100 ml. Escolha a fragrância.$t$, 120.00, $t$Natura$t$, array['infantil']::text[], (select id from public.categorias where slug = 'perfumes-e-colonias'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Catavento", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Pique-Pega", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Naturé Colônia Infantil 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Coffee Seduction (3 itens)$t$, $t$Kit presente Coffee Seduction com 3 itens, O Boticário.$t$, 149.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Coffee Seduction (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Cuide-se Bem Desodorante Antitranspirante Roll-on Protect and Care 55 ml$t$, $t$Desodorante antitranspirante roll-on Cuide-se Bem Protect and Care, 55 ml.$t$, 27.00, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'desodorantes'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Cuide-se Bem Desodorante Antitranspirante Roll-on Protect and Care 55 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Coffee Man Desodorante Antitranspirante Aerosol 125 ml$t$, $t$Desodorante antitranspirante aerosol Coffee Man, 75 g / 125 ml.$t$, 39.90, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'desodorantes'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Coffee Man Desodorante Antitranspirante Aerosol 125 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora H Flow Desodorante Antitranspirante Aerosol$t$, $t$Desodorante antitranspirante aerosol Eudora H Flow.$t$, 35.00, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug = 'desodorantes'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora H Flow Desodorante Antitranspirante Aerosol$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit 2 Desodorantes Antitranspirantes Aerosol O Boticário$t$, $t$Kit com 2 desodorantes antitranspirantes aerosol O Boticário. Escolha a fragrância.$t$, 80.00, $t$O Boticário$t$, array['ela', 'ele']::text[], (select id from public.categorias where slug = 'desodorantes'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Nativa SPA Ameixa", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Cuide-se Bem Rosa e Algodão", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Egeo Dolce", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Liz", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Malbec Magnetic", "preco": null, "foto": null, "esgotado": false}, {"id": "o6", "nome": "Egeo Blue", "preco": null, "foto": null, "esgotado": false}, {"id": "o7", "nome": "Cuide-se Bem Zero Alumínio (jato seco)", "preco": null, "foto": null, "esgotado": false}, {"id": "o8", "nome": "Elysée", "preco": null, "foto": null, "esgotado": false}, {"id": "o9", "nome": "Lily", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit 2 Desodorantes Antitranspirantes Aerosol O Boticário$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit 2 Desodorantes Antitranspirantes Aerosol Eudora 150 ml$t$, $t$Kit com 2 desodorantes antitranspirantes aerosol Eudora, 150 ml / 90 g cada. Escolha a fragrância.$t$, 70.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'desodorantes'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Diva", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Instance Algodão e Jasmim", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Instance Karité", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Instance Frutas Vermelhas", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Sem Cheiro", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit 2 Desodorantes Antitranspirantes Aerosol Eudora 150 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Body Splash Desodorante Colônia 200 ml$t$, $t$Body splash desodorante colônia Nativa SPA, 200 ml. Escolha a fragrância.$t$, 109.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Cereja Rouge", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Orquídea Lumière", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Lilac", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Ameixa Intensa", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Ameixa", "preco": null, "foto": null, "esgotado": false}, {"id": "o6", "nome": "Ameixa Negra", "preco": null, "foto": null, "esgotado": false}, {"id": "o7", "nome": "Morango Ruby", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Body Splash Desodorante Colônia 200 ml$t$));

commit;
