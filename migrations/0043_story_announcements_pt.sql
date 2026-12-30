-- Everyday Stories, pt: every part now says what comes: what the story is about, who tells it again, the questions.
-- Only stories that still begin their parts as published are changed; one that a school has edited stays as it is.
UPDATE texts SET body = 'Esta é uma história sobre a Lena e um menino com uma velha bicicleta vermelha.
' || replace(replace(body, '

Eu tenho a bicicleta velha do meu avô.', '

Agora a mesma história, contada pelo Leo.
Eu tenho a bicicleta velha do meu avô.'), '

A Lena tem um restaurante?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
A Lena tem um restaurante?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '1. A velha bicicleta vermelha'
  AND substr(body, 1, 43) = 'A Lena tem uma pequena loja de bicicletas.
' AND instr(body, '

Eu tenho a bicicleta velha do meu avô.') AND instr(body, '

A Lena tem um restaurante?');
UPDATE texts SET body = 'Aqui vai uma história sobre o Omar, que dirige um ônibus em uma cidade grande.
' || replace(replace(body, '

Hoje é o meu primeiro dia no meu trabalho novo.', '

Agora a mesma história, contada pelo homem de terno novo.
Hoje é o meu primeiro dia no meu trabalho novo.'), '

O Omar dirige um carro ou um ônibus?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O Omar dirige um carro ou um ônibus?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '2. A lancheira no ônibus'
  AND substr(body, 1, 46) = 'O Omar dirige um ônibus em uma cidade grande.
' AND instr(body, '

Hoje é o meu primeiro dia no meu trabalho novo.') AND instr(body, '

O Omar dirige um carro ou um ônibus?');
UPDATE texts SET body = 'Esta é uma história sobre a Mei, uma enfermeira que ouve música à noite.
' || replace(replace(body, '

Eu gosto de piano, mas uma parte da minha música é muito difícil.', '

Agora a mesma história, contada pela Nora.
Eu gosto de piano, mas uma parte da minha música é muito difícil.'), '

A Mei é professora ou enfermeira?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
A Mei é professora ou enfermeira?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '3. Música à noite'
  AND substr(body, 1, 56) = 'A Mei é enfermeira, e começa a trabalhar de manhã cedo.
' AND instr(body, '

Eu gosto de piano, mas uma parte da minha música é muito difícil.') AND instr(body, '

A Mei é professora ou enfermeira?');
UPDATE texts SET body = 'Esta história é sobre o Diego e a Luz, que fazem sopa para a mãe.
' || replace(replace(body, '

Minha mãe está doente, e meu pai quer cozinhar para ela.', '

Agora a mesma história, contada pela Luz.
Minha mãe está doente, e meu pai quer cozinhar para ela.'), '

A mãe está bem ou doente hoje?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
A mãe está bem ou doente hoje?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '4. Sal demais'
  AND substr(body, 1, 24) = 'A mãe está doente hoje.
' AND instr(body, '

Minha mãe está doente, e meu pai quer cozinhar para ela.') AND instr(body, '

A mãe está bem ou doente hoje?');
UPDATE texts SET body = 'Aqui vai uma história sobre a Grace, seu celular novo e seu neto Daniel.
' || replace(replace(body, '

Eu sou estudante, e ligo para minha avó todo domingo às sete.', '

Agora a mesma história, contada pelo Daniel.
Eu sou estudante, e ligo para minha avó todo domingo às sete.'), '

Onde o Daniel estuda?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde o Daniel estuda?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '5. O celular novo da vovó'
  AND substr(body, 1, 24) = 'A Grace mora no Quênia.
' AND instr(body, '

Eu sou estudante, e ligo para minha avó todo domingo às sete.') AND instr(body, '

Onde o Daniel estuda?');
UPDATE texts SET body = 'Esta história é sobre um menino chamado Yusuf e seu livro da biblioteca.
' || replace(replace(body, '

Meu filho Yusuf gosta de ler, mas não gosta de arrumar as coisas.', '

Agora a mesma história, contada pela mãe do Yusuf.
Meu filho Yusuf gosta de ler, mas não gosta de arrumar as coisas.'), '

Quantos anos o Yusuf tem?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Quantos anos o Yusuf tem?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '6. O livro embaixo da cama'
  AND substr(body, 1, 53) = 'O Yusuf tem nove anos, e tem um livro da biblioteca.
' AND instr(body, '

Meu filho Yusuf gosta de ler, mas não gosta de arrumar as coisas.') AND instr(body, '

Quantos anos o Yusuf tem?');
UPDATE texts SET body = 'Esta é uma história sobre a Hana, que vende guarda-chuvas em um mercado.
' || replace(replace(body, '

Eu vendo joias ao lado da Hana no mercado.', '

Agora a mesma história, contada pela mulher ao lado da Hana.
Eu vendo joias ao lado da Hana no mercado.'), '

O que a Hana vende no mercado?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que a Hana vende no mercado?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '7. Guarda-chuvas no sol'
  AND substr(body, 1, 42) = 'A Hana vende guarda-chuvas em um mercado.
' AND instr(body, '

Eu vendo joias ao lado da Hana no mercado.') AND instr(body, '

O que a Hana vende no mercado?');
UPDATE texts SET body = 'Aqui vai uma história sobre o Peter, que trabalha à noite em um pequeno hotel.
' || replace(replace(body, '

Estou de férias, e meu avião está muito atrasado.', '

Agora a mesma história, contada pelo hóspede do hotel.
Estou de férias, e meu avião está muito atrasado.'), '

