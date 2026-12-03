begin;

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Lily Body Splash Desodorante Colônia 200 ml$t$, $t$Body splash desodorante colônia da linha Lily, de O Boticário, com a assinatura floral e sofisticada da linha numa versão leve, para perfumar o corpo ao longo do dia.

Como usar: borrife no corpo depois do banho ou sempre que quiser renovar o perfume.
Tamanho: 200 ml.$t$, 125.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Lily Body Splash Desodorante Colônia 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Cuide-se Bem Body Splash Desodorante Colônia 200 ml$t$, $t$Body splash desodorante colônia da linha Cuide-se Bem, de O Boticário, com fragrâncias divertidas e afetivas para perfumar o corpo com leveza no dia a dia.

Fragrâncias: Pessegura, Acerola e Vai, Doçura na Pessegura, Nuvem, Amoruda, Rosa e Algodão, Beijinho, Feira Cachos de Uva, Deleite Caramelizado, Lavandinha, Boa Noite, Deleite Chocolatudo, Show de Banho, Deleite e Nuvem de Alegria.

Como usar: borrife no corpo depois do banho ou sempre que quiser se refrescar.
Tamanho: 200 ml.$t$, 95.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Pessegura", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Acerola e Vai", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Doçura na Pessegura", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Nuvem", "preco": 95.0, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Amoruda", "preco": null, "foto": null, "esgotado": false}, {"id": "o6", "nome": "Rosa e Algodão", "preco": null, "foto": null, "esgotado": false}, {"id": "o7", "nome": "Beijinho", "preco": null, "foto": null, "esgotado": false}, {"id": "o8", "nome": "Feira Cachos de Uva", "preco": null, "foto": null, "esgotado": false}, {"id": "o9", "nome": "Deleite Caramelizado", "preco": null, "foto": null, "esgotado": false}, {"id": "o10", "nome": "Lavandinha", "preco": null, "foto": null, "esgotado": false}, {"id": "o11", "nome": "Boa Noite", "preco": null, "foto": null, "esgotado": false}, {"id": "o12", "nome": "Deleite Chocolatudo", "preco": null, "foto": null, "esgotado": false}, {"id": "o13", "nome": "Show de Banho", "preco": null, "foto": null, "esgotado": false}, {"id": "o14", "nome": "Deleite", "preco": null, "foto": null, "esgotado": false}, {"id": "o15", "nome": "Nuvem de Alegria", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Cuide-se Bem Body Splash Desodorante Colônia 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Glamour Fever Desodorante Colônia 75 ml$t$, $t$Desodorante colônia feminina Glamour Fever, da linha Glamour, de O Boticário, para mulheres que gostam de fragrâncias marcantes e cheias de atitude.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$, 199.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Glamour Fever Desodorante Colônia 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Botica 214 Eau de Parfum 75 ml$t$, $t$Eau de parfum da linha Botica 214, de O Boticário, com fragrâncias de alta concentração e longa duração, para quem gosta de perfumes sofisticados.

Fragrâncias: Golden Gardênia e Sevilla Dorada (floral frutal).

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$, 230.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Golden Gardênia", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Sevilla Dorada", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Botica 214 Eau de Parfum 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Her Code Eau de Parfum 50 ml$t$, $t$Eau de parfum feminino da linha Her Code, de O Boticário, com fragrâncias intensas e marcantes, de alta fixação.

Fragrâncias: Her Code e Her Code Climax.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 50 ml.$t$, 260.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Her Code", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Climax", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Her Code Eau de Parfum 50 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Eudora Noir Eau de Parfum 75 ml$t$, $t$Eau de parfum Eudora Noir, com fragrância intensa e de alta concentração, para marcar presença em ocasiões especiais.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$, 240.00, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Noir Eau de Parfum 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$L'Eau de Lily Blanche Desodorante Colônia 75 ml$t$, $t$Desodorante colônia feminina L'Eau de Lily Blanche, da linha Lily, de O Boticário, uma versão mais leve e luminosa da assinatura floral da linha.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$, 220.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$L'Eau de Lily Blanche Desodorante Colônia 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Eudora Rosé Eau de Parfum 75 ml$t$, $t$Eau de parfum feminino Eudora Rosé, delicado e elegante, para quem gosta de fragrâncias femininas com presença.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$, 220.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Rosé Eau de Parfum 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Imensi Alive Desodorante Colônia 100 ml$t$, $t$Desodorante colônia Imensi Alive, da Eudora, com fragrância cheia de energia para o dia a dia.

