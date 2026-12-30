-- Everyday Stories, it: every part now says what comes: what the story is about, who tells it again, the questions.
-- Only stories that still begin their parts as published are changed; one that a school has edited stays as it is.
UPDATE texts SET body = 'Questa è la storia di Lena e di un bambino con una vecchia bicicletta rossa.
' || replace(replace(body, '

Ho la vecchia bicicletta di mio nonno.', '

Ora la stessa storia, raccontata da Leo.
Ho la vecchia bicicletta di mio nonno.'), '

Lena ha un ristorante?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Lena ha un ristorante?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '1. La vecchia bicicletta rossa'
  AND substr(body, 1, 42) = 'Lena ha un piccolo negozio di biciclette.
' AND instr(body, '

Ho la vecchia bicicletta di mio nonno.') AND instr(body, '

Lena ha un ristorante?');
UPDATE texts SET body = 'Ecco la storia di Omar, che guida l''autobus in una grande città.
' || replace(replace(body, '

Oggi è il mio primo giorno del nuovo lavoro.', '

Ora la stessa storia, raccontata dall''uomo con il vestito nuovo.
Oggi è il mio primo giorno del nuovo lavoro.'), '

Omar guida una macchina o un autobus?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Omar guida una macchina o un autobus?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '2. La scatola del pranzo sull''autobus'
  AND substr(body, 1, 42) = 'Omar guida l''autobus in una grande città.
' AND instr(body, '

Oggi è il mio primo giorno del nuovo lavoro.') AND instr(body, '

Omar guida una macchina o un autobus?');
UPDATE texts SET body = 'Questa è la storia di Mei, un''infermiera che di notte sente della musica.
' || replace(replace(body, '

Mi piace il piano, ma una parte della mia canzone è molto difficile.', '

Ora la stessa storia, raccontata da Nora.
Mi piace il piano, ma una parte della mia canzone è molto difficile.'), '

Mei è un''insegnante o un''infermiera?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Mei è un''insegnante o un''infermiera?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '3. Musica di notte'
  AND substr(body, 1, 60) = 'Mei è un''infermiera, e inizia a lavorare la mattina presto.
' AND instr(body, '

Mi piace il piano, ma una parte della mia canzone è molto difficile.') AND instr(body, '

Mei è un''insegnante o un''infermiera?');
UPDATE texts SET body = 'Questa storia parla di Diego e Luz, che cucinano una zuppa per la mamma.
' || replace(replace(body, '

Mia mamma sta male, e mio papà vuole cucinare per lei.', '

Ora la stessa storia, raccontata da Luz.
Mia mamma sta male, e mio papà vuole cucinare per lei.'), '

Oggi la mamma sta bene o sta male?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Oggi la mamma sta bene o sta male?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '4. Troppo sale'
  AND substr(body, 1, 24) = 'La mamma oggi sta male.
' AND instr(body, '

Mia mamma sta male, e mio papà vuole cucinare per lei.') AND instr(body, '

Oggi la mamma sta bene o sta male?');
UPDATE texts SET body = 'Ecco la storia di Grace, del suo nuovo cellulare e di suo nipote Daniel.
' || replace(replace(body, '

Sono uno studente, e chiamo mia nonna ogni domenica alle sette.', '

Ora la stessa storia, raccontata da Daniel.
Sono uno studente, e chiamo mia nonna ogni domenica alle sette.'), '

Dove studia Daniel?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove studia Daniel?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '5. Il nuovo cellulare della nonna'
  AND substr(body, 1, 21) = 'Grace vive in Kenya.
' AND instr(body, '

Sono uno studente, e chiamo mia nonna ogni domenica alle sette.') AND instr(body, '

Dove studia Daniel?');
UPDATE texts SET body = 'Questa storia parla di un bambino, Yusuf, e del suo libro della biblioteca.
' || replace(replace(body, '

A mio figlio Yusuf piace leggere, ma non gli piace pulire.', '

Ora la stessa storia, raccontata dalla mamma di Yusuf.
A mio figlio Yusuf piace leggere, ma non gli piace pulire.'), '

Quanti anni ha Yusuf?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Quanti anni ha Yusuf?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '6. Il libro sotto il letto'
  AND substr(body, 1, 52) = 'Yusuf ha nove anni, e ha un libro della biblioteca.
' AND instr(body, '

A mio figlio Yusuf piace leggere, ma non gli piace pulire.') AND instr(body, '

Quanti anni ha Yusuf?');
UPDATE texts SET body = 'Questa è la storia di Hana, che vende ombrelli al mercato.
' || replace(replace(body, '

Vendo gioielli vicino a Hana al mercato.', '

Ora la stessa storia, raccontata dalla signora che vende vicino a Hana.
Vendo gioielli vicino a Hana al mercato.'), '

Cosa vende Hana al mercato?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Cosa vende Hana al mercato?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '7. Ombrelli al sole'
  AND substr(body, 1, 32) = 'Hana vende ombrelli al mercato.
' AND instr(body, '

Vendo gioielli vicino a Hana al mercato.') AND instr(body, '

Cosa vende Hana al mercato?');
UPDATE texts SET body = 'Ecco la storia di Peter, che di notte lavora in un piccolo albergo.
' || replace(replace(body, '

Sono in vacanza, e il mio aereo ha molto ritardo.', '

Ora la stessa storia, raccontata dal cliente dell''albergo.
Sono in vacanza, e il mio aereo ha molto ritardo.'), '

Dove lavora Peter di notte?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavora Peter di notte?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '8. La camera dodici'
  AND substr(body, 1, 54) = 'Peter lavora di notte al banco di un piccolo albergo.
