-- Lista 7 (10/12/2026): produtos novos, escondidos até ter foto.
begin;

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Cuide-se Bem Loção Hidratante Corporal 200 ml$t$, $t$Loção hidratante desodorante corporal da linha Cuide-se Bem, de O Boticário. Textura leve, de rápida absorção, que hidrata e deixa a pele perfumada com as fragrâncias queridinhas da linha.

• Pessegura: frutado de pêssego
• Doçura na Pessegura: pêssego mais docinho
• Boa Noite: suave e relaxante, para antes de dormir
• Deleite Chocolatudo: gourmand de chocolate
• Nuvem: suave e aconchegante

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 200 ml.$t$, 56.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Pessegura", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Doçura na Pessegura", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Boa Noite", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Deleite Chocolatudo", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Nuvem", "preco": 44.9, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Cuide-se Bem Loção Hidratante Corporal 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Cuide-se Bem Loção Hidratante Corporal 400 ml$t$, $t$Loção hidratante desodorante corporal da linha Cuide-se Bem, de O Boticário, em tamanho grande. Hidrata por até 48 horas e deixa a pele macia e perfumada.

• Feira Banana: cheirinho de banana, cremoso e gostoso
• Amoruda: frutado de amora
• Nuvem: suave e aconchegante
• Cereja de Fases: frutado de cereja

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 400 ml.$t$, 95.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Feira Banana", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Amoruda", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Nuvem", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Cereja de Fases", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Cuide-se Bem Loção Hidratante Corporal 400 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Cuide-se Bem Antitranspirante em Creme Sem Perfume 80 g$t$, $t$Antitranspirante em creme sem perfume da linha Cuide-se Bem, de O Boticário. Protege contra o suor e o odor sem interferir no seu perfume, ótimo para peles sensíveis a fragrâncias.

• Sem perfume
• Textura em creme, fácil de aplicar

Como usar: aplique uma pequena quantidade nas axilas limpas e secas.
Tamanho: 80 g.$t$, 24.90, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'desodorantes'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Cuide-se Bem Antitranspirante em Creme Sem Perfume 80 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Loção Corporal 400 ml$t$, $t$Loção desodorante corporal da linha Nativa SPA, de O Boticário. Hidrata, perfuma e deixa a pele macia e com o perfume da linha por muitas horas.

• Ameixa Intensa: creme perfumado, intenso e envolvente
• Orquídea Noire: loção noturna, sofisticada
• Orquídea Lumière: floral luminoso
• Lilac: floral delicado
• Baunilha Exclusive: gourmand de baunilha (380 ml)
• Uva Merlot: loção nutritiva, frutada

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 400 ml (Baunilha Exclusive, 380 ml).$t$, 95.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Ameixa Intensa: creme perfumado", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Orquídea Noire: loção noturna", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Orquídea Lumière", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Lilac", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Baunilha Exclusive (380 ml)", "preco": null, "foto": null, "esgotado": false}, {"id": "o6", "nome": "Uva Merlot: loção nutritiva", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Loção Corporal 400 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$O.U.i Loção Hidratante Corporal 200 ml$t$, $t$Loção hidratante desodorante corporal da O.U.i, maison de perfumaria inspirada em Paris. Hidrata e prolonga o perfume da fragrância na pele.

• Fragrâncias: Désir Parisien 750 e Paradis Rouge
• Use antes do eau de parfum da mesma linha para fixar o perfume

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 200 ml.$t$, 135.00, $t$O.U.i Paris$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Désir Parisien 750", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Paradis Rouge", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$O.U.i Loção Hidratante Corporal 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Eudora Instance Maracujá Spray Perfumado 200 ml$t$, $t$Spray perfumado desodorante colônia Instance Maracujá, da Eudora. Fragrância frutada de maracujá, leve e refrescante, com extrato natural da fruta. Vegano.