Como usar: aplique no corpo depois do banho.
Tamanho: 100 ml.$t$, 140.00, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Imensi Alive Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Eudora Diva Mirage Desodorante Colônia 100 ml$t$, $t$Desodorante colônia feminina Diva Mirage, da linha Diva, da Eudora, para mulheres que gostam de fragrâncias envolventes e marcantes.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 155.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Diva Mirage Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Boticollection Acqua Fresca Desodorante Colônia 100 ml$t$, $t$Desodorante colônia Acqua Fresca, da Boticollection, de O Boticário, a coleção que reúne fragrâncias clássicas da marca. Perfume fresco, ideal para o dia a dia.

Como usar: aplique no corpo depois do banho.
Tamanho: 100 ml.$t$, 175.00, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Boticollection Acqua Fresca Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Floratta Desodorante Colônia 75 ml$t$, $t$Desodorante colônia feminina da linha Floratta, de O Boticário, com fragrâncias florais delicadas e femininas.

Fragrâncias: Red Blossom, Rose, Red, Gold e My Blue.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$, 175.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Red Blossom", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Rose", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Red", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Gold", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "My Blue", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Floratta Desodorante Colônia 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Coffee Woman Seduction Desodorante Colônia 100 ml$t$, $t$Desodorante colônia feminina Coffee Woman Seduction, de O Boticário, com o café como assinatura numa fragrância envolvente e sedutora.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 230.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Coffee Woman Seduction Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Elysée Eau de Parfum$t$, $t$Eau de parfum feminino Elysée, de O Boticário, elegante e sofisticado, com alta concentração e longa duração para ocasiões especiais.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.$t$, 319.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Elysée Eau de Parfum$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Eudora Kiss Me Now Desodorante Colônia 50 ml$t$, $t$Desodorante colônia feminina Kiss Me Now, da Eudora, com fragrância jovem e divertida para o dia a dia.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 50 ml.$t$, 109.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Kiss Me Now Desodorante Colônia 50 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Eudora Lyra Desodorante Colônia$t$, $t$Desodorante colônia feminina da linha Lyra, da Eudora, com fragrâncias alegres e luminosas.

Fragrâncias: Lyra Happy (75 ml) e Lyra Joy.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.$t$, 144.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Happy", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Joy", "preco": 179.9, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Lyra Desodorante Colônia$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Eudora Magnific Eau de Parfum 75 ml$t$, $t$Eau de parfum Magnific, da Eudora, com fragrância intensa e de alta concentração para marcar presença.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$, 215.00, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Magnific Eau de Parfum 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Liz Desodorante Colônia 100 ml$t$, $t$Desodorante colônia feminina da linha Liz, de O Boticário, um clássico da marca, com fragrâncias elegantes e femininas.

Fragrâncias: Liz D'Essence, Liz Sublime e Liz Aura.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 174.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "D'Essence", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Sublime", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Aura", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Liz Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$Lily Eau de Parfum 75 ml$t$, $t$Eau de parfum feminino Lily, de O Boticário, a versão mais intensa da assinatura floral sofisticada da linha, com alta concentração e longa duração.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$, 319.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Lily Eau de Parfum 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, nome_variacoes, variacoes, visivel)
select $t$O.U.i Eau de Parfum 75 ml$t$, $t$Eau de parfum da O.U.i, maison de perfumaria inspirada em Paris e na perfumaria francesa, com fragrâncias de alta concentração e longa duração.

Fragrâncias: Désir Parisien 750, L'Or de Méditerranée, Madeleine 862 La Pistacherie, Madeleine 862, L'Amour-Esse 142, Paradis Rouge, Mon Amie e L'Hysope.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$, 330.00, $t$O.U.i Paris$t$, '{}'::text[], (select id from public.categorias where slug = 'perfumaria'), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Désir Parisien 750", "preco": 339.9, "foto": null, "esgotado": false}, {"id": "o2", "nome": "L'Or de Méditerranée", "preco": 330, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Madeleine 862 La Pistacherie", "preco": 360, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Madeleine 862", "preco": 360, "foto": null, "esgotado": false}, {"id": "o5", "nome": "L'Amour-Esse 142", "preco": 389, "foto": null, "esgotado": false}, {"id": "o6", "nome": "Paradis Rouge", "preco": 389, "foto": null, "esgotado": false}, {"id": "o7", "nome": "Mon Amie", "preco": 334, "foto": null, "esgotado": false}, {"id": "o8", "nome": "L'Hysope", "preco": 389, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$O.U.i Eau de Parfum 75 ml$t$));

commit;