Onde o Peter trabalha à noite?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde o Peter trabalha à noite?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '8. Quarto doze'
  AND substr(body, 1, 58) = 'O Peter trabalha à noite na recepção de um pequeno hotel.
' AND instr(body, '

Estou de férias, e meu avião está muito atrasado.') AND instr(body, '

Onde o Peter trabalha à noite?');
UPDATE texts SET body = 'Esta história é sobre a Anika e a planta verde ao lado da sua mesa.
' || replace(replace(body, '

Minha mesa fica ao lado da mesa da Anika.', '

Agora a mesma história, contada por um colega da Anika.
Minha mesa fica ao lado da mesa da Anika.'), '

Onde a Anika trabalha?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde a Anika trabalha?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '9. A planta verde'
  AND substr(body, 1, 58) = 'A Anika trabalha em um escritório com números o dia todo.
' AND instr(body, '

Minha mesa fica ao lado da mesa da Anika.') AND instr(body, '

Onde a Anika trabalha?');
UPDATE texts SET body = 'Esta é uma história sobre o Tariq, um homem forte que vai ao dentista.
' || replace(replace(body, '

Hoje estou no dentista com meu pai.', '

Agora a mesma história, contada pela menina.
Hoje estou no dentista com meu pai.'), '

O que o Tariq faz no trabalho?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que o Tariq faz no trabalho?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '10. A corajosa'
  AND substr(body, 1, 50) = 'O Tariq constrói casas, e é muito grande e forte.
' AND instr(body, '

Hoje estou no dentista com meu pai.') AND instr(body, '

O que o Tariq faz no trabalho?');
UPDATE texts SET body = 'Aqui vai uma história sobre a Elena, uma padeira com um grande problema.
' || replace(replace(body, '

Meu bebê não dorme muito à noite.', '

Agora a mesma história, contada pela senhora Pappas, a vizinha.
Meu bebê não dorme muito à noite.'), '

Qual é o trabalho da Elena?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Qual é o trabalho da Elena?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '11. Pão às seis'
  AND substr(body, 1, 41) = 'A Elena é padeira em uma cidade pequena.
' AND instr(body, '

Meu bebê não dorme muito à noite.') AND instr(body, '

Qual é o trabalho da Elena?');
UPDATE texts SET body = 'Esta é uma história sobre o Nils, um velho marinheiro que adora pescar.
' || replace(replace(body, '

Meu avô gosta de comprar aparelhos eletrônicos.', '

Agora a mesma história, contada pela Liv.
Meu avô gosta de comprar aparelhos eletrônicos.'), '

O que o Nils adora?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que o Nils adora?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '12. O peixe grande'
  AND substr(body, 1, 59) = 'O Nils é um velho marinheiro, e agora ele tem muito tempo.
' AND instr(body, '

Meu avô gosta de comprar aparelhos eletrônicos.') AND instr(body, '

O que o Nils adora?');
UPDATE texts SET body = 'Esta história é sobre a Amara e seu primeiro dia em um restaurante novo.
' || replace(replace(body, '

Eu almoço aqui toda semana, e sempre peço a mesma salada.', '

Agora a mesma história, contada pelo homem da mesa cinco.
Eu almoço aqui toda semana, e sempre peço a mesma salada.'), '

Onde a Amara trabalha?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde a Amara trabalha?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '13. Mesa cinco'
  AND substr(body, 1, 55) = 'Hoje é o primeiro dia da Amara em um restaurante novo.
' AND instr(body, '

Eu almoço aqui toda semana, e sempre peço a mesma salada.') AND instr(body, '

Onde a Amara trabalha?');
UPDATE texts SET body = 'Aqui vai uma história sobre o Luca, que leva um pacote para as colinas.
' || replace(replace(body, '

Eu ando de bicicleta para cima e para baixo nessa estrada todos os dias.', '

Agora a mesma história, contada pela menina da bicicleta.
Eu ando de bicicleta para cima e para baixo nessa estrada todos os dias.'), '

Qual é o trabalho do Luca?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Qual é o trabalho do Luca?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '14. O mapa de papel'
  AND substr(body, 1, 67) = 'O Luca dirige um pequeno caminhão, e leva pacotes para as pessoas.
' AND instr(body, '

Eu ando de bicicleta para cima e para baixo nessa estrada todos os dias.') AND instr(body, '

Qual é o trabalho do Luca?');
UPDATE texts SET body = 'Esta história é sobre a Ines, uma estudante, e sua mala muito pesada.
' || replace(replace(body, '

Eu gosto muito de fazer exercício.', '

Agora a mesma história, contada pelo Marco.
Eu gosto muito de fazer exercício.'), '

Para onde a Ines está se mudando?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Para onde a Ines está se mudando?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '15. A mala pesada'
  AND substr(body, 1, 64) = 'A Ines é estudante, e está se mudando para um apartamento novo.
' AND instr(body, '

Eu gosto muito de fazer exercício.') AND instr(body, '

Para onde a Ines está se mudando?');
UPDATE texts SET body = 'Esta é uma história sobre o Kofi e o lugar dele em um trem.
' || replace(replace(body, '

Estou indo para casa ver minha família.', '

Agora a mesma história, contada pela mulher que estava no lugar.
Estou indo para casa ver minha família.'), '

Onde o Kofi tem que estar hoje?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde o Kofi tem que estar hoje?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '16. Um lugar, duas passagens'
  AND substr(body, 1, 63) = 'O Kofi vende celulares, e hoje ele tem uma reunião importante.