Como usar: borrife no corpo após o banho e ao longo do dia.
Tamanho: 200 ml.$t$, 74.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'body-splash'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Instance Maracujá Spray Perfumado 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Eudora La Piel Creme Esfoliante Corporal Algas do Pacífico 200 g$t$, $t$Creme esfoliante corporal Algas do Pacífico, da linha La Piel, da Eudora. Remove as células mortas e deixa a pele lisa, macia e pronta para a hidratação.

Como usar: 1 a 2 vezes por semana, no banho, massageie sobre a pele molhada com movimentos circulares e enxágue.
Tamanho: 200 g.$t$, 47.90, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora La Piel Creme Esfoliante Corporal Algas do Pacífico 200 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Harry Potter Expresso Hogwarts Body Splash 200 ml$t$, $t$Body splash desodorante colônia Expresso Hogwarts, da coleção Harry Potter da Quem disse, Berenice?. Fragrância leve e divertida para quem é fã do mundo bruxo.

• Edição especial Harry Potter
• Ótimo presente para fãs da saga

Como usar: borrife no corpo após o banho e sempre que quiser.
Tamanho: 200 ml.$t$, 69.90, $t$Quem disse, Berenice?$t$, '{}'::text[], (select id from public.categorias where slug = 'body-splash'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Harry Potter Expresso Hogwarts Body Splash 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Arbo Shower Gel Cabelo e Corpo 200 g$t$, $t$Shower gel 2 em 1 da linha Arbo, de O Boticário, para lavar cabelo e corpo com a fragrância amadeirada do Arbo.

• 2 em 1: cabelo e corpo
• Fragrância amadeirada do perfume Arbo

Como usar: aplique no corpo e no cabelo molhados, faça espuma e enxágue.
Tamanho: 200 g.$t$, 52.90, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Arbo Shower Gel Cabelo e Corpo 200 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Malbec Sabonete Líquido Corporal 250 g$t$, $t$Sabonete líquido corporal Malbec, de O Boticário, com a fragrância amadeirada clássica do Malbec. Limpa a pele e deixa o banho com o perfume marcante da linha.

Como usar: aplique no corpo molhado, faça espuma e enxágue.
Tamanho: 250 g.$t$, 63.00, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Malbec Sabonete Líquido Corporal 250 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Boti.Sun Protetor Solar Corporal FPS 70 200 g$t$, $t$Protetor solar corporal Boti.Sun FPS 70, de O Boticário. Alta proteção para o corpo todo, ótimo para praia, piscina e o sol forte do dia a dia.

• FPS 70: alta proteção contra os raios UVA e UVB
• Embalagem grande, para a família

Como usar: aplique generosamente antes da exposição ao sol e reaplique a cada 2 horas e após entrar na água.
Tamanho: 200 g.$t$, 119.90, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Boti.Sun Protetor Solar Corporal FPS 70 200 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Clash Loção Hidratante Corporal 200 ml$t$, $t$Loção hidratante desodorante corporal Clash, de O Boticário, com a fragrância masculina do perfume Clash. Hidrata e prolonga o perfume na pele.

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 200 ml.$t$, 57.90, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Clash Loção Hidratante Corporal 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Bloom Loção Hidratante Corporal 200 ml$t$, $t$Loção hidratante desodorante corporal Niina Secrets Bloom, da Eudora. Hidratação por até 48 horas com a fragrância do desodorante colônia Niina Secrets Bloom.

• Usada antes da colônia, ajuda o perfume a durar mais

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 200 ml.$t$, 55.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Bloom Loção Hidratante Corporal 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Guaraná Antarctica Sabonete Líquido Corporal 200 ml$t$, $t$Sabonete líquido corporal da collab Quem disse, Berenice? com Guaraná Antarctica. Banho divertido e refrescante, com cheirinho de guaraná.

Como usar: aplique no corpo molhado, faça espuma e enxágue.
Tamanho: 200 ml.$t$, 42.90, $t$Quem disse, Berenice?$t$, '{}'::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Guaraná Antarctica Sabonete Líquido Corporal 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Eudora Neo Dermo Purific Collection Gel de Limpeza Facial 150 g$t$, $t$Gel de limpeza facial Purific Collection, da linha Neo Dermo, da Eudora. Limpa profundamente e controla a oleosidade, deixando a pele fresca e sem brilho.

• Antioleosidade
• Ideal para pele mista e oleosa

Como usar: de manhã e à noite, aplique no rosto molhado, massageie e enxágue.
Tamanho: 150 g.$t$, 50.00, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Neo Dermo Purific Collection Gel de Limpeza Facial 150 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Men Creme Pré e Pós-Barba 150 g$t$, $t$Creme pré e pós-barba da linha Men, de O Boticário. Prepara a pele para o barbear e depois acalma e hidrata, evitando irritação.

Como usar: antes de barbear, aplique para amaciar os pelos; depois, aplique uma pequena quantidade na pele para acalmar.
Tamanho: 150 g.$t$, 59.90, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Men Creme Pré e Pós-Barba 150 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Skin.q Gel de Limpeza Facial Combate Oleosidade 150 ml$t$, $t$Gel de limpeza facial Combate Oleosidade, da linha Skin.q, da Quem disse, Berenice?. Limpa a pele, controla o brilho e deixa sensação de frescor.

Como usar: de manhã e à noite, aplique no rosto molhado, massageie e enxágue.
Tamanho: 150 ml.$t$, 57.00, $t$Quem disse, Berenice?$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Skin.q Gel de Limpeza Facial Combate Oleosidade 150 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Botik Gel Concentrado de Limpeza Facial Ácido Glicólico 150 g$t$, $t$Gel concentrado de limpeza facial com ácido glicólico, da linha Botik, de O Boticário. Limpa e renova a pele, ajudando a deixar a textura mais lisa e o viço mais bonito.

Como usar: aplique no rosto molhado, massageie e enxágue. Use protetor solar durante o dia.
Tamanho: 150 g.$t$, 52.90, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Botik Gel Concentrado de Limpeza Facial Ácido Glicólico 150 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Lily Geleia Iluminadora Hidratante Corporal 75 g$t$, $t$Geleia iluminadora desodorante hidratante corporal Lily, de O Boticário. Textura em gel que hidrata e deixa a pele com brilho delicado e o perfume floral do Lily.

• Efeito iluminado na pele

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 75 g.$t$, 69.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Lily Geleia Iluminadora Hidratante Corporal 75 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Eudora Instance Morango Irresistível Body Splash 200 ml$t$, $t$Body splash desodorante colônia Instance Morango Irresistível, da Eudora. Fragrância frutada e doce de morango, leve para usar à vontade.

Como usar: borrife no corpo após o banho e ao longo do dia.
Tamanho: 200 ml.$t$, 45.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'body-splash'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Instance Morango Irresistível Body Splash 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Óleo Multifuncional Glorioso Corpo e Cabelo 85 ml$t$, $t$Óleo multifuncional Glorioso, da linha Nativa SPA, de O Boticário. Um óleo leve para corpo e cabelo: nutre, dá brilho e deixa o perfume da linha.

• Para corpo e cabelo
• Fragrâncias: Quinoa, Ameixa Negra, Ameixa Plum e Rosas Secretas

Como usar: no corpo, aplique após o banho na pele ainda úmida. No cabelo, espalhe algumas gotas nas pontas.
Tamanho: 85 ml.$t$, 144.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), array_remove(array[(select id from public.categorias where slug = 'cabelos')]::uuid[], null), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Quinoa", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Ameixa Negra", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Ameixa Plum", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Rosas Secretas", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Óleo Multifuncional Glorioso Corpo e Cabelo 85 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Óleo Glorioso Hidratante Corporal 200 ml$t$, $t$Óleo glorioso hidratante desodorante corporal da linha Nativa SPA, de O Boticário. Hidrata intensamente, deixa a pele sedosa e perfumada.

