BOT, EUD, QDB, OUI = "O Boticário", "Eudora", "Quem disse, Berenice?", "O.U.i Paris"
USO_CORPO = "Como usar: aplique no corpo após o banho, massageando até a absorção."
P = [
 dict(n="Cuide-se Bem Loção Hidratante Corporal 200 ml", preco=56.90, marca=BOT, cat="corpo", pub=["ela"], grupo="Fragrância",
      opcoes=[("Pessegura", None), ("Doçura na Pessegura", None), ("Boa Noite", None), ("Deleite Chocolatudo", None), ("Nuvem", 44.90)],
      d=f"""Loção hidratante desodorante corporal da linha Cuide-se Bem, de O Boticário. Textura leve, de rápida absorção, que hidrata e deixa a pele perfumada com as fragrâncias queridinhas da linha.

• Pessegura: frutado de pêssego
• Doçura na Pessegura: pêssego mais docinho
• Boa Noite: suave e relaxante, para antes de dormir
• Deleite Chocolatudo: gourmand de chocolate
• Nuvem: suave e aconchegante

{USO_CORPO}
Tamanho: 200 ml."""),
 dict(n="Cuide-se Bem Loção Hidratante Corporal 400 ml", preco=95, marca=BOT, cat="corpo", pub=["ela"], grupo="Fragrância",
      opcoes=[("Feira Banana", None), ("Amoruda", None), ("Nuvem", None), ("Cereja de Fases", None)],
      d=f"""Loção hidratante desodorante corporal da linha Cuide-se Bem, de O Boticário, em tamanho grande. Hidrata por até 48 horas e deixa a pele macia e perfumada.

• Feira Banana: cheirinho de banana, cremoso e gostoso
• Amoruda: frutado de amora
• Nuvem: suave e aconchegante
• Cereja de Fases: frutado de cereja

{USO_CORPO}
Tamanho: 400 ml."""),
 dict(n="Cuide-se Bem Antitranspirante em Creme Sem Perfume 80 g", preco=24.90, marca=BOT, cat="desodorantes", pub=[],
      d="""Antitranspirante em creme sem perfume da linha Cuide-se Bem, de O Boticário. Protege contra o suor e o odor sem interferir no seu perfume, ótimo para peles sensíveis a fragrâncias.

• Sem perfume
• Textura em creme, fácil de aplicar

Como usar: aplique uma pequena quantidade nas axilas limpas e secas.
Tamanho: 80 g."""),
 dict(n="Nativa SPA Loção Corporal 400 ml", preco=95, marca=BOT, cat="corpo", pub=["ela"], grupo="Fragrância",
      opcoes=[("Ameixa Intensa: creme perfumado", None), ("Orquídea Noire: loção noturna", None), ("Orquídea Lumière", None), ("Lilac", None), ("Baunilha Exclusive (380 ml)", None), ("Uva Merlot: loção nutritiva", None)],
      d=f"""Loção desodorante corporal da linha Nativa SPA, de O Boticário. Hidrata, perfuma e deixa a pele macia e com o perfume da linha por muitas horas.

• Ameixa Intensa: creme perfumado, intenso e envolvente
• Orquídea Noire: loção noturna, sofisticada
• Orquídea Lumière: floral luminoso
• Lilac: floral delicado
• Baunilha Exclusive: gourmand de baunilha (380 ml)
• Uva Merlot: loção nutritiva, frutada

{USO_CORPO}
Tamanho: 400 ml (Baunilha Exclusive, 380 ml)."""),
 dict(n="O.U.i Loção Hidratante Corporal 200 ml", preco=135, marca=OUI, cat="corpo", pub=["ela"], grupo="Fragrância",
      opcoes=[("Désir Parisien 750", None), ("Paradis Rouge", None)],
      d=f"""Loção hidratante desodorante corporal da O.U.i, maison de perfumaria inspirada em Paris. Hidrata e prolonga o perfume da fragrância na pele.

• Fragrâncias: Désir Parisien 750 e Paradis Rouge
• Use antes do eau de parfum da mesma linha para fixar o perfume

{USO_CORPO}
Tamanho: 200 ml."""),
 dict(n="Eudora Instance Maracujá Spray Perfumado 200 ml", preco=74.90, marca=EUD, cat="body-splash", pub=["ela"],
      d="""Spray perfumado desodorante colônia Instance Maracujá, da Eudora. Fragrância frutada de maracujá, leve e refrescante, com extrato natural da fruta. Vegano.

Como usar: borrife no corpo após o banho e ao longo do dia.
Tamanho: 200 ml."""),
 dict(n="Eudora La Piel Creme Esfoliante Corporal Algas do Pacífico 200 g", preco=47.90, marca=EUD, cat="corpo", pub=[],
      d="""Creme esfoliante corporal Algas do Pacífico, da linha La Piel, da Eudora. Remove as células mortas e deixa a pele lisa, macia e pronta para a hidratação.

Como usar: 1 a 2 vezes por semana, no banho, massageie sobre a pele molhada com movimentos circulares e enxágue.
Tamanho: 200 g."""),
 dict(n="Harry Potter Expresso Hogwarts Body Splash 200 ml", preco=69.90, marca=QDB, cat="body-splash", pub=[],
      d="""Body splash desodorante colônia Expresso Hogwarts, da coleção Harry Potter da Quem disse, Berenice?. Fragrância leve e divertida para quem é fã do mundo bruxo.

• Edição especial Harry Potter
• Ótimo presente para fãs da saga

Como usar: borrife no corpo após o banho e sempre que quiser.
Tamanho: 200 ml."""),
 dict(n="Arbo Shower Gel Cabelo e Corpo 200 g", preco=52.90, marca=BOT, cat="corpo", pub=["ele"],
      d="""Shower gel 2 em 1 da linha Arbo, de O Boticário, para lavar cabelo e corpo com a fragrância amadeirada do Arbo.

• 2 em 1: cabelo e corpo
• Fragrância amadeirada do perfume Arbo

Como usar: aplique no corpo e no cabelo molhados, faça espuma e enxágue.
Tamanho: 200 g."""),
 dict(n="Malbec Sabonete Líquido Corporal 250 g", preco=63, marca=BOT, cat="corpo", pub=["ele"],
      d="""Sabonete líquido corporal Malbec, de O Boticário, com a fragrância amadeirada clássica do Malbec. Limpa a pele e deixa o banho com o perfume marcante da linha.

Como usar: aplique no corpo molhado, faça espuma e enxágue.
Tamanho: 250 g."""),
 dict(n="Boti.Sun Protetor Solar Corporal FPS 70 200 g", preco=119.90, marca=BOT, cat="corpo", pub=[],
      d="""Protetor solar corporal Boti.Sun FPS 70, de O Boticário. Alta proteção para o corpo todo, ótimo para praia, piscina e o sol forte do dia a dia.

• FPS 70: alta proteção contra os raios UVA e UVB
• Embalagem grande, para a família

Como usar: aplique generosamente antes da exposição ao sol e reaplique a cada 2 horas e após entrar na água.
Tamanho: 200 g."""),
 dict(n="Clash Loção Hidratante Corporal 200 ml", preco=57.90, marca=BOT, cat="corpo", pub=["ele"],
      d=f"""Loção hidratante desodorante corporal Clash, de O Boticário, com a fragrância masculina do perfume Clash. Hidrata e prolonga o perfume na pele.

{USO_CORPO}
Tamanho: 200 ml."""),
 dict(n="Niina Secrets Bloom Loção Hidratante Corporal 200 ml", preco=55, marca=EUD, cat="corpo", pub=["ela"],
      d=f"""Loção hidratante desodorante corporal Niina Secrets Bloom, da Eudora. Hidratação por até 48 horas com a fragrância do desodorante colônia Niina Secrets Bloom.

• Usada antes da colônia, ajuda o perfume a durar mais

{USO_CORPO}
Tamanho: 200 ml."""),
 dict(n="Guaraná Antarctica Sabonete Líquido Corporal 200 ml", preco=42.90, marca=QDB, cat="corpo", pub=[],
      d="""Sabonete líquido corporal da collab Quem disse, Berenice? com Guaraná Antarctica. Banho divertido e refrescante, com cheirinho de guaraná.

Como usar: aplique no corpo molhado, faça espuma e enxágue.
Tamanho: 200 ml."""),
 dict(n="Eudora Neo Dermo Purific Collection Gel de Limpeza Facial 150 g", preco=50, marca=EUD, cat="rosto", pub=[],
      d="""Gel de limpeza facial Purific Collection, da linha Neo Dermo, da Eudora. Limpa profundamente e controla a oleosidade, deixando a pele fresca e sem brilho.

• Antioleosidade
• Ideal para pele mista e oleosa

Como usar: de manhã e à noite, aplique no rosto molhado, massageie e enxágue.
Tamanho: 150 g."""),
 dict(n="Men Creme Pré e Pós-Barba 150 g", preco=59.90, marca=BOT, cat="rosto", pub=["ele"],
      d="""Creme pré e pós-barba da linha Men, de O Boticário. Prepara a pele para o barbear e depois acalma e hidrata, evitando irritação.

Como usar: antes de barbear, aplique para amaciar os pelos; depois, aplique uma pequena quantidade na pele para acalmar.
Tamanho: 150 g."""),
 dict(n="Skin.q Gel de Limpeza Facial Combate Oleosidade 150 ml", preco=57, marca=QDB, cat="rosto", pub=[],
      d="""Gel de limpeza facial Combate Oleosidade, da linha Skin.q, da Quem disse, Berenice?. Limpa a pele, controla o brilho e deixa sensação de frescor.

Como usar: de manhã e à noite, aplique no rosto molhado, massageie e enxágue.
Tamanho: 150 ml."""),
 dict(n="Botik Gel Concentrado de Limpeza Facial Ácido Glicólico 150 g", preco=52.90, marca=BOT, cat="rosto", pub=[],
      d="""Gel concentrado de limpeza facial com ácido glicólico, da linha Botik, de O Boticário. Limpa e renova a pele, ajudando a deixar a textura mais lisa e o viço mais bonito.

Como usar: aplique no rosto molhado, massageie e enxágue. Use protetor solar durante o dia.
Tamanho: 150 g."""),
 dict(n="Lily Geleia Iluminadora Hidratante Corporal 75 g", preco=69.90, marca=BOT, cat="corpo", pub=["ela"],
      d=f"""Geleia iluminadora desodorante hidratante corporal Lily, de O Boticário. Textura em gel que hidrata e deixa a pele com brilho delicado e o perfume floral do Lily.

• Efeito iluminado na pele

{USO_CORPO}
Tamanho: 75 g."""),
 dict(n="Eudora Instance Morango Irresistível Body Splash 200 ml", preco=45, marca=EUD, cat="body-splash", pub=["ela"],
      d="""Body splash desodorante colônia Instance Morango Irresistível, da Eudora. Fragrância frutada e doce de morango, leve para usar à vontade.

Como usar: borrife no corpo após o banho e ao longo do dia.
Tamanho: 200 ml."""),
 dict(n="Nativa SPA Óleo Multifuncional Glorioso Corpo e Cabelo 85 ml", preco=144.90, marca=BOT, cat="corpo", extras=["cabelos"], pub=["ela"], grupo="Fragrância",
      opcoes=[("Quinoa", None), ("Ameixa Negra", None), ("Ameixa Plum", None), ("Rosas Secretas", None)],
      d="""Óleo multifuncional Glorioso, da linha Nativa SPA, de O Boticário. Um óleo leve para corpo e cabelo: nutre, dá brilho e deixa o perfume da linha.

• Para corpo e cabelo
• Fragrâncias: Quinoa, Ameixa Negra, Ameixa Plum e Rosas Secretas

Como usar: no corpo, aplique após o banho na pele ainda úmida. No cabelo, espalhe algumas gotas nas pontas.
Tamanho: 85 ml."""),
 dict(n="Nativa SPA Óleo Glorioso Hidratante Corporal 200 ml", preco=99.90, marca=BOT, cat="corpo", pub=["ela"], grupo="Fragrância",
      opcoes=[("Orquídea Noire", None), ("Ameixa Negra", None), ("Ameixa", None), ("Ameixa Intensa", None), ("Quinoa e Amêndoas", None)],
      d="""Óleo glorioso hidratante desodorante corporal da linha Nativa SPA, de O Boticário. Hidrata intensamente, deixa a pele sedosa e perfumada.

• Fragrâncias: Orquídea Noire, Ameixa Negra, Ameixa, Ameixa Intensa e Quinoa e Amêndoas

Como usar: aplique após o banho na pele ainda úmida, massageando até a absorção.
Tamanho: 200 ml."""),
 dict(n="Nativa SPA Refil Óleo Glorioso Quinoa e Amêndoas 150 ml", preco=52, marca=BOT, cat="corpo", pub=["ela"],
      d="""Refil do óleo glorioso hidratante desodorante corporal Quinoa e Amêndoas, da linha Nativa SPA, de O Boticário. Para repor o seu óleo com menos plástico.

Como usar: coloque no frasco do óleo e aplique após o banho na pele ainda úmida.
Tamanho: 150 ml."""),
 dict(n="Siàge Óleo Capilar 60 ml", preco=98, marca=EUD, cat="cabelos", pub=[], grupo="Opção",
      opcoes=[("Nutri Diamond: óleo nutritivo", None), ("Reconstrói os Fios: Argan Oil", None)],
      d="""Óleo capilar da linha Siàge, da Eudora. Finaliza, protege e dá brilho aos fios, sem pesar.

• Nutri Diamond: óleo nutritivo, brilho intenso
• Reconstrói os Fios: com óleo de argan, ajuda a reconstruir os fios danificados

Como usar: aplique algumas gotas no comprimento e nas pontas, com o cabelo úmido ou seco.
Tamanho: 60 ml."""),
 dict(n="Niina Secrets Skin Gel de Limpeza Facial 300 g", preco=69.90, marca=EUD, cat="rosto", pub=[],
      d="""Gel de limpeza facial da Niina Secrets Skin, da Eudora. Limpa a pele com suavidade e deixa sensação de frescor, primeiro passo do skincare.

Como usar: de manhã e à noite, aplique no rosto molhado, massageie e enxágue.
Tamanho: 300 g."""),
 dict(n="Nativa SPA Sabonete Líquido Perfumado 250 ml", preco=60, marca=BOT, cat="corpo", pub=["ela"], grupo="Fragrância",
      opcoes=[("Quinoa", None), ("Orquídea Noire", None)],
      d="""Sabonete líquido perfumado da linha Nativa SPA, de O Boticário. Limpa a pele com espuma cremosa e deixa o banho com o perfume da linha.

Como usar: aplique no corpo molhado, faça espuma e enxágue.
Tamanho: 250 ml."""),
 dict(n="Cuide-se Bem Suspiros de Amor Sabonetes em Barra 8 x 25 g", preco=39.90, marca=BOT, cat="corpo", pub=["ela"],
      d="""Sabonetes em barra Suspiros de Amor, da linha Cuide-se Bem, de O Boticário. Sabonetinhos delicados, ótimos para presentear ou deixar no lavabo.

• 8 sabonetes de 25 g

Como usar: faça espuma com água e aplique no corpo ou nas mãos."""),
 dict(n="Kit Nativa SPA Sabonetes em Barra Collection (3 itens)", preco=64.90, marca=BOT, cat="corpo", extras=["kits"], pub=["ela"],
      d="""Kit com 3 sabonetes em barra da coleção Nativa SPA, de O Boticário, com fragrâncias da linha. Ótima opção de presente.

Como usar: faça espuma com água e aplique no corpo durante o banho."""),
 dict(n="Lapiseira para Sobrancelhas Clarete", preco=42.90, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Lapiseira para sobrancelhas da Quem disse, Berenice?, na cor Clarete. Ponta retrátil, sem precisar apontar, para preencher falhas e desenhar a sobrancelha com efeito natural.

Como usar: com traços leves, preencha as falhas no sentido do crescimento dos fios e penteie."""),
 dict(n="Niina Secrets Daily Tint Cream Base Líquida 25 ml", preco=80, marca=EUD, cat="maquiagem", pub=["ela"], grupo="Cor",
      opcoes=[("Cor 60", None)],
      d="""Base líquida Daily Tint Cream, da Niina Secrets, da Eudora. Cobertura leve e natural, com cuidado para a pele, para usar todos os dias.

Como usar: espalhe sobre o rosto com os dedos, esponja ou pincel.
Tamanho: 25 ml."""),
 dict(n="Nativa SPA Quinoa Creme Antissinais para Mãos FPS 15 75 g", preco=59.90, marca=BOT, cat="corpo", pub=["ela"],
      d="""Creme antissinais para as mãos com FPS 15, da linha Nativa SPA Quinoa, de O Boticário. Hidrata, protege do sol e ajuda a reduzir linhas finas e uniformizar o tom da pele das mãos.

Como usar: aplique nas mãos sempre que quiser, principalmente antes de sair ao sol.
Tamanho: 75 g."""),
 dict(n="O.U.i L'Amour-Esse 142 Sabonete em Barra 90 g", preco=29, marca=OUI, cat="corpo", pub=["ela"],
      d="""Sabonete em barra perfumado L'Amour-Esse 142, da O.U.i. Um toque da perfumaria francesa no banho, ótimo para presentear.

Como usar: faça espuma com água e aplique no corpo durante o banho.
Tamanho: 90 g."""),
 dict(n="Lily Veludo Acetinado Hidratante Corporal 250 g", preco=145, marca=BOT, cat="corpo", pub=["ela"],
      d=f"""Veludo acetinado desodorante corporal Lily, de O Boticário. Textura aveludada que hidrata intensamente e deixa a pele com toque de seda e o perfume floral do Lily.

{USO_CORPO}
Tamanho: 250 g."""),
 dict(n="Lily L'Or Elixir Creme Acetinado Hidratante Corporal 200 g", preco=144, marca=BOT, cat="corpo", pub=["ela"],
      d=f"""Creme acetinado desodorante hidratante corporal Lily L'Or Elixir, de O Boticário. Hidrata, deixa a pele com toque acetinado e a fragrância sofisticada do Lily L'Or.

{USO_CORPO}
Tamanho: 200 g."""),
 dict(n="Eudora Make O Diabo Veste Prada Paleta de Sombras Runway Magazine 28 g", preco=185, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Paleta de sombras Runway Magazine, da coleção O Diabo Veste Prada, da Eudora Make. Cores para criar dos olhos do dia a dia aos mais fashion.

• Edição especial O Diabo Veste Prada
• Vários tons e acabamentos

Como usar: aplique com pincel ou com os dedos nas pálpebras, esfumando.
Tamanho: 28 g."""),
 dict(n="Friends Paleta de Sombras Central Perk 10 g", preco=135.90, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Paleta de sombras Central Perk, da coleção Friends, da Quem disse, Berenice?. Cores inspiradas no café mais famoso das séries.

• Edição especial Friends

Como usar: aplique com pincel ou com os dedos nas pálpebras, esfumando.
Tamanho: 10 g."""),
 dict(n="Harry Potter Paleta Multifuncional Bem-vindo a Hogwarts", preco=195, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Paleta de maquiagem multifuncional Bem-vindo a Hogwarts, da coleção Harry Potter da Quem disse, Berenice?. Sombras e cores para rosto e olhos, inspiradas no mundo bruxo.

• Edição especial Harry Potter
• Multifuncional: olhos e rosto
• Ótimo presente para fãs da saga

Como usar: aplique com pincel ou com os dedos onde quiser cor."""),
 dict(n="Botik Gel Creme Facial Firmador Ácido Hialurônico 40 g", preco=139.90, marca=BOT, cat="rosto", pub=[],
      d="""Gel creme facial firmador com ácido hialurônico, da linha Botik, de O Boticário. Hidrata profundamente e ajuda a deixar a pele mais firme e preenchida.

Como usar: aplique no rosto e no pescoço limpos, de manhã e à noite.
Tamanho: 40 g."""),
 dict(n="Nativa SPA Orquídea Noire Sérum Corporal Overnight 30 ml", preco=64.90, marca=BOT, cat="corpo", pub=["ela"],
      d="""Sérum corporal overnight Orquídea Noire, da linha Nativa SPA, de O Boticário. Age durante a noite: você acorda com a pele macia, hidratada e perfumada.

Como usar: à noite, aplique nas áreas que quiser tratar, massageando até a absorção.
Tamanho: 30 ml."""),
 dict(n="Make B. Retinol H+ Base Líquida FPS 80 26 g", preco=140, marca=BOT, cat="maquiagem", pub=["ela"], grupo="Cor",
      opcoes=[("Cor 50", None)],
      d="""Base líquida Retinol H+ FPS 80, da Make B., de O Boticário. Maquiagem, skincare e proteção solar em um só produto: cobertura média, acabamento com glow e textura aveludada.

• FPS 80
• Com retinol: ajuda na renovação da pele
• Vegana

Como usar: espalhe sobre o rosto com esponja, pincel ou os dedos.
Tamanho: 26 g."""),
 dict(n="Nativa SPA Jasmim Sambac Óleo Precioso Pele e Cabelo 50 ml", preco=94.90, marca=BOT, cat="corpo", extras=["cabelos"], pub=["ela"],
      d="""Óleo precioso multibenefícios Jasmim Sambac, da linha Nativa SPA, de O Boticário. Nutre a pele e o cabelo, dá brilho e deixa o perfume floral do jasmim.

Como usar: no corpo, aplique após o banho; no cabelo, algumas gotas nas pontas.
Tamanho: 50 ml."""),
 dict(n="Siàge Scalp Rebalance Sérum Capilar Multidimensional 48 ml", preco=69.90, marca=EUD, cat="cabelos", pub=[],
      d="""Sérum capilar multidimensional da linha Siàge Dermo Hair Scalp Rebalance, da Eudora. Cuida do couro cabeludo, ajuda a equilibrar a oleosidade e a combater a caspa.

Como usar: aplique direto no couro cabeludo, massageie e não enxágue.
Tamanho: 48 ml."""),
 dict(n="Match Óleo Bifásico Nutrição Regeneradora 90 ml", preco=82.90, marca=BOT, cat="cabelos", pub=[],
      d="""Óleo bifásico Nutrição Regeneradora, da linha Match, de O Boticário. Nutre, protege e dá brilho aos fios, sem pesar.

Como usar: agite para misturar as fases e aplique no comprimento e nas pontas, com o cabelo úmido ou seco.
Tamanho: 90 ml."""),
 dict(n="Dr. Botica Colônia Infantil 120 ml", preco=99, marca=BOT, cat="colonias_infantis", extras=["infantil"], pub=["infantil"], grupo="Fragrância",
      opcoes=[("Poção da Força", None), ("Poção da Aventura", None), ("Poção do Coração", None), ("Poção da Criatividade", None)],
      d="""Colônia infantil da linha Dr. Botica, de O Boticário. Fragrâncias divertidas, feitas para a pele das crianças.

• Poção da Força, Poção da Aventura, Poção do Coração e Poção da Criatividade

Como usar: aplique no corpo após o banho, evitando o rosto.
Tamanho: 120 ml."""),
 dict(n="Boti Baby Refil Loção Hidratante Banho e Pós-Banho 350 ml", preco=72.90, marca=BOT, cat="infantil_corpo", pub=["infantil"],
      d="""Refil da loção hidratante para o banho e o pós-banho do bebê, da linha Boti Baby, de O Boticário. Hidrata com suavidade a pele delicada dos pequenos.

Como usar: aplique no corpo do bebê após o banho, com uma massagem suave.
Tamanho: 350 ml."""),
 dict(n="Ma Chérie Desodorante Colônia 100 ml", preco=107.90, marca=BOT, cat="desodorante-colonia", pub=["ela"],
      d="""Desodorante colônia feminina Ma Chérie, de O Boticário. Fragrância delicada e romântica para o dia a dia.

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 100 ml."""),
 dict(n="Sophie Candy Colônia Infantil 100 ml", preco=119.90, marca=BOT, cat="colonias_infantis", extras=["infantil"], pub=["infantil"],
      d="""Colônia infantil Sophie Candy, de O Boticário. Fragrância docinha e divertida, feita para as meninas.

Como usar: aplique no corpo após o banho, evitando o rosto.
Tamanho: 100 ml."""),
 dict(n="Next Colônia Infantil 75 ml", preco=80.90, marca=BOT, cat="colonias_infantis", extras=["infantil"], pub=["infantil"],
      d="""Colônia infantil Next, de O Boticário, para meninos. Fragrância cítrica e fougère, testada por dermatologistas e pediatras, indicada a partir de 7 anos.

Como usar: aplique no corpo após o banho, evitando o rosto.
Tamanho: 75 ml."""),
 dict(n="Sophie Toy Story 5 Shimmer Splash Corpo e Cabelo 110 ml", preco=79.90, marca=BOT, cat="body-splash", extras=["infantil"], pub=["infantil"], grupo="Fragrância",
      opcoes=[("Brilho Intergaláctico", None), ("Amizade Iluminada", None)],
      d="""Shimmer splash para corpo e cabelo da coleção Sophie Toy Story 5, de O Boticário. Perfuma e deixa um brilho divertido na pele e nos fios.

• Brilho Intergaláctico e Amizade Iluminada

Como usar: agite e borrife no corpo e no cabelo.
Tamanho: 110 ml."""),
 dict(n="Dr. Botica Poção da Espuma Shampoo Infantil Cachos 3ABC 400 ml", preco=64, marca=BOT, cat="infantil_cabelos", pub=["infantil"],
      d="""Shampoo infantil Poção da Espuma, da linha Dr. Botica, de O Boticário, para cabelos cacheados (3ABC). Limpa com suavidade e ajuda a definir os cachos das crianças.

Como usar: aplique no cabelo molhado, massageie e enxágue.
Tamanho: 400 ml."""),
 dict(n="Kit Presente Natal Nativa SPA Uva Merlot: Loção Nutritiva + Body Splash", preco=130, marca=BOT, cat="kits", pub=["ela"], tema="natal",
      d="""Kit presente de Natal Nativa SPA Uva Merlot, de O Boticário, com a fragrância frutada da uva merlot.

O kit tem:
• Loção nutritiva desodorante corporal Uva Merlot
• Body splash Uva Merlot"""),
 dict(n="Kit Presente Natal Cuide-se Bem Pessegura: Body Splash + Creme para Mãos", preco=59.90, marca=BOT, cat="kits", pub=["ela"], tema="natal",
      d="""Kit presente de Natal Cuide-se Bem Pessegura, de O Boticário, com o cheirinho de pêssego da linha. Ótimo para lembrancinha.

O kit tem:
• Body splash Pessegura 60 ml
• Creme para mãos Pessegura 45 g"""),
]