' AND instr(body, '

Estou indo para casa ver minha família.') AND instr(body, '

Onde o Kofi tem que estar hoje?');
UPDATE texts SET body = 'Aqui vai uma história sobre a Rosa e o dever de matemática da filha dela.
' || replace(replace(body, '

Minha mãe quer me ajudar, mas ela fica frustrada.', '

Agora a mesma história, contada pela Lupe.
Minha mãe quer me ajudar, mas ela fica frustrada.'), '

Onde a Rosa trabalha?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde a Rosa trabalha?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '17. Matemática na mesa da cozinha'
  AND substr(body, 1, 67) = 'A Rosa trabalha em uma fábrica que faz teclados para computadores.
' AND instr(body, '

Minha mãe quer me ajudar, mas ela fica frustrada.') AND instr(body, '

Onde a Rosa trabalha?');
UPDATE texts SET body = 'Esta história é sobre o Ivan, que tem tomates demais.
' || replace(replace(body, '

Eu gosto do meu vizinho Ivan, mas não consigo comer mais tomates.', '

Agora a mesma história, contada por uma vizinha do Ivan.
Eu gosto do meu vizinho Ivan, mas não consigo comer mais tomates.'), '

O que o Ivan tem atrás da casa?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que o Ivan tem atrás da casa?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '18. Tomates demais'
  AND substr(body, 1, 49) = 'O Ivan tem um pequeno jardim atrás da casa dele.
' AND instr(body, '

Eu gosto do meu vizinho Ivan, mas não consigo comer mais tomates.') AND instr(body, '

O que o Ivan tem atrás da casa?');
UPDATE texts SET body = 'Aqui vai uma história sobre o Farid, a Mona e a janela do escritório.
' || replace(replace(body, '

Eu trabalho perto do Farid e da Mona, e tenho um problema.', '

Agora a mesma história, contada por alguém que trabalha com eles.
Eu trabalho perto do Farid e da Mona, e tenho um problema.'), '

Onde o Farid e a Mona trabalham?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde o Farid e a Mona trabalham?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '19. Aberta ou fechada'
  AND substr(body, 1, 48) = 'O Farid e a Mona trabalham no mesmo escritório.
' AND instr(body, '

Eu trabalho perto do Farid e da Mona, e tenho um problema.') AND instr(body, '

Onde o Farid e a Mona trabalham?');
UPDATE texts SET body = 'Esta é uma história sobre o Arthur, que não encontra os óculos.
' || replace(replace(body, '

Meu marido perde os óculos todos os dias.', '

Agora a mesma história, contada pela June, a esposa do Arthur.
Meu marido perde os óculos todos os dias.'), '

Quantos anos o Arthur tem?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Quantos anos o Arthur tem?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '20. Os óculos do Arthur'
  AND substr(body, 1, 56) = 'O Arthur tem setenta e cinco anos, e não trabalha mais.
' AND instr(body, '

Meu marido perde os óculos todos os dias.') AND instr(body, '

Quantos anos o Arthur tem?');
UPDATE texts SET body = 'Esta é uma história sobre a Nadia, um bolo de aniversário e uma amiga do trabalho.
' || replace(replace(body, '

Minha amiga Nadia se lembra de todos os aniversários no consultório.', '

Agora a mesma história, contada pela Maya, a amiga da Nadia.
Minha amiga Nadia se lembra de todos os aniversários no consultório.'), '

Onde a Nadia trabalhava?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde a Nadia trabalhava?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '21. Um dia antes'
  AND substr(body, 1, 67) = 'A Nadia trabalhava para um dentista em um consultório movimentado.
' AND instr(body, '

Minha amiga Nadia se lembra de todos os aniversários no consultório.') AND instr(body, '

Onde a Nadia trabalhava?');
UPDATE texts SET body = 'Esta é uma história sobre o Samuel, um professor novo, e sua primeira manhã na escola.
' || replace(replace(body, '

Nós queríamos pregar uma peça no professor novo.', '

Agora a mesma história, contada pela Mary, uma aluna da turma.
Nós queríamos pregar uma peça no professor novo.'), '

Quem era o Samuel?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Quem era o Samuel?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '22. O professor novo'
  AND substr(body, 1, 76) = 'O Samuel era um professor novo de ciências em uma pequena escola da cidade.
' AND instr(body, '

Nós queríamos pregar uma peça no professor novo.') AND instr(body, '

Quem era o Samuel?');
UPDATE texts SET body = 'Aqui vai uma história sobre a Marta, que encontra uma carta antiga embaixo da cama.
' || replace(replace(body, '

Minha irmã escrevia histórias todas as noites.', '

Agora a mesma história, contada por alguém da família da Marta.
Minha irmã escrevia histórias todas as noites.'), '

Onde a Marta trabalhava?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde a Marta trabalhava?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '23. Uma carta para mim mesma'
  AND substr(body, 1, 59) = 'A Marta trabalhava no escritório de uma empresa de ônibus.
' AND instr(body, '

Minha irmã escrevia histórias todas as noites.') AND instr(body, '

Onde a Marta trabalhava?');
UPDATE texts SET body = 'Esta é uma história sobre o Ali, um taxista, e o caminho para uma festa.
' || replace(replace(body, '

Meu filho nunca se atrasa, então eu estava preocupada.', '

Agora a mesma história, contada pela mãe do Ali.
Meu filho nunca se atrasa, então eu estava preocupada.'), '