• Fragrâncias: Orquídea Noire, Ameixa Negra, Ameixa, Ameixa Intensa e Quinoa e Amêndoas

Como usar: aplique após o banho na pele ainda úmida, massageando até a absorção.
Tamanho: 200 ml.$t$, 99.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Orquídea Noire", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Ameixa Negra", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Ameixa", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Ameixa Intensa", "preco": null, "foto": null, "esgotado": false}, {"id": "o5", "nome": "Quinoa e Amêndoas", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Óleo Glorioso Hidratante Corporal 200 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Refil Óleo Glorioso Quinoa e Amêndoas 150 ml$t$, $t$Refil do óleo glorioso hidratante desodorante corporal Quinoa e Amêndoas, da linha Nativa SPA, de O Boticário. Para repor o seu óleo com menos plástico.

Como usar: coloque no frasco do óleo e aplique após o banho na pele ainda úmida.
Tamanho: 150 ml.$t$, 52.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Refil Óleo Glorioso Quinoa e Amêndoas 150 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Siàge Óleo Capilar 60 ml$t$, $t$Óleo capilar da linha Siàge, da Eudora. Finaliza, protege e dá brilho aos fios, sem pesar.

• Nutri Diamond: óleo nutritivo, brilho intenso
• Reconstrói os Fios: com óleo de argan, ajuda a reconstruir os fios danificados

Como usar: aplique algumas gotas no comprimento e nas pontas, com o cabelo úmido ou seco.
Tamanho: 60 ml.$t$, 98.00, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'cabelos'), '{}'::uuid[], '{}'::uuid[], $t$Opção$t$, $t$[{"id": "o1", "nome": "Nutri Diamond: óleo nutritivo", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Reconstrói os Fios: Argan Oil", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Siàge Óleo Capilar 60 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Skin Gel de Limpeza Facial 300 g$t$, $t$Gel de limpeza facial da Niina Secrets Skin, da Eudora. Limpa a pele com suavidade e deixa sensação de frescor, primeiro passo do skincare.

Como usar: de manhã e à noite, aplique no rosto molhado, massageie e enxágue.
Tamanho: 300 g.$t$, 69.90, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Skin Gel de Limpeza Facial 300 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Sabonete Líquido Perfumado 250 ml$t$, $t$Sabonete líquido perfumado da linha Nativa SPA, de O Boticário. Limpa a pele com espuma cremosa e deixa o banho com o perfume da linha.

Como usar: aplique no corpo molhado, faça espuma e enxágue.
Tamanho: 250 ml.$t$, 60.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Quinoa", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Orquídea Noire", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Sabonete Líquido Perfumado 250 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Cuide-se Bem Suspiros de Amor Sabonetes em Barra 8 x 25 g$t$, $t$Sabonetes em barra Suspiros de Amor, da linha Cuide-se Bem, de O Boticário. Sabonetinhos delicados, ótimos para presentear ou deixar no lavabo.

• 8 sabonetes de 25 g

Como usar: faça espuma com água e aplique no corpo ou nas mãos.$t$, 39.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Cuide-se Bem Suspiros de Amor Sabonetes em Barra 8 x 25 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Nativa SPA Sabonetes em Barra Collection (3 itens)$t$, $t$Kit com 3 sabonetes em barra da coleção Nativa SPA, de O Boticário, com fragrâncias da linha. Ótima opção de presente.

Como usar: faça espuma com água e aplique no corpo durante o banho.$t$, 64.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), array_remove(array[(select id from public.categorias where slug = 'kits-e-presentes')]::uuid[], null), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Nativa SPA Sabonetes em Barra Collection (3 itens)$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Lapiseira para Sobrancelhas Clarete$t$, $t$Lapiseira para sobrancelhas da Quem disse, Berenice?, na cor Clarete. Ponta retrátil, sem precisar apontar, para preencher falhas e desenhar a sobrancelha com efeito natural.

Como usar: com traços leves, preencha as falhas no sentido do crescimento dos fios e penteie.$t$, 42.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Lapiseira para Sobrancelhas Clarete$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Daily Tint Cream Base Líquida 25 ml$t$, $t$Base líquida Daily Tint Cream, da Niina Secrets, da Eudora. Cobertura leve e natural, com cuidado para a pele, para usar todos os dias.

Como usar: espalhe sobre o rosto com os dedos, esponja ou pincel.
Tamanho: 25 ml.$t$, 80.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], '{}'::uuid[], $t$Cor$t$, $t$[{"id": "o1", "nome": "Cor 60", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Daily Tint Cream Base Líquida 25 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Quinoa Creme Antissinais para Mãos FPS 15 75 g$t$, $t$Creme antissinais para as mãos com FPS 15, da linha Nativa SPA Quinoa, de O Boticário. Hidrata, protege do sol e ajuda a reduzir linhas finas e uniformizar o tom da pele das mãos.

Como usar: aplique nas mãos sempre que quiser, principalmente antes de sair ao sol.
Tamanho: 75 g.$t$, 59.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Quinoa Creme Antissinais para Mãos FPS 15 75 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$O.U.i L'Amour-Esse 142 Sabonete em Barra 90 g$t$, $t$Sabonete em barra perfumado L'Amour-Esse 142, da O.U.i. Um toque da perfumaria francesa no banho, ótimo para presentear.

Como usar: faça espuma com água e aplique no corpo durante o banho.
Tamanho: 90 g.$t$, 29.00, $t$O.U.i Paris$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$O.U.i L'Amour-Esse 142 Sabonete em Barra 90 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Lily Veludo Acetinado Hidratante Corporal 250 g$t$, $t$Veludo acetinado desodorante corporal Lily, de O Boticário. Textura aveludada que hidrata intensamente e deixa a pele com toque de seda e o perfume floral do Lily.

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 250 g.$t$, 145.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Lily Veludo Acetinado Hidratante Corporal 250 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Lily L'Or Elixir Creme Acetinado Hidratante Corporal 200 g$t$, $t$Creme acetinado desodorante hidratante corporal Lily L'Or Elixir, de O Boticário. Hidrata, deixa a pele com toque acetinado e a fragrância sofisticada do Lily L'Or.

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 200 g.$t$, 144.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Lily L'Or Elixir Creme Acetinado Hidratante Corporal 200 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Eudora Make O Diabo Veste Prada Paleta de Sombras Runway Magazine 28 g$t$, $t$Paleta de sombras Runway Magazine, da coleção O Diabo Veste Prada, da Eudora Make. Cores para criar dos olhos do dia a dia aos mais fashion.

• Edição especial O Diabo Veste Prada
• Vários tons e acabamentos

Como usar: aplique com pincel ou com os dedos nas pálpebras, esfumando.
Tamanho: 28 g.$t$, 185.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Make O Diabo Veste Prada Paleta de Sombras Runway Magazine 28 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Friends Paleta de Sombras Central Perk 10 g$t$, $t$Paleta de sombras Central Perk, da coleção Friends, da Quem disse, Berenice?. Cores inspiradas no café mais famoso das séries.

• Edição especial Friends

Como usar: aplique com pincel ou com os dedos nas pálpebras, esfumando.
Tamanho: 10 g.$t$, 135.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Friends Paleta de Sombras Central Perk 10 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Harry Potter Paleta Multifuncional Bem-vindo a Hogwarts$t$, $t$Paleta de maquiagem multifuncional Bem-vindo a Hogwarts, da coleção Harry Potter da Quem disse, Berenice?. Sombras e cores para rosto e olhos, inspiradas no mundo bruxo.

• Edição especial Harry Potter
• Multifuncional: olhos e rosto
• Ótimo presente para fãs da saga

Como usar: aplique com pincel ou com os dedos onde quiser cor.$t$, 195.00, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Harry Potter Paleta Multifuncional Bem-vindo a Hogwarts$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Botik Gel Creme Facial Firmador Ácido Hialurônico 40 g$t$, $t$Gel creme facial firmador com ácido hialurônico, da linha Botik, de O Boticário. Hidrata profundamente e ajuda a deixar a pele mais firme e preenchida.

Como usar: aplique no rosto e no pescoço limpos, de manhã e à noite.
Tamanho: 40 g.$t$, 139.90, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Botik Gel Creme Facial Firmador Ácido Hialurônico 40 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Orquídea Noire Sérum Corporal Overnight 30 ml$t$, $t$Sérum corporal overnight Orquídea Noire, da linha Nativa SPA, de O Boticário. Age durante a noite: você acorda com a pele macia, hidratada e perfumada.

Como usar: à noite, aplique nas áreas que quiser tratar, massageando até a absorção.
Tamanho: 30 ml.$t$, 64.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Orquídea Noire Sérum Corporal Overnight 30 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Make B. Retinol H+ Base Líquida FPS 80 26 g$t$, $t$Base líquida Retinol H+ FPS 80, da Make B., de O Boticário. Maquiagem, skincare e proteção solar em um só produto: cobertura média, acabamento com glow e textura aveludada.

• FPS 80
• Com retinol: ajuda na renovação da pele
• Vegana

Como usar: espalhe sobre o rosto com esponja, pincel ou os dedos.
Tamanho: 26 g.$t$, 140.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], '{}'::uuid[], $t$Cor$t$, $t$[{"id": "o1", "nome": "Cor 50", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Make B. Retinol H+ Base Líquida FPS 80 26 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Jasmim Sambac Óleo Precioso Pele e Cabelo 50 ml$t$, $t$Óleo precioso multibenefícios Jasmim Sambac, da linha Nativa SPA, de O Boticário. Nutre a pele e o cabelo, dá brilho e deixa o perfume floral do jasmim.

Como usar: no corpo, aplique após o banho; no cabelo, algumas gotas nas pontas.
Tamanho: 50 ml.$t$, 94.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), array_remove(array[(select id from public.categorias where slug = 'cabelos')]::uuid[], null), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Jasmim Sambac Óleo Precioso Pele e Cabelo 50 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Siàge Scalp Rebalance Sérum Capilar Multidimensional 48 ml$t$, $t$Sérum capilar multidimensional da linha Siàge Dermo Hair Scalp Rebalance, da Eudora. Cuida do couro cabeludo, ajuda a equilibrar a oleosidade e a combater a caspa.

Como usar: aplique direto no couro cabeludo, massageie e não enxágue.
Tamanho: 48 ml.$t$, 69.90, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'cabelos'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Siàge Scalp Rebalance Sérum Capilar Multidimensional 48 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Match Óleo Bifásico Nutrição Regeneradora 90 ml$t$, $t$Óleo bifásico Nutrição Regeneradora, da linha Match, de O Boticário. Nutre, protege e dá brilho aos fios, sem pesar.

Como usar: agite para misturar as fases e aplique no comprimento e nas pontas, com o cabelo úmido ou seco.
Tamanho: 90 ml.$t$, 82.90, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'cabelos'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Match Óleo Bifásico Nutrição Regeneradora 90 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Dr. Botica Colônia Infantil 120 ml$t$, $t$Colônia infantil da linha Dr. Botica, de O Boticário. Fragrâncias divertidas, feitas para a pele das crianças.

• Poção da Força, Poção da Aventura, Poção do Coração e Poção da Criatividade

Como usar: aplique no corpo após o banho, evitando o rosto.
Tamanho: 120 ml.$t$, 99.00, $t$O Boticário$t$, array['infantil']::text[], (select id from public.categorias where slug = 'colonias-infantis'), array_remove(array[(select id from public.categorias where slug = 'infantil')]::uuid[], null), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Poção da Força", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Poção da Aventura", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Poção do Coração", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Poção da Criatividade", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Dr. Botica Colônia Infantil 120 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Boti Baby Refil Loção Hidratante Banho e Pós-Banho 350 ml$t$, $t$Refil da loção hidratante para o banho e o pós-banho do bebê, da linha Boti Baby, de O Boticário. Hidrata com suavidade a pele delicada dos pequenos.

Como usar: aplique no corpo do bebê após o banho, com uma massagem suave.
Tamanho: 350 ml.$t$, 72.90, $t$O Boticário$t$, array['infantil']::text[], (select id from public.categorias where slug = 'corpo-e-banho-2'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Boti Baby Refil Loção Hidratante Banho e Pós-Banho 350 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Ma Chérie Desodorante Colônia 100 ml$t$, $t$Desodorante colônia feminina Ma Chérie, de O Boticário. Fragrância delicada e romântica para o dia a dia.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml.$t$, 107.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'desodorante-colonia'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Ma Chérie Desodorante Colônia 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Sophie Candy Colônia Infantil 100 ml$t$, $t$Colônia infantil Sophie Candy, de O Boticário. Fragrância docinha e divertida, feita para as meninas.

Como usar: aplique no corpo após o banho, evitando o rosto.
Tamanho: 100 ml.$t$, 119.90, $t$O Boticário$t$, array['infantil']::text[], (select id from public.categorias where slug = 'colonias-infantis'), array_remove(array[(select id from public.categorias where slug = 'infantil')]::uuid[], null), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Sophie Candy Colônia Infantil 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Next Colônia Infantil 75 ml$t$, $t$Colônia infantil Next, de O Boticário, para meninos. Fragrância cítrica e fougère, testada por dermatologistas e pediatras, indicada a partir de 7 anos.

Como usar: aplique no corpo após o banho, evitando o rosto.
Tamanho: 75 ml.$t$, 80.90, $t$O Boticário$t$, array['infantil']::text[], (select id from public.categorias where slug = 'colonias-infantis'), array_remove(array[(select id from public.categorias where slug = 'infantil')]::uuid[], null), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Next Colônia Infantil 75 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Sophie Toy Story 5 Shimmer Splash Corpo e Cabelo 110 ml$t$, $t$Shimmer splash para corpo e cabelo da coleção Sophie Toy Story 5, de O Boticário. Perfuma e deixa um brilho divertido na pele e nos fios.

• Brilho Intergaláctico e Amizade Iluminada

Como usar: agite e borrife no corpo e no cabelo.
Tamanho: 110 ml.$t$, 79.90, $t$O Boticário$t$, array['infantil']::text[], (select id from public.categorias where slug = 'body-splash'), array_remove(array[(select id from public.categorias where slug = 'infantil')]::uuid[], null), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Brilho Intergaláctico", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Amizade Iluminada", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Sophie Toy Story 5 Shimmer Splash Corpo e Cabelo 110 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Dr. Botica Poção da Espuma Shampoo Infantil Cachos 3ABC 400 ml$t$, $t$Shampoo infantil Poção da Espuma, da linha Dr. Botica, de O Boticário, para cabelos cacheados (3ABC). Limpa com suavidade e ajuda a definir os cachos das crianças.

Como usar: aplique no cabelo molhado, massageie e enxágue.
Tamanho: 400 ml.$t$, 64.00, $t$O Boticário$t$, array['infantil']::text[], (select id from public.categorias where slug = 'cabelos-2'), '{}'::uuid[], '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Dr. Botica Poção da Espuma Shampoo Infantil Cachos 3ABC 400 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Nativa SPA Uva Merlot: Loção Nutritiva + Body Splash$t$, $t$Kit presente de Natal Nativa SPA Uva Merlot, de O Boticário, com a fragrância frutada da uva merlot.

O kit tem:
• Loção nutritiva desodorante corporal Uva Merlot
• Body splash Uva Merlot$t$, 130.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Nativa SPA Uva Merlot: Loção Nutritiva + Body Splash$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, temas, nome_variacoes, variacoes, visivel)
select $t$Kit Presente Natal Cuide-se Bem Pessegura: Body Splash + Creme para Mãos$t$, $t$Kit presente de Natal Cuide-se Bem Pessegura, de O Boticário, com o cheirinho de pêssego da linha. Ótimo para lembrancinha.

O kit tem:
• Body splash Pessegura 60 ml
• Creme para mãos Pessegura 45 g$t$, 59.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'kits-e-presentes'), '{}'::uuid[], array_remove(array[(select id from public.temas where slug = 'natal')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Presente Natal Cuide-se Bem Pessegura: Body Splash + Creme para Mãos$t$));

commit;