' AND instr(body, '

Sono in vacanza, e il mio aereo ha molto ritardo.') AND instr(body, '

Dove lavora Peter di notte?');
UPDATE texts SET body = 'Questa storia parla di Anika e della pianta verde vicino alla sua scrivania.
' || replace(replace(body, '

La mia scrivania è vicino alla scrivania di Anika.', '

Ora la stessa storia, raccontata da un collega di Anika.
La mia scrivania è vicino alla scrivania di Anika.'), '

Dove lavora Anika?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavora Anika?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '9. La pianta verde'
  AND substr(body, 1, 57) = 'Anika lavora in un ufficio con i numeri tutto il giorno.
' AND instr(body, '

La mia scrivania è vicino alla scrivania di Anika.') AND instr(body, '

Dove lavora Anika?');
UPDATE texts SET body = 'Questa è la storia di Tariq, un uomo grande e forte che va dal dentista.
' || replace(replace(body, '

Oggi sono dal dentista con mio papà.', '

Ora la stessa storia, raccontata dalla bambina.
Oggi sono dal dentista con mio papà.'), '

Che lavoro fa Tariq?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che lavoro fa Tariq?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '10. Quella coraggiosa'
  AND substr(body, 1, 50) = 'Tariq costruisce case, ed è molto grande e forte.
' AND instr(body, '

Oggi sono dal dentista con mio papà.') AND instr(body, '

Che lavoro fa Tariq?');
UPDATE texts SET body = 'Ecco la storia di Elena, una panettiera con un grande problema.
' || replace(replace(body, '

Il mio bambino di notte non dorme molto.', '

Ora la stessa storia, raccontata dalla signora Pappas, la vicina.
Il mio bambino di notte non dorme molto.'), '

Che lavoro fa Elena?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che lavoro fa Elena?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '11. Pane alle sei'
  AND substr(body, 1, 45) = 'Elena è una panettiera in una piccola città.
' AND instr(body, '

Il mio bambino di notte non dorme molto.') AND instr(body, '

Che lavoro fa Elena?');
UPDATE texts SET body = 'Questa è la storia di Nils, un vecchio marinaio a cui piace pescare.
' || replace(replace(body, '

A mio nonno piace comprare cose elettroniche.', '

Ora la stessa storia, raccontata da Liv.
A mio nonno piace comprare cose elettroniche.'), '

Cosa piace molto a Nils?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Cosa piace molto a Nils?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '12. Il grande pesce'
  AND substr(body, 1, 50) = 'Nils è un vecchio marinaio, e ora ha molto tempo.
' AND instr(body, '

A mio nonno piace comprare cose elettroniche.') AND instr(body, '

Cosa piace molto a Nils?');
UPDATE texts SET body = 'Questa storia parla di Amara e del suo primo giorno in un nuovo ristorante.
' || replace(replace(body, '

Mangio qui a pranzo ogni settimana, e ordino sempre la stessa insalata.', '

Ora la stessa storia, raccontata dall''uomo del tavolo cinque.
Mangio qui a pranzo ogni settimana, e ordino sempre la stessa insalata.'), '

Dove lavora Amara?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavora Amara?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '13. Il tavolo cinque'
  AND substr(body, 1, 56) = 'Oggi è il primo giorno di Amara in un nuovo ristorante.
' AND instr(body, '

Mangio qui a pranzo ogni settimana, e ordino sempre la stessa insalata.') AND instr(body, '

Dove lavora Amara?');
UPDATE texts SET body = 'Ecco la storia di Luca, che porta un pacco sulle colline.
' || replace(replace(body, '

Vado su e giù per questa strada in bicicletta tutti i giorni.', '

Ora la stessa storia, raccontata dalla ragazza in bicicletta.
Vado su e giù per questa strada in bicicletta tutti i giorni.'), '

Che lavoro fa Luca?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che lavoro fa Luca?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '14. La mappa di carta'
  AND substr(body, 1, 61) = 'Luca guida un piccolo camion, e porta i pacchi alle persone.
' AND instr(body, '

Vado su e giù per questa strada in bicicletta tutti i giorni.') AND instr(body, '

Che lavoro fa Luca?');
UPDATE texts SET body = 'Questa storia parla di Ines, una studentessa, e della sua borsa molto pesante.
' || replace(replace(body, '

Mi piace davvero fare esercizio.', '

Ora la stessa storia, raccontata da Marco.
Mi piace davvero fare esercizio.'), '

Dove sta andando a vivere Ines?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove sta andando a vivere Ines?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '15. La borsa pesante'
  AND substr(body, 1, 73) = 'Ines è una studentessa, e sta andando a vivere in un nuovo appartamento.
' AND instr(body, '

Mi piace davvero fare esercizio.') AND instr(body, '

Dove sta andando a vivere Ines?');
UPDATE texts SET body = 'Questa è la storia di Kofi e del suo posto in treno.
' || replace(replace(body, '

Vado a casa a trovare la mia famiglia.', '

Ora la stessa storia, raccontata dalla signora seduta al posto.
Vado a casa a trovare la mia famiglia.'), '

Dove deve essere oggi Kofi?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove deve essere oggi Kofi?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '16. Un posto, due biglietti'
  AND substr(body, 1, 57) = 'Kofi vende cellulari, e oggi ha una riunione importante.
' AND instr(body, '

Vado a casa a trovare la mia famiglia.') AND instr(body, '

Dove deve essere oggi Kofi?');
UPDATE texts SET body = 'Ecco la storia di Rosa e dei compiti di matematica di sua figlia.
' || replace(replace(body, '

