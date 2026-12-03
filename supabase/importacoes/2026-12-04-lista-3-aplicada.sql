begin;

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Egeo Desodorante Colônia 90 ml$t$, $t$Desodorante colônia da linha Egeo, de O Boticário, com fragrâncias divertidas, intensas e cheias de personalidade, para quem gosta de ousar no perfume.

Fragrâncias: Choc High, Dolce Colors, Dolce, Banana, Cogu, Vanilla Obsession, Bomb Black e Piña Blast.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 90 ml.$t$, 165.00, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Choc High", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Dolce Colors", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Dolce", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Banana", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Cogu", "preco": null, "foto": null, "esgotado": false}, {"id": "o6", "nome": "Vanilla Obsession", "preco": null, "foto": null, "esgotado": false}, {"id": "o7", "nome": "Bomb Black", "preco": null, "foto": null, "esgotado": false}, {"id": "o8", "nome": "Piña Blast", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Egeo Desodorante Colônia 90 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Accordes Desodorante Colônia 80 ml$t$, $t$Desodorante colônia feminina da linha Accordes, de O Boticário, com fragrâncias elegantes e envolventes.

Fragrâncias: Accordes e Accordes Harmonia.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 80 ml.$t$, 249.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Accordes", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Harmonia", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Accordes Desodorante Colônia 80 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Linda Desodorante Colônia 100 ml$t$, $t$Desodorante colônia feminina Linda, de O Boticário, com fragrância delicada e marcante para o dia a dia.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 200.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Linda Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$O.U.i Hôtel de Ville 193 Eau de Parfum 30 ml$t$, $t$Eau de parfum Hôtel de Ville 193, da O.U.i, maison de perfumaria inspirada em Paris. Tamanho de 30 ml, ótimo para conhecer a fragrância ou levar na bolsa.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 30 ml.$t$, 159.00, $t$O.U.i Paris$t$, '{}'::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$O.U.i Hôtel de Ville 193 Eau de Parfum 30 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Celebre Sua Força Desodorante Colônia Masculino 100 ml$t$, $t$Desodorante colônia masculina Celebre Sua Força, de O Boticário, com fragrância para o dia a dia.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 119.90, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Celebre Sua Força Desodorante Colônia Masculino 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Uomini Desodorante Colônia 100 ml$t$, $t$Desodorante colônia masculina da linha Uomini, de O Boticário, com fragrâncias sofisticadas e marcantes.

Fragrâncias: Uomini Spirit, Uomini Infinite e Uomini Black.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 200.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Spirit", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Infinite", "preco": 210, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Black", "preco": 209.9, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Uomini Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Quasar Ice Desodorante Colônia 100 ml$t$, $t$Desodorante colônia masculina Quasar Ice, da linha Quasar, de O Boticário, com frescor intenso para o dia a dia.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 189.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Quasar Ice Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Insensatez Desodorante Colônia 100 ml$t$, $t$Desodorante colônia feminina Insensatez, de O Boticário, um clássico da marca, com fragrância envolvente.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 175.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Insensatez Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Eudora H Acqua Desodorante Colônia 100 ml$t$, $t$Desodorante colônia masculina H Acqua, da linha H, da Eudora, com frescor para acompanhar o dia a dia.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 124.90, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora H Acqua Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Zaad Infinity Eau de Parfum 95 ml$t$, $t$Eau de parfum masculino Zaad Infinity, da linha Zaad, de O Boticário, com alta concentração e longa duração para marcar presença.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 95 ml.$t$, 349.90, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Zaad Infinity Eau de Parfum 95 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Botica 214 Eau de Parfum Masculino 90 ml$t$, $t$Eau de parfum masculino da linha Botica 214, de O Boticário, com fragrâncias de alta concentração e longa duração.