Quem ia estar na festa?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Quem ia estar na festa?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '24. O pneu furado'
  AND substr(body, 1, 67) = 'O Ali dirigia um táxi na cidade, mas hoje era o dia de folga dele.
' AND instr(body, '

Meu filho nunca se atrasa, então eu estava preocupada.') AND instr(body, '

Quem ia estar na festa?');
UPDATE texts SET body = 'Aqui vai uma história sobre a Priya, que quer aprender a nadar.
' || replace(replace(body, '

Eu tenho doze anos, e dou aulas de natação com minha tia.', '

Agora a mesma história, contada pela treinadora, uma menina de doze anos.
Eu tenho doze anos, e dou aulas de natação com minha tia.'), '

Onde a Priya trabalhava?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde a Priya trabalhava?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '25. Na água'
  AND substr(body, 1, 77) = 'A Priya era gerente de uma pequena loja de roupas em uma cidade movimentada.
' AND instr(body, '

Eu tenho doze anos, e dou aulas de natação com minha tia.') AND instr(body, '

Onde a Priya trabalhava?');
UPDATE texts SET body = 'Esta é uma história sobre o Jonas e sua máquina de lavar quebrada.
' || replace(replace(body, '

Meu irmão normalmente tem boas ideias, mas não no fim de semana passado.', '

Agora a mesma história, contada pela irmã do Jonas.
Meu irmão normalmente tem boas ideias, mas não no fim de semana passado.'), '

O que parou num sábado?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que parou num sábado?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '26. A máquina de lavar'
  AND substr(body, 1, 74) = 'Num sábado, a máquina de lavar do Jonas parou com todas as roupas dentro.
' AND instr(body, '

Meu irmão normalmente tem boas ideias, mas não no fim de semana passado.') AND instr(body, '

O que parou num sábado?');
UPDATE texts SET body = 'Aqui vai uma história sobre o Chen, um guarda noturno que ouve um barulho estranho.
' || replace(replace(body, '

Eu acordei cedo e encontrei uma cama vazia no meu quintal.', '

Agora a mesma história, contada pelo fazendeiro vizinho.
Eu acordei cedo e encontrei uma cama vazia no meu quintal.'), '

Onde o Chen trabalhava?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde o Chen trabalhava?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '27. O barulho à noite'
  AND substr(body, 1, 58) = 'O Chen era guarda noturno em um grande mercado de comida.
' AND instr(body, '

Eu acordei cedo e encontrei uma cama vazia no meu quintal.') AND instr(body, '

Onde o Chen trabalhava?');
UPDATE texts SET body = 'Esta é uma história sobre a Fatima, seus filhos e uma caixa na porta.
' || replace(replace(body, '

Nossa vizinha chegou tarde em casa, e nós levamos a caixa para ela.', '

Agora a mesma história, contada por um dos meninos da Fatima.
Nossa vizinha chegou tarde em casa, e nós levamos a caixa para ela.'), '

Com quem a Fatima morava?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Com quem a Fatima morava?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '28. A caixa que falava'
  AND substr(body, 1, 50) = 'A Fatima morava com os dois filhos e a bebê dela.
' AND instr(body, '

Nossa vizinha chegou tarde em casa, e nós levamos a caixa para ela.') AND instr(body, '

Com quem a Fatima morava?');
UPDATE texts SET body = 'Aqui vai uma história sobre o Walter, que quer participar de uma corrida na cidade.
' || replace(replace(body, '

Meu marido nunca escuta nem a mim nem ao médico.', '

Agora a mesma história, contada pela esposa do Walter.
Meu marido nunca escuta nem a mim nem ao médico.'), '

Quem era o Walter?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Quem era o Walter?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '29. O último lugar'
  AND substr(body, 1, 67) = 'O Walter era um carteiro aposentado, e tinha sessenta e três anos.
' AND instr(body, '

Meu marido nunca escuta nem a mim nem ao médico.') AND instr(body, '

Quem era o Walter?');
UPDATE texts SET body = 'Esta é uma história sobre a Sofia e a velha cadeira verde do pai dela.
' || replace(replace(body, '

Eu sou uma mulher que compra e vende coisas velhas.', '

Agora a mesma história, contada pela mulher que comprou a cadeira.
Eu sou uma mulher que compra e vende coisas velhas.'), '

O que a Sofia fazia no trabalho?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que a Sofia fazia no trabalho?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '30. A cadeira verde'
  AND substr(body, 1, 67) = 'A Sofia cortava cabelo em um pequeno salão em uma rua movimentada.
' AND instr(body, '

Eu sou uma mulher que compra e vende coisas velhas.') AND instr(body, '

O que a Sofia fazia no trabalho?');
UPDATE texts SET body = 'Aqui vai uma história sobre Kwame, que tem um sítio e está esperando a chuva.
' || replace(replace(body, '

Meu neto adora o rádio dele.', '

Agora a mesma história, contada pela avó de Kwame.
Meu neto adora o rádio dele.'), '

O que o rádio disse na segunda-feira?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que o rádio disse na segunda-feira?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '31. Amanhã vai chover'
  AND substr(body, 1, 59) = 'Kwame tinha um sítio pequeno e um saco grande de sementes.
' AND instr(body, '

Meu neto adora o rádio dele.') AND instr(body, '

O que o rádio disse na segunda-feira?');
UPDATE texts SET body = 'Esta é uma história sobre Dina e um homem muito cansado que entra na loja.
' || replace(replace(body, '

Não vou esquecer a semana passada.', '

Agora a mesma história, contada pelo homem da tosse.
Não vou esquecer a semana passada.'), '