Mia mamma vuole aiutarmi, ma si innervosisce.', '

Ora la stessa storia, raccontata da Lupe.
Mia mamma vuole aiutarmi, ma si innervosisce.'), '

Dove lavora Rosa?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavora Rosa?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '17. Matematica al tavolo della cucina'
  AND substr(body, 1, 58) = 'Rosa lavora in una fabbrica che fa tastiere per computer.
' AND instr(body, '

Mia mamma vuole aiutarmi, ma si innervosisce.') AND instr(body, '

Dove lavora Rosa?');
UPDATE texts SET body = 'Questa storia parla di Ivan, che ha troppi pomodori.
' || replace(replace(body, '

Il mio vicino Ivan mi piace, ma non posso mangiare altri pomodori.', '

Ora la stessa storia, raccontata da una vicina di Ivan.
Il mio vicino Ivan mi piace, ma non posso mangiare altri pomodori.'), '

Che cosa ha Ivan dietro casa?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che cosa ha Ivan dietro casa?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '18. Troppi pomodori'
  AND substr(body, 1, 41) = 'Ivan ha un piccolo giardino dietro casa.
' AND instr(body, '

Il mio vicino Ivan mi piace, ma non posso mangiare altri pomodori.') AND instr(body, '

Che cosa ha Ivan dietro casa?');
UPDATE texts SET body = 'Ecco la storia di Farid, di Mona e della finestra del loro ufficio.
' || replace(replace(body, '

Lavoro vicino a Farid e Mona, e ho un problema.', '

Ora la stessa storia, raccontata da una persona che lavora con loro.
Lavoro vicino a Farid e Mona, e ho un problema.'), '

Dove lavorano Farid e Mona?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavorano Farid e Mona?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '19. Aperta o chiusa'
  AND substr(body, 1, 44) = 'Farid e Mona lavorano nello stesso ufficio.
' AND instr(body, '

Lavoro vicino a Farid e Mona, e ho un problema.') AND instr(body, '

Dove lavorano Farid e Mona?');
UPDATE texts SET body = 'Questa è la storia di Arthur, che non trova i suoi occhiali.
' || replace(replace(body, '

Mio marito perde gli occhiali tutti i giorni.', '

Ora la stessa storia, raccontata da June, la moglie di Arthur.
Mio marito perde gli occhiali tutti i giorni.'), '

Quanti anni ha Arthur?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Quanti anni ha Arthur?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '20. Gli occhiali di Arthur'
  AND substr(body, 1, 49) = 'Arthur ha settantacinque anni, e ora non lavora.
' AND instr(body, '

Mio marito perde gli occhiali tutti i giorni.') AND instr(body, '

Quanti anni ha Arthur?');
UPDATE texts SET body = 'Questa è la storia di Nadia, di una torta e di un''amica al lavoro.
' || replace(replace(body, '

La mia amica Nadia ricorda tutti i compleanni del nostro ufficio.', '

Ora la stessa storia, raccontata da Maya, l''amica di Nadia.
La mia amica Nadia ricorda tutti i compleanni del nostro ufficio.'), '

Dove lavorava Nadia?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavorava Nadia?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '21. Un giorno prima'
  AND substr(body, 1, 59) = 'Nadia lavorava per un dentista in uno studio sempre pieno.
' AND instr(body, '

La mia amica Nadia ricorda tutti i compleanni del nostro ufficio.') AND instr(body, '

Dove lavorava Nadia?');
UPDATE texts SET body = 'Questa è la storia di Samuel, un nuovo insegnante, e della sua prima mattina.
' || replace(replace(body, '

Volevamo fare uno scherzo al nuovo insegnante.', '

Ora la stessa storia, raccontata da Mary, una ragazza della classe.
Volevamo fare uno scherzo al nuovo insegnante.'), '

Chi era Samuel?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Chi era Samuel?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '22. Il nuovo insegnante'
  AND substr(body, 1, 74) = 'Samuel era un nuovo insegnante di scienze in una piccola scuola di città.
' AND instr(body, '

Volevamo fare uno scherzo al nuovo insegnante.') AND instr(body, '

Chi era Samuel?');
UPDATE texts SET body = 'Ecco la storia di Marta, che trova una vecchia lettera sotto il letto.
' || replace(replace(body, '

Mia sorella scriveva racconti tutte le sere.', '

Ora la stessa storia, raccontata da una persona della famiglia di Marta.
Mia sorella scriveva racconti tutte le sere.'), '

Dove lavorava Marta?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavorava Marta?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '23. Una lettera a me stessa'
  AND substr(body, 1, 55) = 'Marta lavorava nell''ufficio di una società di autobus.
' AND instr(body, '

Mia sorella scriveva racconti tutte le sere.') AND instr(body, '

Dove lavorava Marta?');
UPDATE texts SET body = 'Questa è la storia di Ali, un tassista, e di un viaggio per una festa.
' || replace(replace(body, '

Mio figlio non è mai in ritardo, quindi ero preoccupata.', '

Ora la stessa storia, raccontata dalla madre di Ali.
Mio figlio non è mai in ritardo, quindi ero preoccupata.'), '

Chi doveva esserci alla festa?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Chi doveva esserci alla festa?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '24. La gomma a terra'
  AND substr(body, 1, 64) = 'Ali guidava un taxi in città, ma oggi era il suo giorno libero.
' AND instr(body, '

Mio figlio non è mai in ritardo, quindi ero preoccupata.') AND instr(body, '