Fragrâncias:
• Fiji Paradise: fougère especiado
• African Sunrise: fougère amadeirado

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 90 ml.$t$, 240.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Fiji Paradise", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "African Sunrise", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Botica 214 Eau de Parfum Masculino 90 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Eudora Volpe Triumph Desodorante Colônia 100 ml$t$, $t$Desodorante colônia Volpe Triumph, da Eudora, com fragrância marcante para o dia a dia.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 174.90, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Volpe Triumph Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Arbo Desodorante Colônia 100 ml$t$, $t$Desodorante colônia masculina da linha Arbo, de O Boticário, com fragrâncias amadeiradas inspiradas na natureza.

Fragrâncias: Arbo e Arbo Atlântica.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 185.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Arbo", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Atlântica", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Arbo Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Eudora Royal Desodorante Colônia 100 ml$t$, $t$Desodorante colônia Royal, da Eudora, em versão masculina e feminina, com fragrâncias sofisticadas.

Opções: Royal Masculino e Royal Feminino.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 170.00, $t$Eudora$t$, array['ela', 'ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], $t$Opção$t$, $t$[{"id": "o1", "nome": "Masculino", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Feminino", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Royal Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$The Blend Eau de Parfum 100 ml$t$, $t$Eau de parfum da linha The Blend, de O Boticário, com fragrâncias intensas, de alta concentração e longa duração.

Fragrâncias: The Blend e The Blend Amber Saffron.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 379.90, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "The Blend", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Amber Saffron", "preco": 380, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$The Blend Eau de Parfum 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Coffee Man Seduction Desodorante Colônia 100 ml$t$, $t$Desodorante colônia masculina Coffee Man Seduction, de O Boticário, com o café como assinatura numa fragrância intensa e sedutora.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 230.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Coffee Man Seduction Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Eudora Pulse Desodorante Colônia 100 ml$t$, $t$Desodorante colônia masculina da linha Pulse, da Eudora, com fragrâncias cheias de energia para o dia a dia.

Fragrâncias: Pulse, Pulse Power e Pulse Action.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 100.00, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Pulse", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Power", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Action", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Pulse Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Eudora Club 6 Perfume Masculino 95 ml$t$, $t$Perfumes masculinos da linha Club 6, da Eudora, com fragrâncias amadeiradas para o homem que não abre mão da perfumaria.

Fragrâncias:
• Club 6 Prestige: eau de parfum
• Club 6 Voyage: desodorante colônia
• Club 6 Fever: desodorante colônia

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 95 ml.$t$, 155.00, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Prestige (eau de parfum)", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Voyage", "preco": 157, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Fever", "preco": 157, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Club 6 Perfume Masculino 95 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Desodorante Colônia 100 ml$t$, $t$Desodorante colônia feminina da linha Niina Secrets, da Eudora, com fragrância delicada e feminina.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 180.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Malbec Eau de Parfum 90 ml$t$, $t$Eau de parfum masculino Malbec, de O Boticário, versão de alta concentração do clássico amadeirado da marca, com longa duração.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 90 ml.$t$, 279.90, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Malbec Eau de Parfum 90 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Malbec Black Desodorante Colônia 100 ml$t$, $t$Desodorante colônia masculina Malbec Black, da linha Malbec, de O Boticário, com fragrância intensa e sofisticada.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 260.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Malbec Black Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Mini Kit Presente Cuide-se Bem Nuvem (3 itens)$t$, $t$Mini kit presente da linha Cuide-se Bem Nuvem, de O Boticário, com 3 itens. Um presente carinhoso e fácil de acertar.$t$, 115.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Mini Kit Presente Cuide-se Bem Nuvem (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Masculino Men: Hidrata e Acalma + Celebre Agora$t$, $t$Kit presente masculino de O Boticário com 2 itens: o cuidado Men Hidrata e Acalma e o desodorante colônia Celebre Agora.

O kit tem:
• Men Hidrata e Acalma
• Desodorante colônia Celebre Agora$t$, 125.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Masculino Men: Hidrata e Acalma + Celebre Agora$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Her Code: Hidratante + Body Splash$t$, $t$Kit presente Her Code, de O Boticário, com hidratante e body splash da mesma fragrância, para perfumar e cuidar da pele.

O kit tem:
• Hidratante Her Code
• Body splash Her Code$t$, 164.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Her Code: Hidratante + Body Splash$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Cuide-se Bem Deleite (4 itens)$t$, $t$Kit presente de Natal da linha Cuide-se Bem Deleite, de O Boticário, com 4 itens com a fragrância gostosa da linha. Chega pronto para presentear.$t$, 145.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Cuide-se Bem Deleite (4 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Cuide-se Bem Splashes (3 itens)$t$, $t$Kit presente de Natal com 3 body splashes da linha Cuide-se Bem, de O Boticário.

O kit tem:
• Body splash Pessegura
• Body splash Nuvem
• Body splash Morango e Leite$t$, 127.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Cuide-se Bem Splashes (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Nativa SPA Jasmim Sambac: Hidratante + Body Splash$t$, $t$Kit presente de Natal da linha Nativa SPA Jasmim Sambac, de O Boticário, para hidratar e perfumar a pele.

O kit tem:
• Hidratante 400 ml
• Body splash 200 ml$t$, 154.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Nativa SPA Jasmim Sambac: Hidratante + Body Splash$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Mini Kit Presente Nativa SPA Ameixa: 3 Loções Nutritivas$t$, $t$Mini kit presente da linha Nativa SPA, de O Boticário, com 3 loções nutritivas desodorantes de 75 ml, uma de cada fragrância da família ameixa.

O kit tem:
• Loção Flor de Ameixa 75 ml
• Loção Ameixa 75 ml
• Loção Ameixa Negra 75 ml$t$, 100.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Mini Kit Presente Nativa SPA Ameixa: 3 Loções Nutritivas$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Floratta Rose (3 itens)$t$, $t$Kit presente com 3 itens da linha Floratta Rose, de O Boticário, com a fragrância floral e delicada da linha.$t$, 120.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Floratta Rose (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Dia dos Pais Portinari: Colônia + Body Splash$t$, $t$Kit presente masculino Portinari, de O Boticário, com desodorante colônia e body splash da fragrância.

O kit tem:
• Desodorante colônia Portinari
• Body splash Portinari$t$, 200.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'dia-dos-pais')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Dia dos Pais Portinari: Colônia + Body Splash$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Coffee Woman Seduction: Perfume + Body Splash$t$, $t$Kit presente de Natal Coffee Woman Seduction, de O Boticário, com o perfume e o body splash da fragrância que tem o café como assinatura.

O kit tem:
• Desodorante colônia Coffee Woman Seduction
• Body splash Coffee Woman Seduction$t$, 310.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Coffee Woman Seduction: Perfume + Body Splash$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Arbo: Perfume + Body Splash$t$, $t$Kit presente de Natal Arbo, de O Boticário, com o perfume e o body splash da fragrância amadeirada da linha.

O kit tem:
• Desodorante colônia Arbo
• Body splash Arbo$t$, 195.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Arbo: Perfume + Body Splash$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Egeo Dolce: Hidratante + Perfume$t$, $t$Kit presente de Natal Egeo Dolce, de O Boticário, com hidratante e perfume da fragrância.

O kit tem:
• Hidratante 100 ml
• Desodorante colônia Egeo Dolce$t$, 175.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Egeo Dolce: Hidratante + Perfume$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Dia dos Pais Clash: Perfume + Creme Pré e Pós-Barba$t$, $t$Kit presente masculino Clash, de O Boticário, com perfume e creme para antes e depois de barbear.

O kit tem:
• Desodorante colônia Clash
• Creme pré e pós-barba$t$, 160.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'dia-dos-pais')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Dia dos Pais Clash: Perfume + Creme Pré e Pós-Barba$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Floratta Blue: Colônia + Loção Corporal + Creme para Mãos$t$, $t$Kit presente Floratta Blue, de O Boticário, para perfumar e hidratar a pele com a fragrância floral da linha.

O kit tem:
• Desodorante colônia 75 ml
• Loção corporal 200 ml
• Creme para as mãos$t$, 254.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Floratta Blue: Colônia + Loção Corporal + Creme para Mãos$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Arbo (3 itens)$t$, $t$Kit presente masculino com 3 itens da linha Arbo, de O Boticário, com a fragrância amadeirada da linha.$t$, 120.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Arbo (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Uomini Black: Perfume + Shower Gel 3 em 1 + Lata$t$, $t$Kit presente de Natal Uomini Black, de O Boticário, numa lata para presentear.

O kit tem:
• Desodorante colônia Uomini Black
• Shower gel 3 em 1
• Lata de presente$t$, 310.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Uomini Black: Perfume + Shower Gel 3 em 1 + Lata$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Niina Secrets Make (3 itens)$t$, $t$Kit presente de Natal de maquiagem da linha Niina Secrets, da Eudora, com 3 itens, entre eles pincel e pó.$t$, 144.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), array_remove(array[(select id from public.categorias where slug = 'maquiagem')]::uuid[], null), array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Niina Secrets Make (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Malbec Gold (3 itens)$t$, $t$Kit presente de Natal com 3 itens da linha Malbec Gold, de O Boticário, com a fragrância masculina da linha.$t$, 200.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Malbec Gold (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Egeo Choc (3 itens)$t$, $t$Kit presente de Natal com 3 itens da linha Egeo Choc, de O Boticário, com a fragrância de chocolate da linha.$t$, 195.00, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Egeo Choc (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Siàge Nutri Rosé (3 itens)$t$, $t$Kit presente de Natal com 3 itens da linha Siàge Nutri Rosé, da Eudora, para nutrir os cabelos.$t$, 140.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), array_remove(array[(select id from public.categorias where slug = 'cabelos')]::uuid[], null), array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Siàge Nutri Rosé (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente O.U.i Iconique 001 (3 itens)$t$, $t$Kit presente com 3 itens da fragrância Iconique 001, da O.U.i, maison de perfumaria inspirada em Paris.$t$, 435.00, $t$O.U.i Paris$t$, '{}'::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente O.U.i Iconique 001 (3 itens)$t$));

update public.produtos p set variacoes = p.variacoes || coalesce((
  select jsonb_agg(n) from jsonb_array_elements($t$[{"id": "n1", "nome": "Hôtel de Ville 193", "preco": 389, "foto": null, "esgotado": false}, {"id": "n2", "nome": "Iconique 001", "preco": 334.9, "foto": null, "esgotado": false}, {"id": "n3", "nome": "Iconique 001 Intense", "preco": 344.9, "foto": null, "esgotado": false}, {"id": "n4", "nome": "Désir Parisien 750 Masculino", "preco": 339.9, "foto": null, "esgotado": false}]$t$::jsonb) n
  where not exists (select 1 from jsonb_array_elements(p.variacoes) v where lower(v->>'nome') = lower(n->>'nome'))), '[]'::jsonb)
where p.nome = 'O.U.i Eau de Parfum 75 ml';

update public.produtos set descricao = $t$Eau de parfum da O.U.i, maison de perfumaria inspirada em Paris e na perfumaria francesa, com fragrâncias de alta concentração e longa duração.

Fragrâncias: Désir Parisien 750, Désir Parisien 750 Masculino, L'Or de Méditerranée, Madeleine 862 La Pistacherie, Madeleine 862, L'Amour-Esse 142, Paradis Rouge, Mon Amie, L'Hysope, Hôtel de Ville 193, Iconique 001 e Iconique 001 Intense.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 75 ml.$t$ where nome = 'O.U.i Eau de Parfum 75 ml';

commit;