Quem trabalhava na loja de remédios?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Quem trabalhava na loja de remédios?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '32. Leia o rótulo'
  AND substr(body, 1, 57) = 'Dina trabalhava em uma loja pequena que vendia remédios.
' AND instr(body, '

Não vou esquecer a semana passada.') AND instr(body, '

Quem trabalhava na loja de remédios?');
UPDATE texts SET body = 'Aqui vai uma história sobre Leila, seu primeiro trabalho e seu primeiro salário.
' || replace(replace(body, '

Minha filha tem o primeiro trabalho dela.', '

Agora a mesma história, contada pelo pai de Leila.
Minha filha tem o primeiro trabalho dela.'), '

O que Leila começou no mês passado?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que Leila começou no mês passado?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '33. O primeiro salário'
  AND substr(body, 1, 76) = 'Leila começou seu primeiro trabalho em um escritório grande no mês passado.
' AND instr(body, '

Minha filha tem o primeiro trabalho dela.') AND instr(body, '

O que Leila começou no mês passado?');
UPDATE texts SET body = 'Esta é uma história sobre um menino chamado Pablo e seu dente mole.
' || replace(replace(body, '

Meu irmãozinho perdeu um dente hoje, ou quase perdeu.', '

Agora a mesma história, contada pela irmã mais velha de Pablo.
Meu irmãozinho perdeu um dente hoje, ou quase perdeu.'), '

Quantos anos Pablo tinha?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Quantos anos Pablo tinha?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '34. O dente perdido'
  AND substr(body, 1, 50) = 'Pablo tinha seis anos e estava com um dente mole.
' AND instr(body, '

Meu irmãozinho perdeu um dente hoje, ou quase perdeu.') AND instr(body, '

Quantos anos Pablo tinha?');
UPDATE texts SET body = 'Aqui vai uma história sobre Hassan, que ajuda uma família a se mudar.
' || replace(replace(body, '

Na semana passada, nós nos mudamos para um apartamento novo, e nunca vou esquecer.', '

Agora a mesma história, contada pela mãe da família.
Na semana passada, nós nos mudamos para um apartamento novo, e nunca vou esquecer.'), '

Qual era o trabalho de Hassan?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Qual era o trabalho de Hassan?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '35. A caixa número nove'
  AND substr(body, 1, 58) = 'Hassan tinha um trabalho: ajudar pessoas a mudar de casa.
' AND instr(body, '

Na semana passada, nós nos mudamos para um apartamento novo, e nunca vou esquecer.') AND instr(body, '

Qual era o trabalho de Hassan?');
UPDATE texts SET body = 'Esta é uma história sobre Olga e um senhor que ela vê toda manhã.
' || replace(replace(body, '

Eu moro nesta rua há trinta anos.', '

Agora a mesma história, contada pelo senhor do cachorro.
Eu moro nesta rua há trinta anos.'), '

Quem tirava fotos da rua?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Quem tirava fotos da rua?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '36. A mesma rua'
  AND substr(body, 1, 56) = 'Olga viajava muito e tirava fotos para o trabalho dela.
' AND instr(body, '

Eu moro nesta rua há trinta anos.') AND instr(body, '

Quem tirava fotos da rua?');
UPDATE texts SET body = 'Aqui vai uma história sobre Raj e a comida que ele leva para o escritório.
' || replace(replace(body, '

Raj é o pior mentiroso do nosso escritório.', '

Agora a mesma história, contada por alguém que trabalha com Raj.
Raj é o pior mentiroso do nosso escritório.'), '

O que as pessoas levaram para o escritório na sexta-feira?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que as pessoas levaram para o escritório na sexta-feira?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '37. O almoço no escritório'
  AND substr(body, 1, 69) = 'Na sexta-feira, todo mundo no escritório levou comida para o almoço.
' AND instr(body, '

Raj é o pior mentiroso do nosso escritório.') AND instr(body, '

O que as pessoas levaram para o escritório na sexta-feira?');
UPDATE texts SET body = 'Esta é uma história sobre Emil, uma jaqueta antiga e uma passagem de trem.
' || replace(replace(body, '

Quando eu era jovem, eu queria ser ator.', '

Agora a mesma história, contada pelo avô de Emil.
Quando eu era jovem, eu queria ser ator.'), '

O que Emil encontrou na caixa?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que Emil encontrou na caixa?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '38. A jaqueta do vovô'
  AND substr(body, 1, 60) = 'Emil encontrou a jaqueta marrom antiga do avô em uma caixa.
' AND instr(body, '

Quando eu era jovem, eu queria ser ator.') AND instr(body, '

O que Emil encontrou na caixa?');
UPDATE texts SET body = 'Aqui vai uma história sobre Lucia, o velho senhor Silva e um papagaio verde.
' || replace(replace(body, '

Eu tenho o Coco há quinze anos.', '

Agora a mesma história, contada pelo senhor Silva.
Eu tenho o Coco há quinze anos.'), '

Quem tinha um papagaio?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Quem tinha um papagaio?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '39. O que o pássaro disse'
  AND substr(body, 1, 60) = 'Lucia tinha um novo trabalho: cuidar do velho senhor Silva.
' AND instr(body, '

Eu tenho o Coco há quinze anos.') AND instr(body, '

Quem tinha um papagaio?');
UPDATE texts SET body = 'Esta é uma história sobre Astrid, uma médica de animais, em um dia de neve.
' || replace(replace(body, '

Vou contar para vocês sobre a manhã mais longa do meu ano.', '