Chi doveva esserci alla festa?');
UPDATE texts SET body = 'Ecco la storia di Priya, che vuole imparare a nuotare.
' || replace(replace(body, '

Ho dodici anni, e insegno nuoto con mia zia.', '

Ora la stessa storia, raccontata dall''allenatrice di Priya, che ha dodici anni.
Ho dodici anni, e insegno nuoto con mia zia.'), '

Dove lavorava Priya?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavorava Priya?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '25. In acqua'
  AND substr(body, 1, 65) = 'Priya gestiva un piccolo negozio di vestiti in una grande città.
' AND instr(body, '

Ho dodici anni, e insegno nuoto con mia zia.') AND instr(body, '

Dove lavorava Priya?');
UPDATE texts SET body = 'Questa è la storia di Jonas e della sua lavatrice rotta.
' || replace(replace(body, '

Mio fratello di solito ha buone idee, ma non lo scorso weekend.', '

Ora la stessa storia, raccontata dalla sorella di Jonas.
Mio fratello di solito ha buone idee, ma non lo scorso weekend.'), '

Che cosa si è fermato un sabato?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che cosa si è fermato un sabato?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '26. La lavatrice'
  AND substr(body, 1, 78) = 'Un sabato la lavatrice di Jonas si è fermata con dentro tutti i suoi vestiti.
' AND instr(body, '

Mio fratello di solito ha buone idee, ma non lo scorso weekend.') AND instr(body, '

Che cosa si è fermato un sabato?');
UPDATE texts SET body = 'Ecco la storia di Chen, un guardiano notturno che sente uno strano rumore.
' || replace(replace(body, '

Mi sono svegliato presto e ho trovato un letto vuoto in cortile.', '

Ora la stessa storia, raccontata dal contadino della casa accanto.
Mi sono svegliato presto e ho trovato un letto vuoto in cortile.'), '

Dove lavorava Chen?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavorava Chen?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '27. Il rumore di notte'
  AND substr(body, 1, 67) = 'Chen era un guardiano notturno in un grande negozio di alimentari.
' AND instr(body, '

Mi sono svegliato presto e ho trovato un letto vuoto in cortile.') AND instr(body, '

Dove lavorava Chen?');
UPDATE texts SET body = 'Questa è la storia di Fatima, dei suoi bambini e di una scatola alla porta.
' || replace(replace(body, '

La nostra vicina è tornata a casa tardi, e le abbiamo portato la scatola.', '

Ora la stessa storia, raccontata da uno dei bambini di Fatima.
La nostra vicina è tornata a casa tardi, e le abbiamo portato la scatola.'), '

Con chi viveva Fatima?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Con chi viveva Fatima?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '28. La scatola che parlava'
  AND substr(body, 1, 63) = 'Fatima viveva con i suoi due bambini e la sua bambina piccola.
' AND instr(body, '

La nostra vicina è tornata a casa tardi, e le abbiamo portato la scatola.') AND instr(body, '

Con chi viveva Fatima?');
UPDATE texts SET body = 'Ecco la storia di Walter, che vuole correre nella gara della città.
' || replace(replace(body, '

Mio marito non ascolta mai né me né il dottore.', '

Ora la stessa storia, raccontata dalla moglie di Walter.
Mio marito non ascolta mai né me né il dottore.'), '

Chi era Walter?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Chi era Walter?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '29. L''ultimo posto'
  AND substr(body, 1, 61) = 'Walter era un postino in pensione, e aveva sessantatré anni.
' AND instr(body, '

Mio marito non ascolta mai né me né il dottore.') AND instr(body, '

Chi era Walter?');
UPDATE texts SET body = 'Questa è la storia di Sofia e della vecchia sedia verde di suo padre.
' || replace(replace(body, '

Sono una donna che compra e vende cose vecchie.', '

Ora la stessa storia, raccontata dalla signora che ha comprato la sedia.
Sono una donna che compra e vende cose vecchie.'), '

Che lavoro faceva Sofia?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che lavoro faceva Sofia?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '30. La sedia verde'
  AND substr(body, 1, 77) = 'Sofia tagliava i capelli in un piccolo negozio in una strada piena di gente.
' AND instr(body, '

Sono una donna che compra e vende cose vecchie.') AND instr(body, '

Che lavoro faceva Sofia?');
UPDATE texts SET body = 'Ecco la storia di Kwame, un contadino che aspetta la pioggia.
' || replace(replace(body, '

Mio nipote adora la sua radio.', '

Ora la stessa storia, raccontata dalla nonna di Kwame.
Mio nipote adora la sua radio.'), '

Che cosa ha detto la radio lunedì?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che cosa ha detto la radio lunedì?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '31. Domani pioverà'
  AND substr(body, 1, 60) = 'Kwame aveva una piccola fattoria e un grande sacco di semi.
' AND instr(body, '

Mio nipote adora la sua radio.') AND instr(body, '

Che cosa ha detto la radio lunedì?');
UPDATE texts SET body = 'Questa è la storia di Dina e di un uomo molto stanco che entra in farmacia.
' || replace(replace(body, '

Non dimenticherò la settimana scorsa.', '

Ora la stessa storia, raccontata dall''uomo con la tosse.
Non dimenticherò la settimana scorsa.'), '

Chi lavorava in farmacia?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Chi lavorava in farmacia?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '32. Leggi l''etichetta'
  AND substr(body, 1, 39) = 'Dina lavorava in una piccola farmacia.
' AND instr(body, '

Non dimenticherò la settimana scorsa.') AND instr(body, '

