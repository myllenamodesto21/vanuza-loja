-- Lista 4 (03/12/2026). Produtos entram escondidos (sem foto).
begin;

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Base Líquida Instamatte 30 ml$t$, $t$Base líquida Instamatte, da Quem disse, Berenice?, com acabamento matte e cobertura que uniformiza a pele sem pesar. Controla o brilho ao longo do dia.

• Acabamento matte, sem aspecto oleoso
• Cobertura que uniformiza o tom da pele
• Cores: 100F, 160Q e 185F (F = subtom frio, Q = subtom quente)

Como usar: espalhe sobre o rosto limpo e hidratado com esponja, pincel ou os dedos, do centro para fora.
Tamanho: 30 ml.$t$, 70.00, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], $t$Cor$t$, $t$[{"id": "o1", "nome": "100F", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "160Q", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "185F", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Base Líquida Instamatte 30 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Make Corretivo Líquido Skin Perfection 4 ml$t$, $t$Corretivo líquido Skin Perfection, da Eudora Make, que disfarça olheiras, manchas e imperfeições com acabamento natural.

• Alta cobertura com textura leve
• Ilumina e uniformiza a região dos olhos
• Cores: 190Q e 225Q (subtom quente)

Como usar: aplique pequenos pontos nas áreas que deseja corrigir e esfume com esponja, pincel ou a ponta dos dedos.
Tamanho: 4 ml.$t$, 60.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], $t$Cor$t$, $t$[{"id": "o1", "nome": "190Q", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "225Q", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Make Corretivo Líquido Skin Perfection 4 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Make Forever Máscara para Sobrancelhas Incolor à Prova d'Água 4 g$t$, $t$Máscara para sobrancelhas incolor da linha Forever, da Eudora Make. Penteia e fixa os fios no lugar o dia todo, com efeito natural.

• Incolor: serve para todos os tons de sobrancelha
• À prova d'água
• Pode ser usada sozinha ou por cima do lápis ou da sombra

Como usar: penteie as sobrancelhas com o aplicador no sentido do crescimento dos fios e, se quiser, para cima, para o efeito "fios penteados".
Tamanho: 4 g.$t$, 62.99, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Make Forever Máscara para Sobrancelhas Incolor à Prova d'Água 4 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Lip Oil Tangerina 3,5 ml$t$, $t$Lip oil da Quem disse, Berenice?, um óleo labial que hidrata e deixa os lábios com brilho e um toque de cor, com aroma de tangerina.

• Hidrata e cuida dos lábios
• Brilho natural, sem pesar
• Pode ser usado sozinho ou por cima do batom

Como usar: aplique sobre os lábios sempre que quiser hidratar e dar brilho.
Tamanho: 3,5 ml.$t$, 54.00, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Lip Oil Tangerina 3,5 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Skin.q Protetor Solar Facial Delícia FPS 70 40 ml$t$, $t$Protetor solar facial Delícia FPS 70, da linha Skin.q, da Quem disse, Berenice?. Alta proteção para usar todos os dias, com textura leve e toque seco, que vai bem antes da maquiagem.

• FPS 70: alta proteção contra os raios UVA e UVB
• Textura leve, de rápida absorção
• Opções: sem cor ou com cor (cor 03), que uniformiza a pele

Como usar: aplique no rosto como último passo do cuidado da manhã e reaplique ao longo do dia, principalmente com exposição ao sol.
Tamanho: 40 ml.$t$, 85.00, $t$Quem disse, Berenice?$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], $t$Opção$t$, $t$[{"id": "o1", "nome": "Sem cor", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Cor 03", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Skin.q Protetor Solar Facial Delícia FPS 70 40 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Pó Facial Solto Translúcido Instamatte 10 g$t$, $t$Pó facial solto translúcido Instamatte, da Quem disse, Berenice?, que sela a maquiagem, controla a oleosidade e deixa a pele aveludada.

• Fixa a base e o corretivo por mais tempo
• Efeito matte, sem pesar nem marcar
• Amarelê: tom amarelado, ilumina e disfarça olheiras arroxeadas
• Roselelê: tom rosado, dá viço à pele

Como usar: com um pincel grande ou esponja, aplique sobre a maquiagem, principalmente na zona T e embaixo dos olhos.
Tamanho: 10 g.$t$, 69.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], $t$Cor$t$, $t$[{"id": "o1", "nome": "Amarelê", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Roselelê", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Pó Facial Solto Translúcido Instamatte 10 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Coffee Woman Addictive Desodorante Colônia 10 ml$t$, $t$Desodorante colônia feminina Coffee Woman Addictive, de O Boticário, em versão de bolso. Fragrância oriental frutal, envolvente e marcante, com o toque do café da linha Coffee.

• Tamanho de bolsa, ótimo para retocar durante o dia ou para presentear
• Família olfativa: oriental frutal

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 10 ml.$t$, 44.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'perfumaria'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Coffee Woman Addictive Desodorante Colônia 10 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Siàge Men Pomada Modeladora Alta Fixação 90 g$t$, $t$Pomada modeladora da linha Siàge Men, da Eudora, para modelar o penteado com alta fixação e manter os fios no lugar o dia inteiro.

• Alta fixação
• Ajuda a dar forma e textura ao cabelo

Como usar: espalhe uma pequena quantidade nas palmas das mãos e aplique nos cabelos secos ou levemente úmidos, modelando como preferir.
Tamanho: 90 g.$t$, 42.90, $t$Eudora$t$, array['ele']::text[], (select id from public.categorias where slug = 'cabelos'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Siàge Men Pomada Modeladora Alta Fixação 90 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Necessaire Pink Niina Secrets$t$, $t$Necessaire rosa da linha Niina Secrets, da Eudora. Prática e charmosa para guardar maquiagem, skincare e itens do dia a dia na bolsa ou em viagens.

• Cor rosa, no estilo Niina Secrets
• Ótima opção de presente$t$, 80.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'bolsas'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Necessaire Pink Niina Secrets$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Bolsa Marrom com Alça O Boticário$t$, $t$Bolsa marrom com alça, de O Boticário. Uma peça prática e elegante, para levar o essencial no dia a dia.

• Cor marrom, combina com tudo
• Com alça para carregar no braço ou no ombro$t$, 60.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'bolsas'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Bolsa Marrom com Alça O Boticário$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Necessaire Dourada Transparente Eudora Collection$t$, $t$Necessaire dourada e transparente da Eudora Collection. Deixa tudo à vista e organizado: ótima para maquiagem, skincare e viagens.

• Material transparente com detalhes dourados
• Fácil de limpar
• Ótima opção de presente$t$, 84.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'bolsas'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Necessaire Dourada Transparente Eudora Collection$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Necessaire Siàge Rosé Eudora$t$, $t$Necessaire rosé da linha Siàge, da Eudora. Para guardar os produtos de cabelo, maquiagem e cuidados, em casa ou em viagens.

• Cor rosé, delicada
• Ótima opção de presente$t$, 70.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'bolsas'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Necessaire Siàge Rosé Eudora$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Cuide-se Bem Deleite Manteiga Hidratante Corporal 200 g$t$, $t$Manteiga hidratante desodorante corporal da linha Cuide-se Bem Deleite, de O Boticário. Textura cremosa e encorpada, com perfume gostoso de chocolate, que hidrata e deixa a pele macia e perfumada.

• Hidratação intensa
• Perfume gourmand de chocolate da linha Deleite

Como usar: aplique no corpo após o banho, massageando até a absorção, com atenção às áreas mais ressecadas.
Tamanho: 200 g.$t$, 72.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Cuide-se Bem Deleite Manteiga Hidratante Corporal 200 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Refil Creme Acetinado Hidratante Corporal 200 g$t$, $t$Refil do creme acetinado hidratante desodorante corporal de O Boticário. Hidrata, deixa a pele com toque acetinado e perfumada com as fragrâncias das linhas de perfumaria.

• Lily: floral, delicado e sofisticado
• Elysée Blanc: floral, elegante e luminoso
• Refil: menos plástico, para repor o pote

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 200 g.$t$, 99.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Lily", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Elysée Blanc", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Refil Creme Acetinado Hidratante Corporal 200 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit Naturé Shampoo + Condicionador Infantil$t$, $t$Kit de shampoo e condicionador infantil da linha Naturé, da Natura, com fórmulas suaves pensadas para o cabelo das crianças.

• Toin Oin Oin: para cabelos cacheados e crespos, ajuda a definir e desembaraçar os cachos
• Catavento: para cabelos soltinhos e brilhantes, deixa os fios leves e fáceis de pentear

Como usar: aplique o shampoo no cabelo molhado, massageie e enxágue. Depois, aplique o condicionador no comprimento, deixe agir por alguns instantes e enxágue.
O kit tem: 1 shampoo e 1 condicionador.$t$, 98.00, $t$Natura$t$, array['infantil']::text[], (select id from public.categorias where slug = 'cabelos-2'), array_remove(array[(select id from public.categorias where slug = 'kits-e-presentes')]::uuid[], null), $t$Opção$t$, $t$[{"id": "o1", "nome": "Toin Oin Oin: cachos e crespos", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Catavento: soltinhos e brilhantes", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Naturé Shampoo + Condicionador Infantil$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Avon Aquavibe Body Splash 1 Litro$t$, $t$Body splash Aquavibe, da Avon, em tamanho família de 1 litro. Fragrância leve e refrescante para usar à vontade depois do banho e ao longo do dia.

• Baby Smell: cheirinho suave de bebê, aconchegante
• Lavanda: clássico, fresco e relaxante
• Embalagem de 1 litro: rende muito

Como usar: borrife no corpo após o banho e sempre que quiser se refrescar.
Tamanho: 1 litro.$t$, 98.00, $t$Avon$t$, '{}'::text[], (select id from public.categorias where slug = 'perfumaria'), array_remove(array[(select id from public.categorias where slug = 'corpo-e-banho')]::uuid[], null), $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Baby Smell", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Lavanda", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Avon Aquavibe Body Splash 1 Litro$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Natura Tododia Creme Hidratante Corporal 400 ml$t$, $t$Creme hidratante corporal da linha Tododia, da Natura. Hidrata a pele por muitas horas e deixa um perfume gostoso no corpo, para usar todos os dias.

• Manga Rosa e Água de Coco: frutado e tropical
• Acerola e Hibisco: frutado e vibrante
• Amora e Flor de Pêssego: frutado e delicado

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 400 ml.$t$, 95.00, $t$Natura$t$, '{}'::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Manga Rosa e Água de Coco", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Acerola e Hibisco", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Amora e Flor de Pêssego", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Natura Tododia Creme Hidratante Corporal 400 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$O.U.i Creme Riche Hidratante Corporal 200 g$t$, $t$Creme Riche, o hidratante desodorante corporal da O.U.i, maison de perfumaria inspirada em Paris. Textura rica e cremosa, que nutre a pele e deixa a fragrância por mais tempo no corpo.

• Hidratação intensa e toque macio
• Perfumado com as fragrâncias da maison
• Fragrâncias: Scapin 245 e Madeleine 862

Como usar: aplique no corpo após o banho, massageando até a absorção. Para fixar o perfume, use antes da fragrância da mesma linha.
Tamanho: 200 g.$t$, 156.00, $t$O.U.i Paris$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Scapin 245", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Madeleine 862", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$O.U.i Creme Riche Hidratante Corporal 200 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$As Meninas Superpoderosas Hidratante Labial Uma Heroína o Tempo Todo 9 g$t$, $t$Hidratante labial rosa da coleção As Meninas Superpoderosas, da Quem disse, Berenice?. Combate o ressecamento, suaviza a textura dos lábios e hidrata por até 24 horas, com um toque de cor rosada.

• Hidratação prolongada
• Toque de cor rosa
• Edição especial As Meninas Superpoderosas

Como usar: aplique nos lábios sempre que quiser hidratar.
Tamanho: 9 g.$t$, 42.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$As Meninas Superpoderosas Hidratante Labial Uma Heroína o Tempo Todo 9 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Make B. Lip Chronology Night Mask Balm Labial Noturno 9 g$t$, $t$Balm labial noturno Lip Chronology Night Mask, da Make B., de O Boticário. Uma máscara para os lábios que age enquanto você dorme: você acorda com a boca macia, hidratada e pronta para a maquiagem.

• Tratamento noturno intensivo
• Recupera os lábios ressecados

Como usar: à noite, antes de dormir, aplique uma camada generosa nos lábios.
Tamanho: 9 g.$t$, 59.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Make B. Lip Chronology Night Mask Balm Labial Noturno 9 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Paleta Multifuncional Luminous Summer 7 g$t$, $t$Paleta multifuncional Luminous Summer, da Niina Secrets, da Eudora (cor 1). Cores pensadas para iluminar e dar cor ao rosto, com efeito de pele de verão.

• Multifuncional: use como blush, iluminador ou sombra
• Prática para levar na bolsa

Como usar: com pincel ou os dedos, aplique nas maçãs do rosto, nos pontos altos para iluminar ou nas pálpebras.
Tamanho: 7 g.$t$, 54.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Paleta Multifuncional Luminous Summer 7 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Supermate Batom Líquido Vermelho Beijo que Fica 4 ml$t$, $t$Batom líquido Supermate, da Quem disse, Berenice?, na cor vermelha Beijo que Fica. Acabamento matte de longa duração, que não sai com facilidade.

• Alta pigmentação
• Longa duração, não transfere com facilidade
• Acabamento matte

Como usar: contorne os lábios com o aplicador e preencha. Espere secar antes de fechar a boca.
Tamanho: 4 ml.$t$, 58.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Supermate Batom Líquido Vermelho Beijo que Fica 4 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Batom Cremoso Rosa 250 3,8 g$t$, $t$Batom cremoso rosa (cor 250), da Quem disse, Berenice?. Textura macia e confortável, com cor e brilho para o dia a dia.

• Acabamento cremoso
• Confortável nos lábios

Como usar: aplique direto nos lábios, do centro para os cantos.
Tamanho: 3,8 g.$t$, 23.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Batom Cremoso Rosa 250 3,8 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Batom Hidratante Rosa Rosax 3,8 g$t$, $t$Batom hidratante rosa Rosax, da Quem disse, Berenice?. Dá cor e cuida dos lábios ao mesmo tempo, com textura macia e confortável.

• Hidrata enquanto colore
• Cor rosa para usar todos os dias

Como usar: aplique direto nos lábios.
Tamanho: 3,8 g.$t$, 53.00, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Batom Hidratante Rosa Rosax 3,8 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Gloss Labial Deleite Chocolatudo 4 ml$t$, $t$Gloss labial marrom Chocolatudo, da Quem disse, Berenice?, inspirado na linha Deleite. Brilho com cor marrom e cheirinho de chocolate.

• Brilho intenso com cor
• Pode ser usado sozinho ou por cima do batom

Como usar: aplique nos lábios com o aplicador.
Tamanho: 4 ml.$t$, 50.00, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Gloss Labial Deleite Chocolatudo 4 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Gloss Labial dos Sonhos 4 ml$t$, $t$Gloss labial da linha dos Sonhos, da Quem disse, Berenice?. Brilho de efeito espelhado com cor, confortável e sem grudar.

• Cerejex: vermelho cereja
• Douradex: dourado iluminado
• Use sozinho ou por cima do batom

Como usar: aplique nos lábios com o aplicador.
Tamanho: 4 ml.$t$, 49.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], $t$Cor$t$, $t$[{"id": "o1", "nome": "Cerejex", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Douradex", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Gloss Labial dos Sonhos 4 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Batom Líquido Cremoso Laranjite dos Sonhos 4 ml$t$, $t$Batom líquido cremoso da linha dos Sonhos, da Quem disse, Berenice?, na cor laranja Laranjite. Cor vibrante e textura confortável.

• Acabamento cremoso
• Cor laranja vibrante

Como usar: contorne os lábios com o aplicador e preencha.
Tamanho: 4 ml.$t$, 52.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Batom Líquido Cremoso Laranjite dos Sonhos 4 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Instamatte Batom Líquido Roxo Uvali 4 ml$t$, $t$Batom líquido Instamatte, da Quem disse, Berenice?, na cor roxa Uvali. Acabamento supermatte, alta pigmentação e textura fininha e confortável.

• Até 6 horas de duração
• Alta pigmentação
• Vegano

Como usar: contorne os lábios com o aplicador e preencha. Espere secar.
Tamanho: 4 ml.$t$, 49.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Instamatte Batom Líquido Roxo Uvali 4 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Super Tint Rosadotint$t$, $t$Super Tint Rosadotint, da Quem disse, Berenice?, na cor rosa. Tint de longa duração que dá um efeito natural de lábios coradinhos.

• Efeito natural e duradouro
• Cor rosa

Como usar: aplique nos lábios e espalhe com o dedo para um efeito mais leve, ou em camadas para mais cor.$t$, 76.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Super Tint Rosadotint$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Máscara para Cílios e Sobrancelhas Lavanda Toda Colorida 10 g$t$, $t$Máscara colorida da linha Toda Colorida, da Quem disse, Berenice?, na cor lavanda. Para cílios e sobrancelhas, para uma maquiagem com mais expressão e cor.

• Cor lavanda
• Pode ser usada nos cílios e nas sobrancelhas

Como usar: aplique dos fios da raiz para as pontas, em zigue-zague.
Tamanho: 10 g.$t$, 59.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Máscara para Cílios e Sobrancelhas Lavanda Toda Colorida 10 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Make Gloss Labial Micro Injection Fúcsia 5,2 ml$t$, $t$Gloss labial Micro Injection, da Eudora Make, na cor fúcsia. Brilho intenso com efeito de lábios mais volumosos.

• Efeito volume
• Brilho intenso com cor

Como usar: aplique nos lábios com o aplicador, sozinho ou por cima do batom.
Tamanho: 5,2 ml.$t$, 69.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Make Gloss Labial Micro Injection Fúcsia 5,2 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Matte Supreme Batom Líquido 4 ml$t$, $t$Batom líquido Matte Supreme, da Eudora. Acabamento matte de alta pigmentação e longa duração, com conforto nos lábios.

• Fúcsia Valioso: rosa intenso e vibrante
• Rosa Nude Delicado: nude rosado para o dia a dia

Como usar: contorne os lábios com o aplicador e preencha. Espere secar.
Tamanho: 4 ml.$t$, 59.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], $t$Cor$t$, $t$[{"id": "o1", "nome": "Fúcsia Valioso", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Rosa Nude Delicado", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Matte Supreme Batom Líquido 4 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Glam Blush em Pó Peach Bellini 5 g$t$, $t$Blush em pó Eudora Glam, na cor pêssego Peach Bellini. Cor saudável e iluminada para as maçãs do rosto.

• Cor pêssego, que valoriza todos os tons de pele
• Textura fina, fácil de esfumar

Como usar: com um pincel, aplique nas maçãs do rosto e esfume em direção às têmporas.
Tamanho: 5 g.$t$, 74.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Glam Blush em Pó Peach Bellini 5 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Glam Amulips Case para Batom Rosa Glamour$t$, $t$Case customizável Rosa Glamour, da linha Eudora Glam Amulips. Uma capinha para personalizar e proteger o seu batom Amulips: rosa com detalhes dourados, inspirada no clássico animal print.

• Exclusiva para o refil do batom Amulips
• Combina com as outras cases da linha
• Ótima opção de presente

Como usar: encaixe a base do refil na base da case, tire a tampa transparente do refil e coloque a case.$t$, 68.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Glam Amulips Case para Batom Rosa Glamour$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Gloss Crystal Cream Turmalina 7 ml$t$, $t$Gloss Crystal Cream, da Niina Secrets, da Eudora, na cor Turmalina. Brilho cremoso com cor, confortável nos lábios.

• Textura cremosa, sem grudar
• Brilho com cor

Como usar: aplique nos lábios com o aplicador.
Tamanho: 7 ml.$t$, 59.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Gloss Crystal Cream Turmalina 7 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Make O Diabo Veste Prada Batom Líquido Cremoso Fashion Icon Caramel 4 ml$t$, $t$Batom líquido cremoso da coleção O Diabo Veste Prada, da Eudora Make, na cor Fashion Icon Caramel. Um nude caramelo elegante, com textura confortável.

• Edição especial O Diabo Veste Prada
• Acabamento cremoso

Como usar: contorne os lábios com o aplicador e preencha.
Tamanho: 4 ml.$t$, 47.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Make O Diabo Veste Prada Batom Líquido Cremoso Fashion Icon Caramel 4 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Duo Clinical Batom Líquido Micropigmentação Magenta Enigmático 3,5 g$t$, $t$Batom líquido Duo Clinical Micropigmentação, da Eudora, na cor Magenta Enigmático. Efeito de lábios pigmentados de longa duração, com cuidado para a boca.

• Alta pigmentação e longa duração
• Cor magenta intensa

Como usar: contorne os lábios com o aplicador e preencha.
Tamanho: 3,5 g.$t$, 65.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Duo Clinical Batom Líquido Micropigmentação Magenta Enigmático 3,5 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Avon Care Face Gel de Limpeza Facial 6 em 1 120 g$t$, $t$Gel de limpeza facial 6 em 1, da linha Avon Care Face, com vitamina E. Remove impurezas e oleosidade e deixa a pele limpa e fresquinha, para todos os tipos de pele.

• Com vitamina E
• Para todos os tipos de pele

Como usar: de manhã e à noite, aplique no rosto molhado, massageie e enxágue.
Tamanho: 120 g.$t$, 33.00, $t$Avon$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Avon Care Face Gel de Limpeza Facial 6 em 1 120 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Nativa SPA Refil Loção Corporal$t$, $t$Refil da loção desodorante corporal Nativa SPA, de O Boticário. Hidrata, perfuma e deixa a pele macia, com menos plástico que a embalagem comum.

• Cereja Rouge: loção aveludada com óleo de quinoa e extrato de cereja, fragrância oriental frutal (350 ml)
• Ameixa: loção nutritiva, um clássico da linha (400 ml)

Como usar: coloque no frasco da loção ou use direto, aplicando no corpo após o banho.$t$, 95.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Cereja Rouge: loção aveludada 350 ml", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Ameixa: loção nutritiva 400 ml", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Nativa SPA Refil Loção Corporal$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Neo Dermo Purific Collection Esfoliante Facial 75 g$t$, $t$Esfoliante facial Purific Collection, da linha Neo Dermo, da Eudora. Com micropartículas de coco, remove as células mortas e deixa a pele mais lisa, limpa e uniforme.

• Esfoliação com partículas de coco
• Com vitamina B5 (pantenol), que hidrata

Como usar: 2 a 3 vezes por semana, aplique no rosto molhado com movimentos circulares, evitando a área dos olhos, e enxágue.
Tamanho: 75 g.$t$, 49.90, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Neo Dermo Purific Collection Esfoliante Facial 75 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Boti.Sun Acqua Fluido Protetor Solar Facial Antioleosidade FPS 30 40 ml$t$, $t$Protetor solar facial Boti.Sun Acqua Fluido FPS 30, de O Boticário, para pele mista e oleosa. Textura ultraleve e toque seco, reduz a oleosidade sem obstruir os poros.

• Resistente à água e ao suor
• Toque seco, ótimo antes da maquiagem

Como usar: aplique no rosto todas as manhãs e reaplique ao longo do dia.
Tamanho: 40 ml.$t$, 76.90, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Boti.Sun Acqua Fluido Protetor Solar Facial Antioleosidade FPS 30 40 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Primer Hidra Glow 16 ml$t$, $t$Primer Hidra Glow, da Niina Secrets, da Eudora. Prepara a pele para a maquiagem, hidrata e dá um efeito iluminado natural, sem aspecto oleoso.

• Com óleo de rosa negra, ácido hialurônico e vitaminas
• Suaviza linhas finas e uniformiza a textura da pele
• Para todos os tipos e tons de pele

Como usar: aplique no rosto antes da base ou sozinho, para um efeito glow.
Tamanho: 16 ml.$t$, 82.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Primer Hidra Glow 16 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Make B. Batom Rosa Ai Que Loucura by Narcisa 3,6 g$t$, $t$Batom rosa Ai Que Loucura, da coleção Make B. by Narcisa, de O Boticário. Uma cor rosa alegre, cheia de personalidade.

• Edição especial by Narcisa
• Alta pigmentação

Como usar: aplique direto nos lábios.
Tamanho: 3,6 g.$t$, 59.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Make B. Batom Rosa Ai Que Loucura by Narcisa 3,6 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Make Lápis para Sobrancelhas Turbo Marrom Médio 1,1 g$t$, $t$Lápis para sobrancelhas Turbo, da Eudora Make, na cor marrom médio. Preenche falhas e define o desenho da sobrancelha com efeito natural.

• Cor marrom médio
• Efeito natural de fios

Como usar: com traços leves, preencha as falhas no sentido do crescimento dos fios.
Tamanho: 1,1 g.$t$, 39.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Make Lápis para Sobrancelhas Turbo Marrom Médio 1,1 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Cuide-se Bem Deleite Sabonete em Barra 4 x 80 g$t$, $t$Sabonete em barra da linha Cuide-se Bem Deleite, de O Boticário, com perfume gostoso de chocolate. Limpa a pele com suavidade e deixa o banho mais cheiroso.

• Perfume gourmand de chocolate
• Caixa com 4 sabonetes

Como usar: faça espuma com água e aplique no corpo durante o banho.
O kit tem: 4 sabonetes de 80 g.$t$, 38.90, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Cuide-se Bem Deleite Sabonete em Barra 4 x 80 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Neo Dermo Creme Hidratante Facial 50 g$t$, $t$Creme hidratante facial da linha Neo Dermo, da Eudora, com tecnologia dermatológica para o cuidado diário da pele.

• Multi Effect 5 em 1: creme noturno para todos os tipos de pele, ajuda a reduzir rugas e linhas de expressão e estimula a renovação celular
• Hidra Mineral Fortalecedor: fortalece, equilibra e hidrata a pele

Como usar: aplique uma pequena quantidade no rosto e no pescoço limpos, massageando até a absorção.
Tamanho: 50 g.$t$, 60.00, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], $t$Opção$t$, $t$[{"id": "o1", "nome": "Multi Effect 5 em 1", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Hidra Mineral Fortalecedor", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Neo Dermo Creme Hidratante Facial 50 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Instance Cereja e Amêndoas Sabonete Vegetal 4 x 80 g$t$, $t$Sabonete vegetal em barra Instance Cereja e Amêndoas, da Eudora. Fórmula vegana com perfume floral oriental adocicado, que une a suculência da cereja com a cremosidade das amêndoas.

• Fórmula vegetal e vegana
• Caixa com 4 sabonetes

Como usar: faça espuma com água e aplique no corpo durante o banho.
O kit tem: 4 sabonetes de 80 g.$t$, 40.00, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Instance Cereja e Amêndoas Sabonete Vegetal 4 x 80 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Friends Gel Hidratante Facial Better Mood 80 g$t$, $t$Gel hidratante facial "This Really Does Put Me in a Better Mood", da coleção Friends, da Quem disse, Berenice?. Textura leve em gel, de rápida absorção, que não obstrui os poros e hidrata por até 48 horas.

• Vem numa latinha ilustrada com o apartamento da Mônica
• Vegano e cruelty free

Como usar: aplique no rosto limpo, de manhã e à noite.
Tamanho: 80 g.$t$, 84.90, $t$Quem disse, Berenice?$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Friends Gel Hidratante Facial Better Mood 80 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Make B. Red Boost Batom Líquido Matte Vermelho 5 ml$t$, $t$Batom líquido matte Red Boost, da Make B., de O Boticário. Um vermelho intenso, de alta pigmentação e longa duração.

• Acabamento matte
• Vermelho intenso e marcante

Como usar: contorne os lábios com o aplicador e preencha. Espere secar.
Tamanho: 5 ml.$t$, 69.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Make B. Red Boost Batom Líquido Matte Vermelho 5 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Lápis Batom Instalip Mate Vinho Intenso$t$, $t$Lápis batom Instalip mate, na cor Vinho Intenso. Prático: contorna e preenche os lábios com um só produto, com acabamento matte.

• Cor vinho intensa
• Acabamento matte

Como usar: contorne os lábios e depois preencha com o próprio lápis.$t$, 23.90, null, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Lápis Batom Instalip Mate Vinho Intenso$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Make B. Scandal Lashes Máscara de Cílios 10 g$t$, $t$Máscara de cílios Scandal Lashes, da Make B., de O Boticário. Volume e alongamento na hora, com hidratação para os fios.

• Aplicador em formato de ampulheta, que pega até os cílios mais curtos
• Alta pigmentação e longa duração
• Cruelty free

Como usar: aplique da raiz para as pontas, em zigue-zague. Repita para mais volume.
Tamanho: 10 g.$t$, 99.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Make B. Scandal Lashes Máscara de Cílios 10 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Soul Turbo 7.0 Máscara de Cílios 10 g$t$, $t$Máscara de cílios Soul Turbo 7.0, da Eudora: 7 benefícios em um só produto. Dá volume, alonga, curva e define os cílios, sem empelotar.

• Curvatura extrema e alongamento
• Até 11 horas de duração
• Com pantenol, vegana e cruelty free

Como usar: aplique da raiz para as pontas, em zigue-zague. Repita para mais volume.
Tamanho: 10 g.$t$, 54.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Soul Turbo 7.0 Máscara de Cílios 10 g$t$));

commit;