Agora a mesma história, contada pelo fazendeiro.
Vou contar para vocês sobre a manhã mais longa do meu ano.'), '

Qual era o trabalho de Astrid?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Qual era o trabalho de Astrid?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '40. Neve na estrada'
  AND substr(body, 1, 52) = 'Astrid era médica de animais em uma cidade pequena.
' AND instr(body, '

Vou contar para vocês sobre a manhã mais longa do meu ano.') AND instr(body, '

Qual era o trabalho de Astrid?');
UPDATE texts SET body = 'Esta é uma história sobre Rafael, um entregador cujo celular vive desligando.
' || replace(replace(body, '

Meu irmão Rafael queria comprar um celular novo na semana passada.', '

Agora a mesma história, contada pela irmã de Rafael.
Meu irmão Rafael queria comprar um celular novo na semana passada.'), '

Por que o celular de Rafael precisa funcionar o dia todo?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Por que o celular de Rafael precisa funcionar o dia todo?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '41. Consertar ou comprar'
  AND substr(body, 1, 95) = 'Rafael entrega comida pela cidade toda, então o celular é a coisa mais importante que ele tem.
' AND instr(body, '

Meu irmão Rafael queria comprar um celular novo na semana passada.') AND instr(body, '

Por que o celular de Rafael precisa funcionar o dia todo?');
UPDATE texts SET body = 'Aqui vai uma história sobre Thu, que quer comprar uma máquina de costura rápida.
' || replace(replace(body, '

Eu sou a tia de Thu e quero contar para vocês como me senti naquela noite.', '

Agora a mesma história, contada pela tia de Thu.
Eu sou a tia de Thu e quero contar para vocês como me senti naquela noite.'), '

Por que os dedos de Thu doem?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Por que os dedos de Thu doem?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '42. A máquina de costura'
  AND substr(body, 1, 80) = 'Thu trabalha em uma barraca pequena no mercado, onde ela conserta roupas à mão.
' AND instr(body, '

Eu sou a tia de Thu e quero contar para vocês como me senti naquela noite.') AND instr(body, '

Por que os dedos de Thu doem?');
UPDATE texts SET body = 'Esta é uma história sobre Noor, que tem alergia a nozes, e um convite para jantar.
' || replace(replace(body, '

Meu filho Sam tem um bom coração, mas costuma esquecer as coisas.', '

Agora a mesma história, contada pela mãe de Sam.
Meu filho Sam tem um bom coração, mas costuma esquecer as coisas.'), '

A que Noor tem alergia?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
A que Noor tem alergia?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '43. Sem nozes, por favor'
  AND substr(body, 1, 64) = 'Noor está estudando na universidade, e ela tem alergia a nozes.
' AND instr(body, '

Meu filho Sam tem um bom coração, mas costuma esquecer as coisas.') AND instr(body, '

A que Noor tem alergia?');
UPDATE texts SET body = 'Esta história é sobre Bilal, que de repente começa a ir a pé para o trabalho.
' || replace(replace(body, '

Quando meu médico me mandou andar, eu não contei para ninguém em casa.', '

Agora a mesma história, contada por Bilal, o pai.
Quando meu médico me mandou andar, eu não contei para ninguém em casa.'), '

Como Bilal ia para o trabalho há anos?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Como Bilal ia para o trabalho há anos?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '44. Por que o papai vai a pé'
  AND substr(body, 1, 62) = 'Bilal é contador, e há anos ele vai de carro para o trabalho.
' AND instr(body, '

Quando meu médico me mandou andar, eu não contei para ninguém em casa.') AND instr(body, '

Como Bilal ia para o trabalho há anos?');
UPDATE texts SET body = 'Esta história é sobre Irina e Koji, que dividem uma mesa, mas nunca se encontram.
' || replace(replace(body, '

Eu sou o Koji e vou contar essa história do meu ponto de vista.', '

Agora a mesma história, contada por Koji.
Eu sou o Koji e vou contar essa história do meu ponto de vista.'), '

Por que Irina escreve o primeiro bilhete?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Por que Irina escreve o primeiro bilhete?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '45. A mesa dividida'
  AND substr(body, 1, 85) = 'Irina e Koji usam a mesma mesa em um escritório, apesar de nunca terem se conhecido.
' AND instr(body, '

Eu sou o Koji e vou contar essa história do meu ponto de vista.') AND instr(body, '

Por que Irina escreve o primeiro bilhete?');
UPDATE texts SET body = 'Aqui vai uma história sobre Mateo, que encontra um piano de graça para a filha.
' || replace(replace(body, '

Meu pai diz que o piano foi a coisa de graça mais cara da vida dele.', '

Agora a mesma história, contada pela filha de Mateo.
Meu pai diz que o piano foi a coisa de graça mais cara da vida dele.'), '

Por que a filha de Mateo ganha um piano?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Por que a filha de Mateo ganha um piano?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '46. Um piano de graça'
  AND substr(body, 1, 65) = 'Mateo é mecânico, e faz muito tempo que sua filha quer um piano.
' AND instr(body, '

Meu pai diz que o piano foi a coisa de graça mais cara da vida dele.') AND instr(body, '

Por que a filha de Mateo ganha um piano?');
UPDATE texts SET body = 'Esta é uma história sobre Aisha, que volta para a escola aos cinquenta anos.
' || replace(replace(body, '

Fazia mais de trinta anos que eu não estudava quando entrei naquela sala de aula.', '

Agora a mesma história, contada por Aisha.
Fazia mais de trinta anos que eu não estudava quando entrei naquela sala de aula.'), '