Chi lavorava in farmacia?');
UPDATE texts SET body = 'Ecco la storia di Leila, del suo primo lavoro e del suo primo stipendio.
' || replace(replace(body, '

Mia figlia ha il suo primo lavoro.', '

Ora la stessa storia, raccontata dal padre di Leila.
Mia figlia ha il suo primo lavoro.'), '

Che cosa ha cominciato Leila il mese scorso?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che cosa ha cominciato Leila il mese scorso?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '33. Il primo stipendio'
  AND substr(body, 1, 77) = 'Il mese scorso Leila ha cominciato il suo primo lavoro in un grande ufficio.
' AND instr(body, '

Mia figlia ha il suo primo lavoro.') AND instr(body, '

Che cosa ha cominciato Leila il mese scorso?');
UPDATE texts SET body = 'Questa è la storia di un bambino, Pablo, e del suo dente che dondola.
' || replace(replace(body, '

Oggi il mio fratellino ha perso un dente, o quasi.', '

Ora la stessa storia, raccontata dalla sorella maggiore di Pablo.
Oggi il mio fratellino ha perso un dente, o quasi.'), '

Quanti anni aveva Pablo?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Quanti anni aveva Pablo?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '34. Il dente sparito'
  AND substr(body, 1, 47) = 'Pablo aveva sei anni e un dente che dondolava.
' AND instr(body, '

Oggi il mio fratellino ha perso un dente, o quasi.') AND instr(body, '

Quanti anni aveva Pablo?');
UPDATE texts SET body = 'Ecco la storia di Hassan, che aiuta una famiglia a cambiare casa.
' || replace(replace(body, '

La settimana scorsa ci siamo trasferiti in un nuovo appartamento e non lo dimenticherò mai.', '

Ora la stessa storia, raccontata dalla madre della famiglia.
La settimana scorsa ci siamo trasferiti in un nuovo appartamento e non lo dimenticherò mai.'), '

Che lavoro faceva Hassan?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che lavoro faceva Hassan?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '35. La scatola numero nove'
  AND substr(body, 1, 53) = 'Hassan lavorava aiutando le persone a cambiare casa.
' AND instr(body, '

La settimana scorsa ci siamo trasferiti in un nuovo appartamento e non lo dimenticherò mai.') AND instr(body, '

Che lavoro faceva Hassan?');
UPDATE texts SET body = 'Questa è la storia di Olga e di un uomo anziano che vede ogni mattina.
' || replace(replace(body, '

Vivo in questa strada da trent''anni.', '

Ora la stessa storia, raccontata dall''uomo anziano con il cane.
Vivo in questa strada da trent''anni.'), '

Chi faceva foto della strada?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Chi faceva foto della strada?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '36. La stessa strada'
  AND substr(body, 1, 47) = 'Olga viaggiava molto e faceva foto per lavoro.
' AND instr(body, '

Vivo in questa strada da trent''anni.') AND instr(body, '

Chi faceva foto della strada?');
UPDATE texts SET body = 'Ecco la storia di Raj e del cibo che porta in ufficio.
' || replace(replace(body, '

Raj è il peggior bugiardo del nostro ufficio.', '

Ora la stessa storia, raccontata da un collega di Raj.
Raj è il peggior bugiardo del nostro ufficio.'), '

Che cosa hanno portato tutti in ufficio venerdì?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che cosa hanno portato tutti in ufficio venerdì?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '37. Il pranzo in ufficio'
  AND substr(body, 1, 63) = 'Venerdì in ufficio tutti hanno portato del cibo per il pranzo.
' AND instr(body, '

Raj è il peggior bugiardo del nostro ufficio.') AND instr(body, '

Che cosa hanno portato tutti in ufficio venerdì?');
UPDATE texts SET body = 'Questa è la storia di Emil, di una vecchia giacca e di un biglietto del treno.
' || replace(replace(body, '

Quando ero giovane, volevo fare l''attore.', '

Ora la stessa storia, raccontata dal nonno di Emil.
Quando ero giovane, volevo fare l''attore.'), '

Che cosa ha trovato Emil nella scatola?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che cosa ha trovato Emil nella scatola?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '38. La giacca del nonno'
  AND substr(body, 1, 71) = 'Emil ha trovato in una scatola la vecchia giacca marrone di suo nonno.
' AND instr(body, '

Quando ero giovane, volevo fare l''attore.') AND instr(body, '

Che cosa ha trovato Emil nella scatola?');
UPDATE texts SET body = 'Ecco la storia di Lucia, del vecchio signor Silva e di un pappagallo verde.
' || replace(replace(body, '

Ho Coco da quindici anni.', '

Ora la stessa storia, raccontata dal signor Silva.
Ho Coco da quindici anni.'), '

Chi aveva un pappagallo?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Chi aveva un pappagallo?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '39. Che cosa ha detto il pappagallo'
  AND substr(body, 1, 67) = 'Lucia aveva un nuovo lavoro: si occupava del vecchio signor Silva.
' AND instr(body, '

Ho Coco da quindici anni.') AND instr(body, '

Chi aveva un pappagallo?');
UPDATE texts SET body = 'Questa è la storia di Astrid, la dottoressa degli animali, in una mattina di neve.
' || replace(replace(body, '

Ti racconto la mattina più lunga del mio anno.', '

Ora la stessa storia, raccontata dal contadino con la mucca malata.
Ti racconto la mattina più lunga del mio anno.'), '

Che lavoro faceva Astrid?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che lavoro faceva Astrid?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '40. Neve sulla strada'
  AND substr(body, 1, 60) = 'Astrid era la dottoressa degli animali di un piccolo paese.
