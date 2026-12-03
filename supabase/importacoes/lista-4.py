# Lista 4. cat: maquiagem | rosto | corpo | cabelos | perfumaria | bolsas | kits | infantil_cabelos
import json
BOT, EUD, QDB, NAT, AVON, OUI = "O Boticário", "Eudora", "Quem disse, Berenice?", "Natura", "Avon", "O.U.i Paris"
P = [
 dict(n="Base Líquida Instamatte 30 ml", preco=70, marca=QDB, cat="maquiagem", pub=["ela"], grupo="Cor",
      opcoes=[("100F", None), ("160Q", None), ("185F", None)],
      d="""Base líquida Instamatte, da Quem disse, Berenice?, com acabamento matte e cobertura que uniformiza a pele sem pesar. Controla o brilho ao longo do dia.

• Acabamento matte, sem aspecto oleoso
• Cobertura que uniformiza o tom da pele
• Cores: 100F, 160Q e 185F (F = subtom frio, Q = subtom quente)

Como usar: espalhe sobre o rosto limpo e hidratado com esponja, pincel ou os dedos, do centro para fora.
Tamanho: 30 ml."""),
 dict(n="Eudora Make Corretivo Líquido Skin Perfection 4 ml", preco=60, marca=EUD, cat="maquiagem", pub=["ela"], grupo="Cor",
      opcoes=[("190Q", None), ("225Q", None)],
      d="""Corretivo líquido Skin Perfection, da Eudora Make, que disfarça olheiras, manchas e imperfeições com acabamento natural.

• Alta cobertura com textura leve
• Ilumina e uniformiza a região dos olhos
• Cores: 190Q e 225Q (subtom quente)

Como usar: aplique pequenos pontos nas áreas que deseja corrigir e esfume com esponja, pincel ou a ponta dos dedos.
Tamanho: 4 ml."""),
 dict(n="Eudora Make Forever Máscara para Sobrancelhas Incolor à Prova d'Água 4 g", preco=62.99, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Máscara para sobrancelhas incolor da linha Forever, da Eudora Make. Penteia e fixa os fios no lugar o dia todo, com efeito natural.

• Incolor: serve para todos os tons de sobrancelha
• À prova d'água
• Pode ser usada sozinha ou por cima do lápis ou da sombra

Como usar: penteie as sobrancelhas com o aplicador no sentido do crescimento dos fios e, se quiser, para cima, para o efeito "fios penteados".
Tamanho: 4 g."""),
 dict(n="Lip Oil Tangerina 3,5 ml", preco=54, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Lip oil da Quem disse, Berenice?, um óleo labial que hidrata e deixa os lábios com brilho e um toque de cor, com aroma de tangerina.

• Hidrata e cuida dos lábios
• Brilho natural, sem pesar
• Pode ser usado sozinho ou por cima do batom

Como usar: aplique sobre os lábios sempre que quiser hidratar e dar brilho.
Tamanho: 3,5 ml."""),
 dict(n="Skin.q Protetor Solar Facial Delícia FPS 70 40 ml", preco=85, marca=QDB, cat="rosto", pub=[], grupo="Opção",
      opcoes=[("Sem cor", None), ("Cor 03", None)],
      d="""Protetor solar facial Delícia FPS 70, da linha Skin.q, da Quem disse, Berenice?. Alta proteção para usar todos os dias, com textura leve e toque seco, que vai bem antes da maquiagem.

• FPS 70: alta proteção contra os raios UVA e UVB
• Textura leve, de rápida absorção
• Opções: sem cor ou com cor (cor 03), que uniformiza a pele

Como usar: aplique no rosto como último passo do cuidado da manhã e reaplique ao longo do dia, principalmente com exposição ao sol.
Tamanho: 40 ml."""),
 dict(n="Pó Facial Solto Translúcido Instamatte 10 g", preco=69.90, marca=QDB, cat="maquiagem", pub=["ela"], grupo="Cor",
      opcoes=[("Amarelê", None), ("Roselelê", None)],
      d="""Pó facial solto translúcido Instamatte, da Quem disse, Berenice?, que sela a maquiagem, controla a oleosidade e deixa a pele aveludada.

• Fixa a base e o corretivo por mais tempo
• Efeito matte, sem pesar nem marcar
• Amarelê: tom amarelado, ilumina e disfarça olheiras arroxeadas
• Roselelê: tom rosado, dá viço à pele

Como usar: com um pincel grande ou esponja, aplique sobre a maquiagem, principalmente na zona T e embaixo dos olhos.
Tamanho: 10 g."""),
 dict(n="Coffee Woman Addictive Desodorante Colônia 10 ml", preco=44.90, marca=BOT, cat="perfumaria", pub=["ela"],
      d="""Desodorante colônia feminina Coffee Woman Addictive, de O Boticário, em versão de bolso. Fragrância oriental frutal, envolvente e marcante, com o toque do café da linha Coffee.

• Tamanho de bolsa, ótimo para retocar durante o dia ou para presentear
• Família olfativa: oriental frutal

Como usar: aplique nos pontos de pulsação, como pulsos e pescoço.
Tamanho: 10 ml."""),
 dict(n="Siàge Men Pomada Modeladora Alta Fixação 90 g", preco=42.90, marca=EUD, cat="cabelos", pub=["ele"],
      d="""Pomada modeladora da linha Siàge Men, da Eudora, para modelar o penteado com alta fixação e manter os fios no lugar o dia inteiro.

• Alta fixação
• Ajuda a dar forma e textura ao cabelo

Como usar: espalhe uma pequena quantidade nas palmas das mãos e aplique nos cabelos secos ou levemente úmidos, modelando como preferir.
Tamanho: 90 g."""),
 dict(n="Necessaire Pink Niina Secrets", preco=80, marca=EUD, cat="bolsas", pub=["ela"],
      d="""Necessaire rosa da linha Niina Secrets, da Eudora. Prática e charmosa para guardar maquiagem, skincare e itens do dia a dia na bolsa ou em viagens.

• Cor rosa, no estilo Niina Secrets
• Ótima opção de presente"""),
 dict(n="Bolsa Marrom com Alça O Boticário", preco=60, marca=BOT, cat="bolsas", pub=["ela"],
      d="""Bolsa marrom com alça, de O Boticário. Uma peça prática e elegante, para levar o essencial no dia a dia.

• Cor marrom, combina com tudo
• Com alça para carregar no braço ou no ombro"""),
 dict(n="Necessaire Dourada Transparente Eudora Collection", preco=84.90, marca=EUD, cat="bolsas", pub=["ela"],
      d="""Necessaire dourada e transparente da Eudora Collection. Deixa tudo à vista e organizado: ótima para maquiagem, skincare e viagens.

• Material transparente com detalhes dourados
• Fácil de limpar
• Ótima opção de presente"""),
 dict(n="Necessaire Siàge Rosé Eudora", preco=70, marca=EUD, cat="bolsas", pub=["ela"],
      d="""Necessaire rosé da linha Siàge, da Eudora. Para guardar os produtos de cabelo, maquiagem e cuidados, em casa ou em viagens.

• Cor rosé, delicada
• Ótima opção de presente"""),
 dict(n="Cuide-se Bem Deleite Manteiga Hidratante Corporal 200 g", preco=72.90, marca=BOT, cat="corpo", pub=["ela"],
      d="""Manteiga hidratante desodorante corporal da linha Cuide-se Bem Deleite, de O Boticário. Textura cremosa e encorpada, com perfume gostoso de chocolate, que hidrata e deixa a pele macia e perfumada.

• Hidratação intensa
• Perfume gourmand de chocolate da linha Deleite

Como usar: aplique no corpo após o banho, massageando até a absorção, com atenção às áreas mais ressecadas.
Tamanho: 200 g."""),
 dict(n="Refil Creme Acetinado Hidratante Corporal 200 g", preco=99.90, marca=BOT, cat="corpo", pub=["ela"], grupo="Fragrância",
      opcoes=[("Lily", None), ("Elysée Blanc", None)],
      d="""Refil do creme acetinado hidratante desodorante corporal de O Boticário. Hidrata, deixa a pele com toque acetinado e perfumada com as fragrâncias das linhas de perfumaria.

• Lily: floral, delicado e sofisticado
• Elysée Blanc: floral, elegante e luminoso
• Refil: menos plástico, para repor o pote

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 200 g."""),
 dict(n="Kit Naturé Shampoo + Condicionador Infantil", preco=98, marca=NAT, cat="infantil_cabelos", extras=["kits"], pub=["infantil"], grupo="Opção",
      opcoes=[("Toin Oin Oin: cachos e crespos", None), ("Catavento: soltinhos e brilhantes", None)],
      d="""Kit de shampoo e condicionador infantil da linha Naturé, da Natura, com fórmulas suaves pensadas para o cabelo das crianças.

• Toin Oin Oin: para cabelos cacheados e crespos, ajuda a definir e desembaraçar os cachos
• Catavento: para cabelos soltinhos e brilhantes, deixa os fios leves e fáceis de pentear

Como usar: aplique o shampoo no cabelo molhado, massageie e enxágue. Depois, aplique o condicionador no comprimento, deixe agir por alguns instantes e enxágue.
O kit tem: 1 shampoo e 1 condicionador."""),
 dict(n="Avon Aquavibe Body Splash 1 Litro", preco=98, marca=AVON, cat="perfumaria", extras=["corpo"], pub=[], grupo="Fragrância",
      opcoes=[("Baby Smell", None), ("Lavanda", None)],
      d="""Body splash Aquavibe, da Avon, em tamanho família de 1 litro. Fragrância leve e refrescante para usar à vontade depois do banho e ao longo do dia.

• Baby Smell: cheirinho suave de bebê, aconchegante
• Lavanda: clássico, fresco e relaxante
• Embalagem de 1 litro: rende muito

Como usar: borrife no corpo após o banho e sempre que quiser se refrescar.
Tamanho: 1 litro."""),
 dict(n="Natura Tododia Creme Hidratante Corporal 400 ml", preco=95, marca=NAT, cat="corpo", pub=[], grupo="Fragrância",
      opcoes=[("Manga Rosa e Água de Coco", None), ("Acerola e Hibisco", None), ("Amora e Flor de Pêssego", None)],
      d="""Creme hidratante corporal da linha Tododia, da Natura. Hidrata a pele por muitas horas e deixa um perfume gostoso no corpo, para usar todos os dias.

• Manga Rosa e Água de Coco: frutado e tropical
• Acerola e Hibisco: frutado e vibrante
• Amora e Flor de Pêssego: frutado e delicado

Como usar: aplique no corpo após o banho, massageando até a absorção.
Tamanho: 400 ml."""),
 dict(n="O.U.i Creme Riche Hidratante Corporal 200 g", preco=156, marca=OUI, cat="corpo", pub=["ela"], grupo="Fragrância",
      opcoes=[("Scapin 245", None), ("Madeleine 862", None)],
      d="""Creme Riche, o hidratante desodorante corporal da O.U.i, maison de perfumaria inspirada em Paris. Textura rica e cremosa, que nutre a pele e deixa a fragrância por mais tempo no corpo.

• Hidratação intensa e toque macio
• Perfumado com as fragrâncias da maison
• Fragrâncias: Scapin 245 e Madeleine 862

Como usar: aplique no corpo após o banho, massageando até a absorção. Para fixar o perfume, use antes da fragrância da mesma linha.
Tamanho: 200 g."""),
 dict(n="As Meninas Superpoderosas Hidratante Labial Uma Heroína o Tempo Todo 9 g", preco=42.90, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Hidratante labial rosa da coleção As Meninas Superpoderosas, da Quem disse, Berenice?. Combate o ressecamento, suaviza a textura dos lábios e hidrata por até 24 horas, com um toque de cor rosada.

• Hidratação prolongada
• Toque de cor rosa
• Edição especial As Meninas Superpoderosas

Como usar: aplique nos lábios sempre que quiser hidratar.
Tamanho: 9 g."""),
 dict(n="Make B. Lip Chronology Night Mask Balm Labial Noturno 9 g", preco=59.90, marca=BOT, cat="maquiagem", pub=["ela"],
      d="""Balm labial noturno Lip Chronology Night Mask, da Make B., de O Boticário. Uma máscara para os lábios que age enquanto você dorme: você acorda com a boca macia, hidratada e pronta para a maquiagem.

• Tratamento noturno intensivo
• Recupera os lábios ressecados

Como usar: à noite, antes de dormir, aplique uma camada generosa nos lábios.
Tamanho: 9 g."""),
 dict(n="Niina Secrets Paleta Multifuncional Luminous Summer 7 g", preco=54.90, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Paleta multifuncional Luminous Summer, da Niina Secrets, da Eudora (cor 1). Cores pensadas para iluminar e dar cor ao rosto, com efeito de pele de verão.

• Multifuncional: use como blush, iluminador ou sombra
• Prática para levar na bolsa

Como usar: com pincel ou os dedos, aplique nas maçãs do rosto, nos pontos altos para iluminar ou nas pálpebras.
Tamanho: 7 g."""),
 dict(n="Supermate Batom Líquido Vermelho Beijo que Fica 4 ml", preco=58.90, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Batom líquido Supermate, da Quem disse, Berenice?, na cor vermelha Beijo que Fica. Acabamento matte de longa duração, que não sai com facilidade.

• Alta pigmentação
• Longa duração, não transfere com facilidade
• Acabamento matte

Como usar: contorne os lábios com o aplicador e preencha. Espere secar antes de fechar a boca.
Tamanho: 4 ml."""),
 dict(n="Batom Cremoso Rosa 250 3,8 g", preco=23.90, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Batom cremoso rosa (cor 250), da Quem disse, Berenice?. Textura macia e confortável, com cor e brilho para o dia a dia.

• Acabamento cremoso
• Confortável nos lábios

Como usar: aplique direto nos lábios, do centro para os cantos.
Tamanho: 3,8 g."""),
 dict(n="Batom Hidratante Rosa Rosax 3,8 g", preco=53, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Batom hidratante rosa Rosax, da Quem disse, Berenice?. Dá cor e cuida dos lábios ao mesmo tempo, com textura macia e confortável.

• Hidrata enquanto colore
• Cor rosa para usar todos os dias

Como usar: aplique direto nos lábios.
Tamanho: 3,8 g."""),
 dict(n="Gloss Labial Deleite Chocolatudo 4 ml", preco=50, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Gloss labial marrom Chocolatudo, da Quem disse, Berenice?, inspirado na linha Deleite. Brilho com cor marrom e cheirinho de chocolate.

• Brilho intenso com cor
• Pode ser usado sozinho ou por cima do batom

Como usar: aplique nos lábios com o aplicador.
Tamanho: 4 ml."""),
 dict(n="Gloss Labial dos Sonhos 4 ml", preco=49.90, marca=QDB, cat="maquiagem", pub=["ela"], grupo="Cor",
      opcoes=[("Cerejex", None), ("Douradex", None)],
      d="""Gloss labial da linha dos Sonhos, da Quem disse, Berenice?. Brilho de efeito espelhado com cor, confortável e sem grudar.

• Cerejex: vermelho cereja
• Douradex: dourado iluminado
• Use sozinho ou por cima do batom

Como usar: aplique nos lábios com o aplicador.
Tamanho: 4 ml."""),
 dict(n="Batom Líquido Cremoso Laranjite dos Sonhos 4 ml", preco=52.90, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Batom líquido cremoso da linha dos Sonhos, da Quem disse, Berenice?, na cor laranja Laranjite. Cor vibrante e textura confortável.

• Acabamento cremoso
• Cor laranja vibrante

Como usar: contorne os lábios com o aplicador e preencha.
Tamanho: 4 ml."""),
 dict(n="Instamatte Batom Líquido Roxo Uvali 4 ml", preco=49.90, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Batom líquido Instamatte, da Quem disse, Berenice?, na cor roxa Uvali. Acabamento supermatte, alta pigmentação e textura fininha e confortável.

• Até 6 horas de duração
• Alta pigmentação
• Vegano

Como usar: contorne os lábios com o aplicador e preencha. Espere secar.
Tamanho: 4 ml."""),
 dict(n="Super Tint Rosadotint", preco=76.90, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Super Tint Rosadotint, da Quem disse, Berenice?, na cor rosa. Tint de longa duração que dá um efeito natural de lábios coradinhos.

• Efeito natural e duradouro
• Cor rosa

Como usar: aplique nos lábios e espalhe com o dedo para um efeito mais leve, ou em camadas para mais cor."""),
 dict(n="Máscara para Cílios e Sobrancelhas Lavanda Toda Colorida 10 g", preco=59.90, marca=QDB, cat="maquiagem", pub=["ela"],
      d="""Máscara colorida da linha Toda Colorida, da Quem disse, Berenice?, na cor lavanda. Para cílios e sobrancelhas, para uma maquiagem com mais expressão e cor.

• Cor lavanda
• Pode ser usada nos cílios e nas sobrancelhas

Como usar: aplique dos fios da raiz para as pontas, em zigue-zague.
Tamanho: 10 g."""),
 dict(n="Eudora Make Gloss Labial Micro Injection Fúcsia 5,2 ml", preco=69.90, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Gloss labial Micro Injection, da Eudora Make, na cor fúcsia. Brilho intenso com efeito de lábios mais volumosos.

• Efeito volume
• Brilho intenso com cor

Como usar: aplique nos lábios com o aplicador, sozinho ou por cima do batom.
Tamanho: 5,2 ml."""),
 dict(n="Eudora Matte Supreme Batom Líquido 4 ml", preco=59.90, marca=EUD, cat="maquiagem", pub=["ela"], grupo="Cor",
      opcoes=[("Fúcsia Valioso", None), ("Rosa Nude Delicado", None)],
      d="""Batom líquido Matte Supreme, da Eudora. Acabamento matte de alta pigmentação e longa duração, com conforto nos lábios.

• Fúcsia Valioso: rosa intenso e vibrante
• Rosa Nude Delicado: nude rosado para o dia a dia

Como usar: contorne os lábios com o aplicador e preencha. Espere secar.
Tamanho: 4 ml."""),
 dict(n="Eudora Glam Blush em Pó Peach Bellini 5 g", preco=74.90, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Blush em pó Eudora Glam, na cor pêssego Peach Bellini. Cor saudável e iluminada para as maçãs do rosto.

• Cor pêssego, que valoriza todos os tons de pele
• Textura fina, fácil de esfumar

Como usar: com um pincel, aplique nas maçãs do rosto e esfume em direção às têmporas.
Tamanho: 5 g."""),
 dict(n="Eudora Glam Amulips Case para Batom Rosa Glamour", preco=68, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Case customizável Rosa Glamour, da linha Eudora Glam Amulips. Uma capinha para personalizar e proteger o seu batom Amulips: rosa com detalhes dourados, inspirada no clássico animal print.

• Exclusiva para o refil do batom Amulips
• Combina com as outras cases da linha
• Ótima opção de presente

Como usar: encaixe a base do refil na base da case, tire a tampa transparente do refil e coloque a case."""),
 dict(n="Niina Secrets Gloss Crystal Cream Turmalina 7 ml", preco=59.90, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Gloss Crystal Cream, da Niina Secrets, da Eudora, na cor Turmalina. Brilho cremoso com cor, confortável nos lábios.

• Textura cremosa, sem grudar
• Brilho com cor

Como usar: aplique nos lábios com o aplicador.
Tamanho: 7 ml."""),
 dict(n="Eudora Make O Diabo Veste Prada Batom Líquido Cremoso Fashion Icon Caramel 4 ml", preco=47.90, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Batom líquido cremoso da coleção O Diabo Veste Prada, da Eudora Make, na cor Fashion Icon Caramel. Um nude caramelo elegante, com textura confortável.

• Edição especial O Diabo Veste Prada
• Acabamento cremoso

Como usar: contorne os lábios com o aplicador e preencha.
Tamanho: 4 ml."""),
 dict(n="Eudora Duo Clinical Batom Líquido Micropigmentação Magenta Enigmático 3,5 g", preco=65.90, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Batom líquido Duo Clinical Micropigmentação, da Eudora, na cor Magenta Enigmático. Efeito de lábios pigmentados de longa duração, com cuidado para a boca.

• Alta pigmentação e longa duração
• Cor magenta intensa

Como usar: contorne os lábios com o aplicador e preencha.
Tamanho: 3,5 g."""),
 dict(n="Avon Care Face Gel de Limpeza Facial 6 em 1 120 g", preco=33, marca=AVON, cat="rosto", pub=[],
      d="""Gel de limpeza facial 6 em 1, da linha Avon Care Face, com vitamina E. Remove impurezas e oleosidade e deixa a pele limpa e fresquinha, para todos os tipos de pele.

• Com vitamina E
• Para todos os tipos de pele

Como usar: de manhã e à noite, aplique no rosto molhado, massageie e enxágue.
Tamanho: 120 g."""),
 dict(n="Nativa SPA Refil Loção Corporal", preco=95, marca=BOT, cat="corpo", pub=["ela"], grupo="Fragrância",
      opcoes=[("Cereja Rouge: loção aveludada 350 ml", None), ("Ameixa: loção nutritiva 400 ml", None)],
      d="""Refil da loção desodorante corporal Nativa SPA, de O Boticário. Hidrata, perfuma e deixa a pele macia, com menos plástico que a embalagem comum.

• Cereja Rouge: loção aveludada com óleo de quinoa e extrato de cereja, fragrância oriental frutal (350 ml)
• Ameixa: loção nutritiva, um clássico da linha (400 ml)

Como usar: coloque no frasco da loção ou use direto, aplicando no corpo após o banho."""),
 dict(n="Eudora Neo Dermo Purific Collection Esfoliante Facial 75 g", preco=49.90, marca=EUD, cat="rosto", pub=[],
      d="""Esfoliante facial Purific Collection, da linha Neo Dermo, da Eudora. Com micropartículas de coco, remove as células mortas e deixa a pele mais lisa, limpa e uniforme.

• Esfoliação com partículas de coco
• Com vitamina B5 (pantenol), que hidrata

Como usar: 2 a 3 vezes por semana, aplique no rosto molhado com movimentos circulares, evitando a área dos olhos, e enxágue.
Tamanho: 75 g."""),
 dict(n="Boti.Sun Acqua Fluido Protetor Solar Facial Antioleosidade FPS 30 40 ml", preco=76.90, marca=BOT, cat="rosto", pub=[],
      d="""Protetor solar facial Boti.Sun Acqua Fluido FPS 30, de O Boticário, para pele mista e oleosa. Textura ultraleve e toque seco, reduz a oleosidade sem obstruir os poros.

• Resistente à água e ao suor
• Toque seco, ótimo antes da maquiagem

Como usar: aplique no rosto todas as manhãs e reaplique ao longo do dia.
Tamanho: 40 ml."""),
 dict(n="Niina Secrets Primer Hidra Glow 16 ml", preco=82.90, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Primer Hidra Glow, da Niina Secrets, da Eudora. Prepara a pele para a maquiagem, hidrata e dá um efeito iluminado natural, sem aspecto oleoso.

• Com óleo de rosa negra, ácido hialurônico e vitaminas
• Suaviza linhas finas e uniformiza a textura da pele
• Para todos os tipos e tons de pele

Como usar: aplique no rosto antes da base ou sozinho, para um efeito glow.
Tamanho: 16 ml."""),
 dict(n="Make B. Batom Rosa Ai Que Loucura by Narcisa 3,6 g", preco=59.90, marca=BOT, cat="maquiagem", pub=["ela"],
      d="""Batom rosa Ai Que Loucura, da coleção Make B. by Narcisa, de O Boticário. Uma cor rosa alegre, cheia de personalidade.

• Edição especial by Narcisa
• Alta pigmentação

Como usar: aplique direto nos lábios.
Tamanho: 3,6 g."""),
 dict(n="Eudora Make Lápis para Sobrancelhas Turbo Marrom Médio 1,1 g", preco=39.90, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Lápis para sobrancelhas Turbo, da Eudora Make, na cor marrom médio. Preenche falhas e define o desenho da sobrancelha com efeito natural.

• Cor marrom médio
• Efeito natural de fios

Como usar: com traços leves, preencha as falhas no sentido do crescimento dos fios.
Tamanho: 1,1 g."""),
 dict(n="Cuide-se Bem Deleite Sabonete em Barra 4 x 80 g", preco=38.90, marca=BOT, cat="corpo", pub=[],
      d="""Sabonete em barra da linha Cuide-se Bem Deleite, de O Boticário, com perfume gostoso de chocolate. Limpa a pele com suavidade e deixa o banho mais cheiroso.

• Perfume gourmand de chocolate
• Caixa com 4 sabonetes

Como usar: faça espuma com água e aplique no corpo durante o banho.
O kit tem: 4 sabonetes de 80 g."""),
 dict(n="Eudora Neo Dermo Creme Hidratante Facial 50 g", preco=60, marca=EUD, cat="rosto", pub=[], grupo="Opção",
      opcoes=[("Multi Effect 5 em 1", None), ("Hidra Mineral Fortalecedor", None)],
      d="""Creme hidratante facial da linha Neo Dermo, da Eudora, com tecnologia dermatológica para o cuidado diário da pele.

• Multi Effect 5 em 1: creme noturno para todos os tipos de pele, ajuda a reduzir rugas e linhas de expressão e estimula a renovação celular
• Hidra Mineral Fortalecedor: fortalece, equilibra e hidrata a pele

Como usar: aplique uma pequena quantidade no rosto e no pescoço limpos, massageando até a absorção.
Tamanho: 50 g."""),
 dict(n="Eudora Instance Cereja e Amêndoas Sabonete Vegetal 4 x 80 g", preco=40, marca=EUD, cat="corpo", pub=[],
      d="""Sabonete vegetal em barra Instance Cereja e Amêndoas, da Eudora. Fórmula vegana com perfume floral oriental adocicado, que une a suculência da cereja com a cremosidade das amêndoas.

• Fórmula vegetal e vegana
• Caixa com 4 sabonetes

Como usar: faça espuma com água e aplique no corpo durante o banho.
O kit tem: 4 sabonetes de 80 g."""),
 dict(n="Friends Gel Hidratante Facial Better Mood 80 g", preco=84.90, marca=QDB, cat="rosto", pub=[],
      d="""Gel hidratante facial "This Really Does Put Me in a Better Mood", da coleção Friends, da Quem disse, Berenice?. Textura leve em gel, de rápida absorção, que não obstrui os poros e hidrata por até 48 horas.

• Vem numa latinha ilustrada com o apartamento da Mônica
• Vegano e cruelty free

Como usar: aplique no rosto limpo, de manhã e à noite.
Tamanho: 80 g."""),
 dict(n="Make B. Red Boost Batom Líquido Matte Vermelho 5 ml", preco=69.90, marca=BOT, cat="maquiagem", pub=["ela"],
      d="""Batom líquido matte Red Boost, da Make B., de O Boticário. Um vermelho intenso, de alta pigmentação e longa duração.

• Acabamento matte
• Vermelho intenso e marcante

Como usar: contorne os lábios com o aplicador e preencha. Espere secar.
Tamanho: 5 ml."""),
 dict(n="Lápis Batom Instalip Mate Vinho Intenso", preco=23.90, marca=None, cat="maquiagem", pub=["ela"],
      d="""Lápis batom Instalip mate, na cor Vinho Intenso. Prático: contorna e preenche os lábios com um só produto, com acabamento matte.

• Cor vinho intensa
• Acabamento matte

Como usar: contorne os lábios e depois preencha com o próprio lápis."""),
 dict(n="Make B. Scandal Lashes Máscara de Cílios 10 g", preco=99.90, marca=BOT, cat="maquiagem", pub=["ela"],
      d="""Máscara de cílios Scandal Lashes, da Make B., de O Boticário. Volume e alongamento na hora, com hidratação para os fios.

• Aplicador em formato de ampulheta, que pega até os cílios mais curtos
• Alta pigmentação e longa duração
• Cruelty free

Como usar: aplique da raiz para as pontas, em zigue-zague. Repita para mais volume.
Tamanho: 10 g."""),
 dict(n="Eudora Soul Turbo 7.0 Máscara de Cílios 10 g", preco=54.90, marca=EUD, cat="maquiagem", pub=["ela"],
      d="""Máscara de cílios Soul Turbo 7.0, da Eudora: 7 benefícios em um só produto. Dá volume, alonga, curva e define os cílios, sem empelotar.

• Curvatura extrema e alongamento
• Até 11 horas de duração
• Com pantenol, vegana e cruelty free

Como usar: aplique da raiz para as pontas, em zigue-zague. Repita para mais volume.
Tamanho: 10 g."""),
]