Por que Aisha nunca fez a prova final?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Por que Aisha nunca fez a prova final?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '47. Escola à noite'
  AND substr(body, 1, 70) = 'Aisha tem cinquenta anos, tem um neto e decidiu voltar para a escola.
' AND instr(body, '

Fazia mais de trinta anos que eu não estudava quando entrei naquela sala de aula.') AND instr(body, '

Por que Aisha nunca fez a prova final?');
UPDATE texts SET body = 'Nossa história é sobre dois vizinhos, Ana e Viktor, e um pé de ameixa.
' || replace(replace(body, '

Eu moro ao lado e venho observando Ana e Viktor há muitos verões.', '

Agora a mesma história, contada por quem mora ao lado.
Eu moro ao lado e venho observando Ana e Viktor há muitos verões.'), '

Onde cresce o pé de ameixa?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde cresce o pé de ameixa?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '48. A árvore de frutas'
  AND substr(body, 1, 70) = 'Ana e Viktor são vizinhos, e há um muro baixo entre os jardins deles.
' AND instr(body, '

Eu moro ao lado e venho observando Ana e Viktor há muitos verões.') AND instr(body, '

Onde cresce o pé de ameixa?');
UPDATE texts SET body = 'Esta é uma história sobre Joy, que é muito cuidadosa no caixa, mas comete um erro.
' || replace(replace(body, '

Eu viajo muito a trabalho e quase nunca confiro meu troco.', '

Agora a mesma história, contada pelo cliente.
Eu viajo muito a trabalho e quase nunca confiro meu troco.'), '

Onde Joy trabalha?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde Joy trabalha?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '49. Troco demais'
  AND substr(body, 1, 82) = 'Joy trabalha no caixa de uma loja pequena perto do aeroporto e é muito cuidadosa.
' AND instr(body, '

Eu viajo muito a trabalho e quase nunca confiro meu troco.') AND instr(body, '

Onde Joy trabalha?');
UPDATE texts SET body = 'Aqui vai uma história sobre Minh, que quer uma semana sem telas.
' || replace(replace(body, '

Nossa família ainda fala sobre a semana em que o papai fez a regra dele.', '

Agora a mesma história, contada pela filha de Minh.
Nossa família ainda fala sobre a semana em que o papai fez a regra dele.'), '

Por que Minh faz a nova regra?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Por que Minh faz a nova regra?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '50. Uma semana sem telas'
  AND substr(body, 1, 65) = 'Minh acha que sua família passa tempo demais olhando para telas.
' AND instr(body, '

Nossa família ainda fala sobre a semana em que o papai fez a regra dele.') AND instr(body, '

Por que Minh faz a nova regra?');
UPDATE texts SET body = 'Esta história é sobre Karim, cuja prima Samira vem passar dois dias com ele.
' || replace(replace(body, '

Eu só queria ficar dois dias, porque não queria ser um problema.', '

Agora a mesma história, contada por Samira, a prima de Karim.
Eu só queria ficar dois dias, porque não queria ser um problema.'), '

Por que Samira liga para Karim?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Por que Samira liga para Karim?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '51. A prima que ficou'
  AND substr(body, 1, 87) = 'Karim trabalha como padeiro à noite na França, então ele costuma dormir durante o dia.
' AND instr(body, '

Eu só queria ficar dois dias, porque não queria ser um problema.') AND instr(body, '

Por que Samira liga para Karim?');
UPDATE texts SET body = 'Esta é uma história sobre Mina e Jun, dois irmãos que dividem um quarto.
' || replace(replace(body, '

Minha irmã acha que é a gerente de tudo, então ela fez uma linha.', '

Agora a mesma história, contada por Jun, o irmão de Mina.
Minha irmã acha que é a gerente de tudo, então ela fez uma linha.'), '

Onde Mina e Jun moram?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde Mina e Jun moram?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '52. Um quarto para dois'
  AND substr(body, 1, 83) = 'Mina e seu irmão Jun são duas crianças na Coreia do Sul, e eles dividem um quarto.
' AND instr(body, '

Minha irmã acha que é a gerente de tudo, então ela fez uma linha.') AND instr(body, '

Onde Mina e Jun moram?');
UPDATE texts SET body = 'Aqui vai uma história sobre a doutora Mensah, que quer descansar no dia de folga.
' || replace(replace(body, '

Eu não queria incomodar a médica, porque todo mundo sabe que segunda-feira é seu dia especial de folga.', '

Agora a mesma história, contada pelo pai do bebê.
Eu não queria incomodar a médica, porque todo mundo sabe que segunda-feira é seu dia especial de folga.'), '

Por que a doutora Mensah está sentada embaixo da árvore?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Por que a doutora Mensah está sentada embaixo da árvore?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '53. O dia de folga da médica'
  AND substr(body, 1, 87) = 'A doutora Mensah é uma médica dedicada em uma vila em Gana, e hoje é seu dia de folga.
' AND instr(body, '

Eu não queria incomodar a médica, porque todo mundo sabe que segunda-feira é seu dia especial de folga.') AND instr(body, '

Por que a doutora Mensah está sentada embaixo da árvore?');
UPDATE texts SET body = 'Esta é uma história sobre Ruth, que está muito entediada em uma reunião longa.
' || replace(replace(body, '

Eu tinha trabalhado com sucesso na empresa durante anos e nunca tinha enviado uma mensagem errada antes.', '

Agora a mesma história, contada por Ruth.
Eu tinha trabalhado com sucesso na empresa durante anos e nunca tinha enviado uma mensagem errada antes.'), '