' AND instr(body, '

Ti racconto la mattina più lunga del mio anno.') AND instr(body, '

Che lavoro faceva Astrid?');
UPDATE texts SET body = 'Questa è la storia di Rafael, che consegna cibo e ha un problema con il telefono.
' || replace(replace(body, '

La settimana scorsa mio fratello Rafael voleva comprare un telefono nuovo.', '

Ora la stessa storia, raccontata dalla sorella di Rafael.
La settimana scorsa mio fratello Rafael voleva comprare un telefono nuovo.'), '

Perché il telefono di Rafael deve funzionare tutto il giorno?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Perché il telefono di Rafael deve funzionare tutto il giorno?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '41. Ripararlo o comprarlo'
  AND substr(body, 1, 96) = 'Rafael consegna cibo in tutta la città, quindi il suo telefono è la cosa più importante che ha.
' AND instr(body, '

La settimana scorsa mio fratello Rafael voleva comprare un telefono nuovo.') AND instr(body, '

Perché il telefono di Rafael deve funzionare tutto il giorno?');
UPDATE texts SET body = 'Ecco la storia di Thu, che vuole comprare una macchina da cucire veloce.
' || replace(replace(body, '

Sono la zia di Thu e voglio raccontarvi come mi sono sentita quella sera.', '

Ora la stessa storia, raccontata dalla zia di Thu.
Sono la zia di Thu e voglio raccontarvi come mi sono sentita quella sera.'), '

Perché a Thu fanno male le dita?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Perché a Thu fanno male le dita?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '42. La macchina da cucire'
  AND substr(body, 1, 73) = 'Thu lavora a un piccolo banco del mercato, dove ripara i vestiti a mano.
' AND instr(body, '

Sono la zia di Thu e voglio raccontarvi come mi sono sentita quella sera.') AND instr(body, '

Perché a Thu fanno male le dita?');
UPDATE texts SET body = 'Questa è la storia di Noor, allergica alle noci, e di un invito a cena.
' || replace(replace(body, '

Mio figlio Sam ha un cuore buono, ma di solito dimentica le cose.', '

Ora la stessa storia, raccontata dalla madre di Sam.
Mio figlio Sam ha un cuore buono, ma di solito dimentica le cose.'), '

A che cosa è allergica Noor?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
A che cosa è allergica Noor?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '43. Niente noci, per favore'
  AND substr(body, 1, 53) = 'Noor studia all''università ed è allergica alle noci.
' AND instr(body, '

Mio figlio Sam ha un cuore buono, ma di solito dimentica le cose.') AND instr(body, '

A che cosa è allergica Noor?');
UPDATE texts SET body = 'La nostra prossima storia parla di Bilal, che all''improvviso va al lavoro a piedi.
' || replace(replace(body, '

Quando il mio dottore mi ha detto di camminare, non l''ho detto a nessuno a casa.', '

Ora la stessa storia, raccontata da Bilal, il papà di Hamza.
Quando il mio dottore mi ha detto di camminare, non l''ho detto a nessuno a casa.'), '

Come va al lavoro Bilal da anni?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Come va al lavoro Bilal da anni?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '44. Perché papà va a piedi'
  AND substr(body, 1, 57) = 'Bilal è un contabile e da anni va al lavoro in macchina.
' AND instr(body, '

Quando il mio dottore mi ha detto di camminare, non l''ho detto a nessuno a casa.') AND instr(body, '

Come va al lavoro Bilal da anni?');
UPDATE texts SET body = 'Questa storia parla di Irina e Koji, che usano la stessa scrivania senza mai vedersi.
' || replace(replace(body, '

Sono Koji e vi racconto questa storia dal mio punto di vista.', '

Ora la stessa storia, raccontata da Koji.
Sono Koji e vi racconto questa storia dal mio punto di vista.'), '

Perché Irina scrive il primo biglietto?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Perché Irina scrive il primo biglietto?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '45. La scrivania in comune'
  AND substr(body, 1, 86) = 'Irina e Koji usano la stessa scrivania in un ufficio, anche se non si sono mai visti.
' AND instr(body, '

Sono Koji e vi racconto questa storia dal mio punto di vista.') AND instr(body, '

Perché Irina scrive il primo biglietto?');
UPDATE texts SET body = 'Ecco la storia di Mateo, che trova un pianoforte gratis per sua figlia.
' || replace(replace(body, '

Il mio papà dice che il pianoforte è stato la cosa gratis più cara della sua vita.', '

Ora la stessa storia, raccontata dalla figlia di Mateo.
Il mio papà dice che il pianoforte è stato la cosa gratis più cara della sua vita.'), '

Perché la figlia di Mateo riceve un pianoforte?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Perché la figlia di Mateo riceve un pianoforte?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '46. Un pianoforte gratis'
  AND substr(body, 1, 71) = 'Mateo è un meccanico, e sua figlia vuole un pianoforte da molto tempo.
' AND instr(body, '

Il mio papà dice che il pianoforte è stato la cosa gratis più cara della sua vita.') AND instr(body, '

Perché la figlia di Mateo riceve un pianoforte?');
UPDATE texts SET body = 'Questa è la storia di Aisha, che a cinquant''anni torna a scuola.
' || replace(replace(body, '

Non studiavo da più di trent''anni quando sono entrata in quella classe.', '

Ora la stessa storia, raccontata da Aisha.
Non studiavo da più di trent''anni quando sono entrata in quella classe.'), '

