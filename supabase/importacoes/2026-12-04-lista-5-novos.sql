-- Lista 5 (04/12/2026): produtos novos, escondidos até ter foto.
begin;

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Batom Líquido Terracota Tô Ousando$t$, $t$Batom líquido de O Boticário na cor terracota Tô Ousando. Um tom terroso e quente, que valoriza todos os tons de pele e fica lindo de dia e de noite.

• Cor terracota, moderna e elegante
• Alta pigmentação

Como usar: contorne os lábios com o aplicador e preencha. Espere secar antes de fechar a boca.$t$, 58.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Batom Líquido Terracota Tô Ousando$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Soul Pó Compacto Ultra Matte 10 g$t$, $t$Pó compacto Ultra Matte, da linha Soul, da Eudora. Sela a maquiagem com cobertura média e deixa a pele sequinha e sem brilho por até 8 horas.

• Tecnologia photo effect: pele bonita também nas fotos
• Controle do brilho por até 8 horas
• Fórmula vegana e cruelty free
• Compacto, ótimo para retocar na bolsa

Como usar: com pincel ou esponja, aplique sobre a base ou direto na pele, principalmente na testa, no nariz e no queixo.
Tamanho: 10 g.$t$, 59.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Soul Pó Compacto Ultra Matte 10 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Eudora Instance Creme Perfumado para Mãos 30 g$t$, $t$Creme perfumado para as mãos da linha Instance, da Eudora. Hidrata, absorve rápido e deixa as mãos macias e cheirosas. Tamanho de bolsa, ótimo para lembrancinha.

• Frutas Vermelhas: frutado e alegre
• Baunilha Nuit: adocicado e envolvente
• Karité: suave e nutritivo
• Ameixa e Praliné: gourmand e marcante