Onde Ruth trabalha?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde Ruth trabalha?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '54. Enviado para o chefe'
  AND substr(body, 1, 79) = 'Ruth é recepcionista de uma empresa na Austrália que vende cadeiras de jardim.
' AND instr(body, '

Eu tinha trabalhado com sucesso na empresa durante anos e nunca tinha enviado uma mensagem errada antes.') AND instr(body, '

Onde Ruth trabalha?');
UPDATE texts SET body = 'Nossa próxima história é sobre o treinador André e seu time de futebol de crianças.
' || replace(replace(body, '

Eu sou Amina e não tinha esquecido nenhum dos gols que o outro time fez.', '

Agora a mesma história, contada por Amina, a melhor jogadora.
Eu sou Amina e não tinha esquecido nenhum dos gols que o outro time fez.'), '

O que André faz em Camarões?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
O que André faz em Camarões?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '55. A foto do time'
  AND substr(body, 1, 87) = 'André é treinador de um time de futebol de crianças em uma cidade pequena em Camarões.
' AND instr(body, '

Eu sou Amina e não tinha esquecido nenhum dos gols que o outro time fez.') AND instr(body, '

O que André faz em Camarões?');
UPDATE texts SET body = 'Esta história é sobre Dmitri, um professor preso em um aeroporto com neblina.
' || replace(replace(body, '

Eu tinha uma reunião muito importante na cidade e tinha planejado cada minuto.', '

Agora a mesma história, contada pelo homem de negócios.
Eu tinha uma reunião muito importante na cidade e tinha planejado cada minuto.'), '

Por que nenhum voo pode sair do aeroporto?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Por que nenhum voo pode sair do aeroporto?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '56. Neblina no aeroporto'
  AND substr(body, 1, 96) = 'Dmitri é professor na Geórgia e vai viajar de avião para uma cidade grande para visitar a irmã.
' AND instr(body, '

Eu tinha uma reunião muito importante na cidade e tinha planejado cada minuto.') AND instr(body, '

Por que nenhum voo pode sair do aeroporto?');
UPDATE texts SET body = 'Aqui vai uma história sobre Carmen, que quer fazer a sopa da avó.
' || replace(replace(body, '

Minha filha é muito boa com motores, mas uma sopa não é um motor.', '

Agora a mesma história, contada pela mãe de Carmen.
Minha filha é muito boa com motores, mas uma sopa não é um motor.'), '

Qual é o trabalho de Carmen?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Qual é o trabalho de Carmen?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '57. O ingrediente que faltava'
  AND substr(body, 1, 92) = 'Carmen conserta ônibus da cidade na Espanha, e ela consegue consertar quase qualquer coisa.
' AND instr(body, '

Minha filha é muito boa com motores, mas uma sopa não é um motor.') AND instr(body, '

Qual é o trabalho de Carmen?');
UPDATE texts SET body = 'Esta é uma história sobre Tunde, que precisa fazer um discurso para um amigo.
' || replace(replace(body, '

Eu sou Emeka e não gosto de discursos, principalmente quando são sobre mim.', '

Agora a mesma história, contada por Emeka, o amigo de Tunde.
Eu sou Emeka e não gosto de discursos, principalmente quando são sobre mim.'), '

Onde Tunde trabalha?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Onde Tunde trabalha?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '58. Três minutos'
  AND substr(body, 1, 108) = 'Tunde trabalha em um depósito grande na Nigéria, onde carrega caixas e coloca cargas em carros e caminhões.
' AND instr(body, '

Eu sou Emeka e não gosto de discursos, principalmente quando são sobre mim.') AND instr(body, '

Onde Tunde trabalha?');
UPDATE texts SET body = 'Esta é uma história sobre Zofia, que tem oitenta anos, e seu novo vizinho Sami.
' || replace(replace(body, '

Eu não falava muito inglês quando cheguei e tinha vergonha demais para pedir qualquer coisa.', '

Agora a mesma história, contada por Sami, o novo vizinho.
Eu não falava muito inglês quando cheguei e tinha vergonha demais para pedir qualquer coisa.'), '

Quantos anos Zofia tem?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Quantos anos Zofia tem?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '59. Palavras por cima da cerca'
  AND substr(body, 1, 61) = 'Zofia tem oitenta anos, mas ainda está sempre muito ocupada.
' AND instr(body, '

Eu não falava muito inglês quando cheguei e tinha vergonha demais para pedir qualquer coisa.') AND instr(body, '

Quantos anos Zofia tem?');
UPDATE texts SET body = 'Esta história é sobre Yara, uma bibliotecária cuja pequena biblioteca pode fechar.
' || replace(replace(body, '

Eu fui à reunião com números sobre custo e demanda, porque a cidade tinha me pedido para economizar dinheiro.', '

Agora a mesma história, contada pelo homem da cidade.
Eu fui à reunião com números sobre custo e demanda, porque a cidade tinha me pedido para economizar dinheiro.'), '

Qual é o trabalho de Yara?', '

Agora, algumas perguntas sobre a história. Você pode responder ou só ouvir.
Qual é o trabalho de Yara?')
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '60. A pequena biblioteca'
  AND substr(body, 1, 81) = 'Yara é bibliotecária na Jordânia e trabalha na mesma biblioteca pequena há anos.
' AND instr(body, '

Eu fui à reunião com números sobre custo e demanda, porque a cidade tinha me pedido para economizar dinheiro.') AND instr(body, '

Qual é o trabalho de Yara?');