Perché Aisha non ha mai fatto l''esame finale?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Perché Aisha non ha mai fatto l''esame finale?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '47. La scuola serale'
  AND substr(body, 1, 69) = 'Aisha ha cinquant''anni e un nipote, e ha deciso di tornare a scuola.
' AND instr(body, '

Non studiavo da più di trent''anni quando sono entrata in quella classe.') AND instr(body, '

Perché Aisha non ha mai fatto l''esame finale?');
UPDATE texts SET body = 'La nostra storia parla di due vicini, Ana e Viktor, e di un albero di prugne.
' || replace(replace(body, '

Abito nella casa accanto, e guardo Ana e Viktor da molte estati.', '

Ora la stessa storia, raccontata da una persona che abita lì accanto.
Abito nella casa accanto, e guardo Ana e Viktor da molte estati.'), '

Dove cresce l''albero di prugne?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove cresce l''albero di prugne?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '48. L''albero di prugne'
  AND substr(body, 1, 75) = 'Ana e Viktor sono vicini di casa, e tra i loro giardini c''è un muro basso.
' AND instr(body, '

Abito nella casa accanto, e guardo Ana e Viktor da molte estati.') AND instr(body, '

Dove cresce l''albero di prugne?');
UPDATE texts SET body = 'Questa è la storia di Joy, una cassiera molto attenta che fa un errore.
' || replace(replace(body, '

Viaggio molto per lavoro e controllo raramente il resto.', '

Ora la stessa storia, raccontata dal cliente.
Viaggio molto per lavoro e controllo raramente il resto.'), '

Dove lavora Joy?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavora Joy?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '49. Troppo resto'
  AND substr(body, 1, 83) = 'Joy è la cassiera di un piccolo negozio vicino all''aeroporto, e sta molto attenta.
' AND instr(body, '

Viaggio molto per lavoro e controllo raramente il resto.') AND instr(body, '

Dove lavora Joy?');
UPDATE texts SET body = 'Ecco la storia di Minh, che vuole una settimana senza schermi.
' || replace(replace(body, '

La nostra famiglia parla ancora della settimana in cui papà ha fatto la sua regola.', '

Ora la stessa storia, raccontata dalla figlia di Minh.
La nostra famiglia parla ancora della settimana in cui papà ha fatto la sua regola.'), '

Perché Minh fa la nuova regola?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Perché Minh fa la nuova regola?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '50. Una settimana senza schermi'
  AND substr(body, 1, 74) = 'Minh pensa che la sua famiglia passi troppo tempo a guardare gli schermi.
' AND instr(body, '

La nostra famiglia parla ancora della settimana in cui papà ha fatto la sua regola.') AND instr(body, '

Perché Minh fa la nuova regola?');
UPDATE texts SET body = 'Questa storia parla di Karim e di sua cugina Samira, che viene a stare due giorni.
' || replace(replace(body, '

Volevo restare solo due giorni, perché non volevo essere un problema.', '

Ora la stessa storia, raccontata da Samira, la cugina di Karim.
Volevo restare solo due giorni, perché non volevo essere un problema.'), '

Perché Samira chiama Karim?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Perché Samira chiama Karim?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '51. Il cugino che è rimasto'
  AND substr(body, 1, 89) = 'Karim lavora in Francia come fornaio di notte, quindi di solito dorme durante il giorno.
' AND instr(body, '

Volevo restare solo due giorni, perché non volevo essere un problema.') AND instr(body, '

Perché Samira chiama Karim?');
UPDATE texts SET body = 'Questa è la storia di Mina e Jun, sorella e fratello con una sola stanza.
' || replace(replace(body, '

Mia sorella pensa di essere il capo di tutto, così ha fatto una linea.', '

Ora la stessa storia, raccontata da Jun, il fratello di Mina.
Mia sorella pensa di essere il capo di tutto, così ha fatto una linea.'), '

Dove vivono Mina e Jun?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove vivono Mina e Jun?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '52. Una stanza per due'
  AND substr(body, 1, 93) = 'Mina e suo fratello Jun sono due bambini della Corea del Sud, e dormono nella stessa stanza.
' AND instr(body, '

Mia sorella pensa di essere il capo di tutto, così ha fatto una linea.') AND instr(body, '

Dove vivono Mina e Jun?');
UPDATE texts SET body = 'Ecco la storia della dottoressa Mensah, che nel suo giorno libero vuole riposare.
' || replace(replace(body, '

Non volevo disturbare la dottoressa, perché tutti sanno che il lunedì è il suo giorno libero speciale.', '

Ora la stessa storia, raccontata dal papà del bambino.
Non volevo disturbare la dottoressa, perché tutti sanno che il lunedì è il suo giorno libero speciale.'), '

Perché la dottoressa Mensah si siede sotto l''albero?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Perché la dottoressa Mensah si siede sotto l''albero?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '53. Il giorno libero della dottoressa'
  AND substr(body, 1, 109) = 'La dottoressa Mensah lavora con grande impegno in un piccolo paese del Ghana, e oggi è il suo giorno libero.
' AND instr(body, '

Non volevo disturbare la dottoressa, perché tutti sanno che il lunedì è il suo giorno libero speciale.') AND instr(body, '

Perché la dottoressa Mensah si siede sotto l''albero?');
UPDATE texts SET body = 'Questa è la storia di Ruth, che si annoia molto a una lunga riunione.
' || replace(replace(body, '

Lavoravo da anni con successo nell''azienda e non avevo mai mandato un messaggio sbagliato.', '

Ora la stessa storia, raccontata da Ruth.
Lavoravo da anni con successo nell''azienda e non avevo mai mandato un messaggio sbagliato.'), '