Como usar: aplique nas mãos sempre que quiser, massageando até a absorção.
Tamanho: 30 g.$t$, 22.90, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], $t$Fragrância$t$, $t$[{"id": "o1", "nome": "Frutas Vermelhas", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Baunilha Nuit", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Karité", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Ameixa e Praliné", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Eudora Instance Creme Perfumado para Mãos 30 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Cuide-se Bem Kit Sabonetes em Barra Sortidos$t$, $t$Kit de sabonetes em barra sortidos da linha Cuide-se Bem, de O Boticário. Cada sabonete tem uma fragrância diferente da linha, para variar o banho.

• Nuvem de Alegria: sabonetes sortidos da coleção Nuvem
• Mixed: sabonetes sortidos de várias fragrâncias da linha
• Ótimo para presentear

Como usar: faça espuma com água e aplique no corpo durante o banho.$t$, 40.00, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], $t$Kit$t$, $t$[{"id": "o1", "nome": "Nuvem de Alegria", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Mixed", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Cuide-se Bem Kit Sabonetes em Barra Sortidos$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Malbec Sabonete em Barra 4 x 80 g$t$, $t$Sabonete em barra Malbec, de O Boticário, com a fragrância amadeirada clássica do perfume Malbec. Limpa a pele e deixa o banho com o perfume marcante da linha.

• Fragrância amadeirada do Malbec
• Caixa com 4 sabonetes
• Ótimo para presentear

Como usar: faça espuma com água e aplique no corpo durante o banho.
O kit tem: 4 sabonetes de 80 g.$t$, 53.90, $t$O Boticário$t$, array['ele']::text[], (select id from public.categorias where slug = 'corpo-e-banho'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Malbec Sabonete em Barra 4 x 80 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Niina Secrets Pó Solto Perfect Match 12 g$t$, $t$Pó solto Perfect Match, da Niina Secrets, da Eudora. Sela a maquiagem, controla o brilho e deixa a pele com acabamento aveludado e natural, na cor certa para o seu tom.

• Fixa a base e o corretivo por mais tempo
• Acabamento aveludado, sem pesar
• Cores 3, 4, 5 e 6

Como usar: com pincel grande ou esponja, aplique sobre a maquiagem, principalmente na zona T e embaixo dos olhos.
Tamanho: 12 g.$t$, 70.00, $t$Eudora$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], $t$Cor$t$, $t$[{"id": "o1", "nome": "Cor 3", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Cor 4", "preco": null, "foto": null, "esgotado": false}, {"id": "o3", "nome": "Cor 5", "preco": null, "foto": null, "esgotado": false}, {"id": "o4", "nome": "Cor 6", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Niina Secrets Pó Solto Perfect Match 12 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Botik Protetor Solar Facial Fluido FPS 80 Ácido Hialurônico 40 ml$t$, $t$Protetor solar facial fluido FPS 80, da linha Botik, de O Boticário, com ácido hialurônico. É o último passo da rotina da manhã: protege do sol e ainda trata a pele.

• FPS 80: altíssima proteção contra os raios UVA e UVB
• Ácido hialurônico: ajuda a prevenir o envelhecimento precoce e a perda de firmeza
• Textura fluida e leve

Como usar: aplique no rosto todas as manhãs e reaplique ao longo do dia.
Tamanho: 40 ml.$t$, 109.90, $t$O Boticário$t$, '{}'::text[], (select id from public.categorias where slug = 'rosto'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Botik Protetor Solar Facial Fluido FPS 80 Ácido Hialurônico 40 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Sophie Sabonete em Barra Infantil 3 x 80 g$t$, $t$Sabonete em barra infantil da linha Sophie, de O Boticário. Limpa com suavidade e deixa o banho das crianças mais cheiroso e divertido.

• Fórmula suave para a pele das crianças
• Caixa com 3 sabonetes

Como usar: faça espuma com água e aplique no corpo durante o banho.
O kit tem: 3 sabonetes de 80 g.$t$, 44.90, $t$O Boticário$t$, array['infantil']::text[], (select id from public.categorias where slug = 'corpo-e-banho-2'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Sophie Sabonete em Barra Infantil 3 x 80 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Boti Baby Colônia do Sol 100 ml$t$, $t$Colônia infantil Colônia do Sol, da linha Boti Baby, de O Boticário. Fragrância suave e alegre, pensada para a pele delicada do bebê e das crianças.

• Perfume leve, para usar todos os dias
• Linha Boti Baby, feita para os pequenos

Como usar: aplique no corpo após o banho, evitando o rosto.
Tamanho: 100 ml.$t$, 98.00, $t$O Boticário$t$, array['infantil']::text[], (select id from public.categorias where slug = 'colonias-infantis'), array_remove(array[(select id from public.categorias where slug = 'infantil')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Boti Baby Colônia do Sol 100 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Lip & Cheek 3 em 1 Egeo Ube Obsession Lilac Lavanda 2,5 g$t$, $t$Batom 3 em 1 Lip & Cheek da collab Quem disse, Berenice? com Egeo, na cor Ube Lilac (lavanda). Colore boca, bochechas e olhos com efeito esfumadinho.

• 3 em 1: lábios, bochechas e pálpebras
• Cor lavanda vibrante e fresh
• Dá para construir camadas e intensificar a cor
• Embalagem com chaveiro e clip
• Vegano e cruelty free

Como usar: aplique em toquinhos e esfume com os dedos. Para mais cor, aplique outra camada.
Tamanho: 2,5 g.$t$, 64.90, $t$Quem disse, Berenice?$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Lip & Cheek 3 em 1 Egeo Ube Obsession Lilac Lavanda 2,5 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Kit Siàge Scalp Rebalance Anticaspa: Shampoo 300 ml + Condicionador 280 ml$t$, $t$Kit anticaspa da linha Siàge Dermo Hair Scalp Rebalance, da Eudora. Trata a caspa, a oleosidade e a sensibilidade do couro cabeludo e deixa os fios hidratados.

• Com ácido mandélico
• Tecnologia Scalp Balance, com pré e probióticos, que equilibra o couro cabeludo
• Indicado para cabelos oleosos e com caspa

Como usar: aplique o shampoo no cabelo molhado, massageie o couro cabeludo e enxágue. Depois, aplique o condicionador no comprimento e enxágue.
O kit tem: 1 shampoo de 300 ml e 1 condicionador de 280 ml.$t$, 146.00, $t$Eudora$t$, '{}'::text[], (select id from public.categorias where slug = 'cabelos'), array_remove(array[(select id from public.categorias where slug = 'kits-e-presentes')]::uuid[], null), null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Kit Siàge Scalp Rebalance Anticaspa: Shampoo 300 ml + Condicionador 280 ml$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Make B. Lápis Retrátil para Olhos 1,2 g$t$, $t$Lápis retrátil para os olhos da Make B., de O Boticário. Ponta sempre pronta, sem precisar apontar, para delinear e esfumar com precisão.

• Marrom: efeito mais suave e natural
• Ultrablack: preto intenso, para um olhar marcante
• Retrátil: prático, não precisa de apontador

Como usar: trace rente aos cílios, na linha d'água ou esfume para um olho esfumado.
Tamanho: 1,2 g.$t$, 69.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], $t$Cor$t$, $t$[{"id": "o1", "nome": "Marrom", "preco": null, "foto": null, "esgotado": false}, {"id": "o2", "nome": "Ultrablack", "preco": null, "foto": null, "esgotado": false}]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Make B. Lápis Retrátil para Olhos 1,2 g$t$));

insert into public.produtos (nome, descricao, preco, marca, publico, categoria_id, categorias_extras, nome_variacoes, variacoes, visivel)
select $t$Intense Batom Cremoso Vermelho 310 3,8 g$t$, $t$Batom cremoso Intense, de O Boticário, na cor vermelha 310. Um vermelho clássico, com textura macia e confortável e cor intensa.

• Acabamento cremoso
• Vermelho clássico, que não sai de moda

Como usar: aplique direto nos lábios, do centro para os cantos.
Tamanho: 3,8 g.$t$, 39.90, $t$O Boticário$t$, array['ela']::text[], (select id from public.categorias where slug = 'maquiagem'), '{}'::uuid[], null, $t$[]$t$::jsonb, false
where not exists (select 1 from public.produtos where lower(nome) = lower($t$Intense Batom Cremoso Vermelho 310 3,8 g$t$));

commit;