Dove lavora Ruth?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavora Ruth?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '54. Mandato al capo'
  AND substr(body, 1, 83) = 'Ruth lavora alla reception di un''azienda in Australia che vende sedie da giardino.
' AND instr(body, '

Lavoravo da anni con successo nell''azienda e non avevo mai mandato un messaggio sbagliato.') AND instr(body, '

Dove lavora Ruth?');
UPDATE texts SET body = 'La nostra prossima storia parla del mister André e della sua squadra di bambini.
' || replace(replace(body, '

Sono Amina, e non avevo dimenticato neanche un gol dell''altra squadra.', '

Ora la stessa storia, raccontata da Amina, la migliore giocatrice.
Sono Amina, e non avevo dimenticato neanche un gol dell''altra squadra.'), '

Che cosa fa André in Camerun?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che cosa fa André in Camerun?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '55. La foto della squadra'
  AND substr(body, 1, 80) = 'André allena una squadra di calcio di bambini in una piccola città del Camerun.
' AND instr(body, '

Sono Amina, e non avevo dimenticato neanche un gol dell''altra squadra.') AND instr(body, '

Che cosa fa André in Camerun?');
UPDATE texts SET body = 'Questa storia parla di Dmitri, un insegnante bloccato in un aeroporto pieno di nebbia.
' || replace(replace(body, '

Avevo una riunione molto importante in città, e avevo programmato ogni minuto.', '

Ora la stessa storia, raccontata dall''uomo d''affari.
Avevo una riunione molto importante in città, e avevo programmato ogni minuto.'), '

Perché nessun volo può partire dall''aeroporto?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Perché nessun volo può partire dall''aeroporto?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '56. Nebbia all''aeroporto'
  AND substr(body, 1, 94) = 'Dmitri è un insegnante in Georgia, e va in una grande città in aereo per trovare sua sorella.
' AND instr(body, '

Avevo una riunione molto importante in città, e avevo programmato ogni minuto.') AND instr(body, '

Perché nessun volo può partire dall''aeroporto?');
UPDATE texts SET body = 'Ecco la storia di Carmen, che vuole fare la zuppa di sua nonna.
' || replace(replace(body, '

Mia figlia è molto brava con i motori, ma una zuppa non è un motore.', '

Ora la stessa storia, raccontata dalla madre di Carmen.
Mia figlia è molto brava con i motori, ma una zuppa non è un motore.'), '

Che lavoro fa Carmen?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che lavoro fa Carmen?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '57. L''ingrediente che manca'
  AND substr(body, 1, 75) = 'Carmen ripara gli autobus di città in Spagna, e sa aggiustare quasi tutto.
' AND instr(body, '

Mia figlia è molto brava con i motori, ma una zuppa non è un motore.') AND instr(body, '

Che lavoro fa Carmen?');
UPDATE texts SET body = 'Questa è la storia di Tunde, che deve fare un discorso per un amico.
' || replace(replace(body, '

Sono Emeka, e non mi piacciono i discorsi, soprattutto quando parlano di me.', '

Ora la stessa storia, raccontata da Emeka, l''amico di Tunde.
Sono Emeka, e non mi piacciono i discorsi, soprattutto quando parlano di me.'), '

Dove lavora Tunde?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Dove lavora Tunde?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '58. Tre minuti'
  AND substr(body, 1, 95) = 'Tunde lavora in un grande magazzino in Nigeria, dove porta scatole e carica macchine e camion.
' AND instr(body, '

Sono Emeka, e non mi piacciono i discorsi, soprattutto quando parlano di me.') AND instr(body, '

Dove lavora Tunde?');
UPDATE texts SET body = 'Questa è la storia di Zofia, che ha ottant''anni, e del suo nuovo vicino Sami.
' || replace(replace(body, '

Quando sono arrivato non parlavo molto inglese, ed ero troppo timido per chiedere qualsiasi cosa.', '

Ora la stessa storia, raccontata da Sami, il nuovo vicino.
Quando sono arrivato non parlavo molto inglese, ed ero troppo timido per chiedere qualsiasi cosa.'), '

Quanti anni ha Zofia?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Quanti anni ha Zofia?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '59. Parole oltre il recinto'
  AND substr(body, 1, 51) = 'Zofia ha ottant''anni, ma è ancora molto impegnata.
' AND instr(body, '

Quando sono arrivato non parlavo molto inglese, ed ero troppo timido per chiedere qualsiasi cosa.') AND instr(body, '

Quanti anni ha Zofia?');
UPDATE texts SET body = 'Questa storia parla di Yara, una bibliotecaria la cui piccola biblioteca rischia di chiudere.
' || replace(replace(body, '

Sono venuto alla riunione con i numeri sui costi e sulla domanda, perché il comune mi aveva chiesto di risparmiare soldi.', '

Ora la stessa storia, raccontata dall''uomo del comune.
Sono venuto alla riunione con i numeri sui costi e sulla domanda, perché il comune mi aveva chiesto di risparmiare soldi.'), '

Che lavoro fa Yara?', '

Ora alcune domande sulla storia. Puoi rispondere, oppure ascoltare e basta.
Che lavoro fa Yara?')
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '60. La piccola biblioteca'
  AND substr(body, 1, 89) = 'Yara fa la bibliotecaria in Giordania, e lavora da anni nella stessa piccola biblioteca.
' AND instr(body, '

Sono venuto alla riunione con i numeri sui costi e sulla domanda, perché il comune mi aveva chiesto di risparmiare soldi.') AND instr(body, '

Che lavoro fa Yara?');
