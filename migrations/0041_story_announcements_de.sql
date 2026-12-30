-- Everyday Stories, de: every part now says what comes: what the story is about, who tells it again, the questions.
-- Only stories that still begin their parts as published are changed; one that a school has edited stays as it is.
UPDATE texts SET body = 'Das ist eine Geschichte über Lena und einen kleinen Jungen mit einem alten roten Fahrrad.
' || replace(replace(body, '

Ich habe das alte Fahrrad von meinem Opa.', '

Jetzt dieselbe Geschichte, erzählt von Leo.
Ich habe das alte Fahrrad von meinem Opa.'), '

Hat Lena ein Restaurant?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Hat Lena ein Restaurant?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '1. Das alte rote Fahrrad'
  AND substr(body, 1, 38) = 'Lena hat ein kleines Fahrradgeschäft.
' AND instr(body, '

Ich habe das alte Fahrrad von meinem Opa.') AND instr(body, '

Hat Lena ein Restaurant?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Omar, der in einer großen Stadt Bus fährt.
' || replace(replace(body, '

Heute ist mein erster Tag in meinem neuen Job.', '

Jetzt dieselbe Geschichte, erzählt von dem Mann im neuen Anzug.
Heute ist mein erster Tag in meinem neuen Job.'), '

Fährt Omar ein Auto oder einen Bus?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Fährt Omar ein Auto oder einen Bus?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '2. Die Brotdose im Bus'
  AND substr(body, 1, 38) = 'Omar fährt in einer großen Stadt Bus.
' AND instr(body, '

Heute ist mein erster Tag in meinem neuen Job.') AND instr(body, '

Fährt Omar ein Auto oder einen Bus?');
UPDATE texts SET body = 'Das ist eine Geschichte über Mei, eine Krankenschwester, die abends Musik hört.
' || replace(replace(body, '

Ich mag das Klavier, aber eine Stelle in meinem Lied ist sehr schwer.', '

Jetzt dieselbe Geschichte, erzählt von Nora.
Ich mag das Klavier, aber eine Stelle in meinem Lied ist sehr schwer.'), '

Ist Mei Lehrerin oder Krankenschwester?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Ist Mei Lehrerin oder Krankenschwester?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '3. Musik in der Nacht'
  AND substr(body, 1, 74) = 'Mei ist Krankenschwester, und sie fängt am Morgen früh mit der Arbeit an.
' AND instr(body, '

Ich mag das Klavier, aber eine Stelle in meinem Lied ist sehr schwer.') AND instr(body, '

Ist Mei Lehrerin oder Krankenschwester?');
UPDATE texts SET body = 'In dieser Geschichte kochen Diego und Luz eine Suppe für Mama.
' || replace(replace(body, '

Meine Mama ist krank, und mein Papa möchte für sie kochen.', '

Jetzt dieselbe Geschichte, erzählt von Luz.
Meine Mama ist krank, und mein Papa möchte für sie kochen.'), '

Ist Mama heute gesund oder krank?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Ist Mama heute gesund oder krank?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '4. Zu viel Salz'
  AND substr(body, 1, 22) = 'Mama ist heute krank.
' AND instr(body, '

Meine Mama ist krank, und mein Papa möchte für sie kochen.') AND instr(body, '

Ist Mama heute gesund oder krank?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Grace, ihr neues Handy und ihren Enkel Daniel.
' || replace(replace(body, '

Ich bin Student, und ich rufe jeden Sonntag um sieben meine Oma an.', '

Jetzt dieselbe Geschichte, erzählt von Daniel.
Ich bin Student, und ich rufe jeden Sonntag um sieben meine Oma an.'), '

Wo studiert Daniel?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo studiert Daniel?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '5. Omas neues Handy'
  AND substr(body, 1, 21) = 'Grace lebt in Kenia.
' AND instr(body, '

Ich bin Student, und ich rufe jeden Sonntag um sieben meine Oma an.') AND instr(body, '

Wo studiert Daniel?');
UPDATE texts SET body = 'In dieser Geschichte geht es um Yusuf und sein Buch aus der Bibliothek.
' || replace(replace(body, '

Mein Sohn Yusuf liest gerne, aber er räumt nicht gerne auf.', '

Jetzt dieselbe Geschichte, erzählt von Yusufs Mama.
Mein Sohn Yusuf liest gerne, aber er räumt nicht gerne auf.'), '

Wie alt ist Yusuf?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wie alt ist Yusuf?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '6. Das Buch unter dem Bett'
  AND substr(body, 1, 66) = 'Yusuf ist neun Jahre alt, und er hat ein Buch aus der Bibliothek.
' AND instr(body, '

Mein Sohn Yusuf liest gerne, aber er räumt nicht gerne auf.') AND instr(body, '

Wie alt ist Yusuf?');
UPDATE texts SET body = 'Das ist eine Geschichte über Hana, die auf einem Markt Regenschirme verkauft.
' || replace(replace(body, '

Ich verkaufe auf dem Markt Schmuck neben Hana.', '

Jetzt dieselbe Geschichte, erzählt von der Frau neben Hana.
Ich verkaufe auf dem Markt Schmuck neben Hana.'), '

Was verkauft Hana auf dem Markt?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was verkauft Hana auf dem Markt?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '7. Regenschirme in der Sonne'
  AND substr(body, 1, 44) = 'Hana verkauft Regenschirme auf einem Markt.
' AND instr(body, '

Ich verkaufe auf dem Markt Schmuck neben Hana.') AND instr(body, '

Was verkauft Hana auf dem Markt?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Peter, der nachts in einem kleinen Hotel arbeitet.
' || replace(replace(body, '

Ich habe Urlaub, und mein Flugzeug hat viel Verspätung.', '

Jetzt dieselbe Geschichte, erzählt von dem Gast im Hotel.
Ich habe Urlaub, und mein Flugzeug hat viel Verspätung.'), '

Wo arbeitet Peter in der Nacht?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo arbeitet Peter in der Nacht?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '8. Zimmer zwölf'
  AND substr(body, 1, 69) = 'Peter arbeitet in der Nacht an der Rezeption in einem kleinen Hotel.
' AND instr(body, '

Ich habe Urlaub, und mein Flugzeug hat viel Verspätung.') AND instr(body, '

Wo arbeitet Peter in der Nacht?');
UPDATE texts SET body = 'In dieser Geschichte geht es um Anika und die grüne Pflanze neben ihrem Schreibtisch.
' || replace(replace(body, '

Mein Schreibtisch steht neben dem Schreibtisch von Anika.', '

Jetzt dieselbe Geschichte, erzählt von einem Kollegen von Anika.
Mein Schreibtisch steht neben dem Schreibtisch von Anika.'), '

Wo arbeitet Anika?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo arbeitet Anika?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '9. Die grüne Pflanze'
  AND substr(body, 1, 71) = 'Anika arbeitet in einem Büro und hat den ganzen Tag mit Zahlen zu tun.
' AND instr(body, '

Mein Schreibtisch steht neben dem Schreibtisch von Anika.') AND instr(body, '

Wo arbeitet Anika?');
UPDATE texts SET body = 'Das ist eine Geschichte über Tariq, einen starken Mann, der zum Zahnarzt geht.
' || replace(replace(body, '

Heute bin ich mit meinem Papa beim Zahnarzt.', '

Jetzt dieselbe Geschichte, erzählt von dem kleinen Mädchen.
Heute bin ich mit meinem Papa beim Zahnarzt.'), '

Was arbeitet Tariq?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was arbeitet Tariq?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '10. Die Mutige'
  AND substr(body, 1, 51) = 'Tariq baut Häuser, und er ist sehr groß und stark.
' AND instr(body, '

Heute bin ich mit meinem Papa beim Zahnarzt.') AND instr(body, '

Was arbeitet Tariq?');
UPDATE texts SET body = 'Hier ist eine Geschichte über die Bäckerin Elena, die ein großes Problem hat.
' || replace(replace(body, '

Mein Baby schläft in der Nacht nicht viel.', '

Jetzt dieselbe Geschichte, erzählt von der Nachbarin, Frau Pappas.
Mein Baby schläft in der Nacht nicht viel.'), '

Was ist Elena von Beruf?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was ist Elena von Beruf?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '11. Brot um sechs'
  AND substr(body, 1, 43) = 'Elena ist Bäckerin in einer kleinen Stadt.
' AND instr(body, '

Mein Baby schläft in der Nacht nicht viel.') AND instr(body, '

Was ist Elena von Beruf?');
UPDATE texts SET body = 'Das ist eine Geschichte über Nils, einen alten Seemann, der sehr gerne angelt.
' || replace(replace(body, '

Mein Opa kauft gerne Elektronik.', '

Jetzt dieselbe Geschichte, erzählt von Liv.
Mein Opa kauft gerne Elektronik.'), '

Was macht Nils sehr gerne?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was macht Nils sehr gerne?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '12. Der große Fisch'
  AND substr(body, 1, 56) = 'Nils ist ein alter Seemann, und jetzt hat er viel Zeit.
' AND instr(body, '

Mein Opa kauft gerne Elektronik.') AND instr(body, '

Was macht Nils sehr gerne?');
UPDATE texts SET body = 'In dieser Geschichte geht es um Amara und ihren ersten Tag in einem neuen Restaurant.
' || replace(replace(body, '

Ich esse jede Woche hier zu Mittag, und ich bestelle immer denselben Salat.', '

Jetzt dieselbe Geschichte, erzählt von dem Mann an Tisch fünf.
Ich esse jede Woche hier zu Mittag, und ich bestelle immer denselben Salat.'), '

Wo arbeitet Amara?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo arbeitet Amara?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '13. Tisch fünf'
  AND substr(body, 1, 55) = 'Heute ist Amaras erster Tag in einem neuen Restaurant.
' AND instr(body, '

Ich esse jede Woche hier zu Mittag, und ich bestelle immer denselben Salat.') AND instr(body, '

Wo arbeitet Amara?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Luca, der ein Paket in die Berge bringt.
' || replace(replace(body, '

Ich fahre jeden Tag mit dem Fahrrad auf dieser Straße.', '

Jetzt dieselbe Geschichte, erzählt von dem Mädchen mit dem Fahrrad.
Ich fahre jeden Tag mit dem Fahrrad auf dieser Straße.'), '

Was ist Luca von Beruf?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was ist Luca von Beruf?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '14. Die Karte aus Papier'
  AND substr(body, 1, 69) = 'Luca fährt einen kleinen Lastwagen, und er bringt den Leuten Pakete.
' AND instr(body, '

Ich fahre jeden Tag mit dem Fahrrad auf dieser Straße.') AND instr(body, '

Was ist Luca von Beruf?');
UPDATE texts SET body = 'In dieser Geschichte geht es um die Studentin Ines und ihre sehr schwere Tasche.
' || replace(replace(body, '

Ich mache sehr gerne Sport.', '

Jetzt dieselbe Geschichte, erzählt von Marco.
Ich mache sehr gerne Sport.'), '

Wohin zieht Ines?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wohin zieht Ines?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '15. Die schwere Tasche'
  AND substr(body, 1, 60) = 'Ines ist Studentin, und sie zieht in eine neue Wohnung ein.
' AND instr(body, '

Ich mache sehr gerne Sport.') AND instr(body, '

Wohin zieht Ines?');
UPDATE texts SET body = 'Das ist eine Geschichte über Kofi und seinen Platz im Zug.
' || replace(replace(body, '

Ich fahre nach Hause zu meiner Familie.', '

Jetzt dieselbe Geschichte, erzählt von der Frau auf dem Platz.
Ich fahre nach Hause zu meiner Familie.'), '

Wo muss Kofi heute sein?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo muss Kofi heute sein?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '16. Ein Platz, zwei Tickets'
  AND substr(body, 1, 63) = 'Kofi verkauft Handys, und heute hat er einen wichtigen Termin.
' AND instr(body, '

Ich fahre nach Hause zu meiner Familie.') AND instr(body, '

Wo muss Kofi heute sein?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Rosa und die Mathehausaufgaben von ihrer Tochter.
' || replace(replace(body, '

Meine Mama will mir helfen, aber dann ist sie frustriert.', '

Jetzt dieselbe Geschichte, erzählt von Lupe.
Meine Mama will mir helfen, aber dann ist sie frustriert.'), '

Wo arbeitet Rosa?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo arbeitet Rosa?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '17. Mathe am Küchentisch'
  AND substr(body, 1, 66) = 'Rosa arbeitet in einer Fabrik, die Tastaturen für Computer macht.
' AND instr(body, '

Meine Mama will mir helfen, aber dann ist sie frustriert.') AND instr(body, '

Wo arbeitet Rosa?');
UPDATE texts SET body = 'In dieser Geschichte geht es um Ivan, der zu viele Tomaten hat.
' || replace(replace(body, '

Ich mag meinen Nachbarn Ivan, aber ich kann keine Tomaten mehr essen.', '

Jetzt dieselbe Geschichte, erzählt von einer Nachbarin von Ivan.
Ich mag meinen Nachbarn Ivan, aber ich kann keine Tomaten mehr essen.'), '

Was hat Ivan hinter seinem Haus?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was hat Ivan hinter seinem Haus?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '18. So viele Tomaten'
  AND substr(body, 1, 50) = 'Ivan hat einen kleinen Garten hinter seinem Haus.
' AND instr(body, '

Ich mag meinen Nachbarn Ivan, aber ich kann keine Tomaten mehr essen.') AND instr(body, '

Was hat Ivan hinter seinem Haus?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Farid, Mona und das Fenster in ihrem Büro.
' || replace(replace(body, '

Ich arbeite in der Nähe von Farid und Mona, und ich habe ein Problem.', '

Jetzt dieselbe Geschichte, erzählt von jemandem aus dem Büro.
Ich arbeite in der Nähe von Farid und Mona, und ich habe ein Problem.'), '

Wo arbeiten Farid und Mona?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo arbeiten Farid und Mona?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '19. Auf oder zu'
  AND substr(body, 1, 40) = 'Farid und Mona arbeiten im selben Büro.
' AND instr(body, '

Ich arbeite in der Nähe von Farid und Mona, und ich habe ein Problem.') AND instr(body, '

Wo arbeiten Farid und Mona?');
UPDATE texts SET body = 'Das ist eine Geschichte über Arthur, der seine Brille nicht finden kann.
' || replace(replace(body, '

Mein Mann verliert jeden Tag seine Brille.', '

Jetzt dieselbe Geschichte, erzählt von June, Arthurs Frau.
Mein Mann verliert jeden Tag seine Brille.'), '

Wie alt ist Arthur?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wie alt ist Arthur?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '20. Arthurs Brille'
  AND substr(body, 1, 65) = 'Arthur ist fünfundsiebzig Jahre alt, und er arbeitet nicht mehr.
' AND instr(body, '

Mein Mann verliert jeden Tag seine Brille.') AND instr(body, '

Wie alt ist Arthur?');
UPDATE texts SET body = 'Das ist eine Geschichte über Nadia, eine Geburtstagstorte und ihre Freundin bei der Arbeit.
' || replace(replace(body, '

Meine Freundin Nadia denkt in unserer Praxis an jeden Geburtstag.', '

Jetzt dieselbe Geschichte, erzählt von Maya, Nadias Freundin.
Meine Freundin Nadia denkt in unserer Praxis an jeden Geburtstag.'), '

Wo hat Nadia gearbeitet?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo hat Nadia gearbeitet?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '21. Einen Tag zu früh'
  AND substr(body, 1, 80) = 'Nadia arbeitete bei einem Zahnarzt, und in der Praxis gab es immer viel zu tun.
' AND instr(body, '

Meine Freundin Nadia denkt in unserer Praxis an jeden Geburtstag.') AND instr(body, '

Wo hat Nadia gearbeitet?');
UPDATE texts SET body = 'Hier ist eine Geschichte über den neuen Lehrer Samuel und seinen ersten Morgen in der Schule.
' || replace(replace(body, '

Wir wollten dem neuen Lehrer einen Streich spielen.', '

Jetzt dieselbe Geschichte, erzählt von Mary, einem Mädchen aus der Klasse.
Wir wollten dem neuen Lehrer einen Streich spielen.'), '

Wer war Samuel?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wer war Samuel?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '22. Der neue Lehrer'
  AND substr(body, 1, 72) = 'Samuel war ein neuer Physiklehrer an einer kleinen Schule in der Stadt.
' AND instr(body, '

Wir wollten dem neuen Lehrer einen Streich spielen.') AND instr(body, '

Wer war Samuel?');
UPDATE texts SET body = 'In dieser Geschichte findet Marta unter ihrem Bett einen alten Brief.
' || replace(replace(body, '

Meine Schwester hat früher jeden Abend Geschichten geschrieben.', '

Jetzt dieselbe Geschichte, erzählt von jemandem aus Martas Familie.
Meine Schwester hat früher jeden Abend Geschichten geschrieben.'), '

Wo hat Marta gearbeitet?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo hat Marta gearbeitet?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '23. Ein Brief an mich selbst'
  AND substr(body, 1, 44) = 'Marta arbeitete bei einer Busfirma im Büro.
' AND instr(body, '

Meine Schwester hat früher jeden Abend Geschichten geschrieben.') AND instr(body, '

Wo hat Marta gearbeitet?');
UPDATE texts SET body = 'Das ist eine Geschichte über den Taxifahrer Ali und eine Fahrt zu einer Party.
' || replace(replace(body, '

Mein Sohn kommt nie zu spät, also habe ich mir Sorgen gemacht.', '

Jetzt dieselbe Geschichte, erzählt von Alis Mutter.
Mein Sohn kommt nie zu spät, also habe ich mir Sorgen gemacht.'), '

Wer sollte auf der Party sein?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wer sollte auf der Party sein?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '24. Der platte Reifen'
  AND substr(body, 1, 54) = 'Ali fuhr in der Stadt Taxi, aber heute hatte er frei.
' AND instr(body, '

Mein Sohn kommt nie zu spät, also habe ich mir Sorgen gemacht.') AND instr(body, '

Wer sollte auf der Party sein?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Priya, die schwimmen lernen möchte.
' || replace(replace(body, '

Ich bin zwölf, und ich gebe mit meiner Tante Schwimmunterricht.', '

Jetzt dieselbe Geschichte, erzählt von Priyas Trainerin, einem Mädchen von zwölf.
Ich bin zwölf, und ich gebe mit meiner Tante Schwimmunterricht.'), '

Wo hat Priya gearbeitet?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo hat Priya gearbeitet?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '25. Ab ins Wasser'
  AND substr(body, 1, 73) = 'Priya leitete ein kleines Kleidergeschäft in einer großen, lauten Stadt.
' AND instr(body, '

Ich bin zwölf, und ich gebe mit meiner Tante Schwimmunterricht.') AND instr(body, '

Wo hat Priya gearbeitet?');
UPDATE texts SET body = 'Das ist eine Geschichte über Jonas und seine kaputte Waschmaschine.
' || replace(replace(body, '

Mein Bruder hat normalerweise gute Ideen, aber nicht letztes Wochenende.', '

Jetzt dieselbe Geschichte, erzählt von der Schwester von Jonas.
Mein Bruder hat normalerweise gute Ideen, aber nicht letztes Wochenende.'), '

Was ist an einem Samstag stehen geblieben?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was ist an einem Samstag stehen geblieben?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '26. Die Waschmaschine'
  AND substr(body, 1, 93) = 'An einem Samstag blieb die Waschmaschine von Jonas stehen, mit seiner ganzen Kleidung darin.
' AND instr(body, '

Mein Bruder hat normalerweise gute Ideen, aber nicht letztes Wochenende.') AND instr(body, '

Was ist an einem Samstag stehen geblieben?');
UPDATE texts SET body = 'Hier ist eine Geschichte über den Nachtwächter Chen, der ein seltsames Geräusch hört.
' || replace(replace(body, '

Ich bin früh aufgewacht und habe in meinem Hof ein leeres Bett gefunden.', '

Jetzt dieselbe Geschichte, erzählt von dem Bauern von nebenan.
Ich bin früh aufgewacht und habe in meinem Hof ein leeres Bett gefunden.'), '

Wo hat Chen gearbeitet?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo hat Chen gearbeitet?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '27. Das Geräusch in der Nacht'
  AND substr(body, 1, 50) = 'Chen war Nachtwächter in einem großen Supermarkt.
' AND instr(body, '

Ich bin früh aufgewacht und habe in meinem Hof ein leeres Bett gefunden.') AND instr(body, '

Wo hat Chen gearbeitet?');
UPDATE texts SET body = 'Das ist eine Geschichte über Fatima, ihre Kinder und eine Kiste vor der Tür.
' || replace(replace(body, '

Unsere Nachbarin ist spät nach Hause gekommen, und wir haben ihr die Kiste gebracht.', '

Jetzt dieselbe Geschichte, erzählt von einem von Fatimas Jungen.
Unsere Nachbarin ist spät nach Hause gekommen, und wir haben ihr die Kiste gebracht.'), '

Mit wem hat Fatima gewohnt?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Mit wem hat Fatima gewohnt?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '28. Die Kiste, die sprechen konnte'
  AND substr(body, 1, 63) = 'Fatima wohnte mit ihren zwei Jungen und ihrer kleinen Tochter.
' AND instr(body, '

Unsere Nachbarin ist spät nach Hause gekommen, und wir haben ihr die Kiste gebracht.') AND instr(body, '

Mit wem hat Fatima gewohnt?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Walter, der bei einem Lauf in der Stadt mitmachen will.
' || replace(replace(body, '

Mein Mann hört nie auf mich oder auf den Arzt.', '

Jetzt dieselbe Geschichte, erzählt von Walters Frau.
Mein Mann hört nie auf mich oder auf den Arzt.'), '

Wer war Walter?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wer war Walter?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '29. Der letzte Platz'
  AND substr(body, 1, 64) = 'Walter war ein Briefträger in Rente, und er war dreiundsechzig.
' AND instr(body, '

Mein Mann hört nie auf mich oder auf den Arzt.') AND instr(body, '

Wer war Walter?');
UPDATE texts SET body = 'Das ist eine Geschichte über Sofia und den alten grünen Stuhl von ihrem Vater.
' || replace(replace(body, '

Ich bin eine Frau, die alte Sachen kauft und verkauft.', '

Jetzt dieselbe Geschichte, erzählt von der Frau, die den Stuhl gekauft hat.
Ich bin eine Frau, die alte Sachen kauft und verkauft.'), '

Was hat Sofia von Beruf gemacht?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was hat Sofia von Beruf gemacht?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '30. Der grüne Stuhl'
  AND substr(body, 1, 80) = 'Sofia schnitt Haare in einem kleinen Geschäft an einer Straße mit viel Verkehr.
' AND instr(body, '

Ich bin eine Frau, die alte Sachen kauft und verkauft.') AND instr(body, '

Was hat Sofia von Beruf gemacht?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Kwame, der eine kleine Farm hat und auf Regen wartet.
' || replace(replace(body, '

Mein Enkel liebt sein Radio.', '

Jetzt dieselbe Geschichte, erzählt von Kwames Großmutter.
Mein Enkel liebt sein Radio.'), '

Was sagte das Radio am Montag?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was sagte das Radio am Montag?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '31. Morgen Regen'
  AND substr(body, 1, 58) = 'Kwame hatte eine kleine Farm und einen großen Sack Samen.
' AND instr(body, '

Mein Enkel liebt sein Radio.') AND instr(body, '

Was sagte das Radio am Montag?');
UPDATE texts SET body = 'Das ist eine Geschichte über Dina und einen sehr müden Mann in ihrer Apotheke.
' || replace(replace(body, '

Die letzte Woche werde ich nicht vergessen.', '

Jetzt dieselbe Geschichte, erzählt von dem Mann mit dem Husten.
Die letzte Woche werde ich nicht vergessen.'), '

Wer arbeitete in der Apotheke?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wer arbeitete in der Apotheke?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '32. Lies das Etikett'
  AND substr(body, 1, 64) = 'Dina arbeitete in einer kleinen Apotheke und verkaufte Medizin.
' AND instr(body, '

Die letzte Woche werde ich nicht vergessen.') AND instr(body, '

Wer arbeitete in der Apotheke?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Leila, ihre erste Arbeit und ihren ersten Lohn.
' || replace(replace(body, '

Meine Tochter hat ihre erste Arbeit.', '

Jetzt dieselbe Geschichte, erzählt von Leilas Vater.
Meine Tochter hat ihre erste Arbeit.'), '

Was fing Leila letzten Monat an?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was fing Leila letzten Monat an?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '33. Der erste Lohn'
  AND substr(body, 1, 68) = 'Leila fing letzten Monat ihre erste Arbeit in einem großen Büro an.
' AND instr(body, '

Meine Tochter hat ihre erste Arbeit.') AND instr(body, '

Was fing Leila letzten Monat an?');
UPDATE texts SET body = 'Das ist eine Geschichte über den kleinen Pablo und seinen Wackelzahn.
' || replace(replace(body, '

Mein kleiner Bruder hat heute einen Zahn verloren, oder fast verloren.', '

Jetzt dieselbe Geschichte, erzählt von Pablos großer Schwester.
Mein kleiner Bruder hat heute einen Zahn verloren, oder fast verloren.'), '

Wie alt war Pablo?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wie alt war Pablo?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '34. Der verlorene Zahn'
  AND substr(body, 1, 54) = 'Pablo war sechs Jahre alt und hatte einen Wackelzahn.
' AND instr(body, '

Mein kleiner Bruder hat heute einen Zahn verloren, oder fast verloren.') AND instr(body, '

Wie alt war Pablo?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Hassan, der einer Familie beim Umzug hilft.
' || replace(replace(body, '

Letzte Woche sind wir in eine neue Wohnung gezogen, und das werde ich nie vergessen.', '

Jetzt dieselbe Geschichte, erzählt von der Mutter der Familie.
Letzte Woche sind wir in eine neue Wohnung gezogen, und das werde ich nie vergessen.'), '

Was war Hassans Arbeit?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was war Hassans Arbeit?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '35. Karton Nummer neun'
  AND substr(body, 1, 73) = 'Hassans Arbeit war es, Leuten beim Umzug in ein neues Zuhause zu helfen.
' AND instr(body, '

Letzte Woche sind wir in eine neue Wohnung gezogen, und das werde ich nie vergessen.') AND instr(body, '

Was war Hassans Arbeit?');
UPDATE texts SET body = 'Das ist eine Geschichte über Olga und einen alten Mann, den sie jeden Morgen sieht.
' || replace(replace(body, '

Ich wohne seit dreißig Jahren in dieser Straße.', '

Jetzt dieselbe Geschichte, erzählt von dem alten Mann mit dem Hund.
Ich wohne seit dreißig Jahren in dieser Straße.'), '

Wer machte Fotos von der Straße?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wer machte Fotos von der Straße?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '36. Dieselbe Straße'
  AND substr(body, 1, 51) = 'Olga reiste viel und machte für ihre Arbeit Fotos.
' AND instr(body, '

Ich wohne seit dreißig Jahren in dieser Straße.') AND instr(body, '

Wer machte Fotos von der Straße?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Raj und das Essen, das er ins Büro mitbringt.
' || replace(replace(body, '

Raj ist der schlechteste Lügner in unserem Büro.', '

Jetzt dieselbe Geschichte, erzählt von jemandem aus dem Büro.
Raj ist der schlechteste Lügner in unserem Büro.'), '

Was brachten die Leute am Freitag ins Büro mit?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was brachten die Leute am Freitag ins Büro mit?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '37. Das Mittagessen im Büro'
  AND substr(body, 1, 60) = 'Am Freitag brachten alle im Büro etwas zum Mittagessen mit.
' AND instr(body, '

Raj ist der schlechteste Lügner in unserem Büro.') AND instr(body, '

Was brachten die Leute am Freitag ins Büro mit?');
UPDATE texts SET body = 'Das ist eine Geschichte über Emil, eine alte Jacke und eine alte Fahrkarte.
' || replace(replace(body, '

Als ich jung war, wollte ich Schauspieler werden.', '

Jetzt dieselbe Geschichte, erzählt von Emils Großvater.
Als ich jung war, wollte ich Schauspieler werden.'), '

Was fand Emil in dem Karton?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was fand Emil in dem Karton?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '38. Opas Jacke'
  AND substr(body, 1, 70) = 'Emil fand in einem Karton die alte braune Jacke von seinem Großvater.
' AND instr(body, '

Als ich jung war, wollte ich Schauspieler werden.') AND instr(body, '

Was fand Emil in dem Karton?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Lucia, den alten Herrn Silva und einen grünen Papagei.
' || replace(replace(body, '

Ich habe Coco seit fünfzehn Jahren.', '

Jetzt dieselbe Geschichte, erzählt von Herrn Silva.
Ich habe Coco seit fünfzehn Jahren.'), '

Wer hatte einen Papagei?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wer hatte einen Papagei?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '39. Was der Vogel sagte'
  AND substr(body, 1, 74) = 'Lucia hatte eine neue Arbeit: Sie kümmerte sich um den alten Herrn Silva.
' AND instr(body, '

Ich habe Coco seit fünfzehn Jahren.') AND instr(body, '

Wer hatte einen Papagei?');
UPDATE texts SET body = 'Das ist eine Geschichte über die Tierärztin Astrid und einen Wintermorgen mit viel Schnee.
' || replace(replace(body, '

Ich erzähle euch vom längsten Morgen in diesem Jahr.', '

Jetzt dieselbe Geschichte, erzählt von dem Bauern mit der kranken Kuh.
Ich erzähle euch vom längsten Morgen in diesem Jahr.'), '

Was war Astrids Arbeit?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was war Astrids Arbeit?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '40. Schnee auf der Straße'
  AND substr(body, 1, 46) = 'Astrid war Tierärztin in einer kleinen Stadt.
' AND instr(body, '

Ich erzähle euch vom längsten Morgen in diesem Jahr.') AND instr(body, '

Was war Astrids Arbeit?');
UPDATE texts SET body = 'Das ist eine Geschichte über Rafael, der Essen ausliefert und dessen Handy immer ausgeht.
' || replace(replace(body, '

Mein Bruder Rafael wollte letzte Woche ein neues Handy kaufen.', '

Jetzt dieselbe Geschichte, erzählt von Rafaels Schwester.
Mein Bruder Rafael wollte letzte Woche ein neues Handy kaufen.'), '

Warum muss Rafaels Handy den ganzen Tag funktionieren?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Warum muss Rafaels Handy den ganzen Tag funktionieren?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '41. Reparieren oder kaufen'
  AND substr(body, 1, 97) = 'Rafael liefert in der ganzen Stadt Essen aus, deshalb ist sein Handy das Wichtigste, was er hat.
' AND instr(body, '

Mein Bruder Rafael wollte letzte Woche ein neues Handy kaufen.') AND instr(body, '

Warum muss Rafaels Handy den ganzen Tag funktionieren?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Thu, die eine schnelle Nähmaschine kaufen will.
' || replace(replace(body, '

Ich bin Thus Tante, und ich will euch erzählen, wie ich mich an diesem Abend gefühlt habe.', '

Jetzt dieselbe Geschichte, erzählt von Thus Tante.
Ich bin Thus Tante, und ich will euch erzählen, wie ich mich an diesem Abend gefühlt habe.'), '

Warum tun Thus Finger weh?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Warum tun Thus Finger weh?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '42. Die Nähmaschine'
  AND substr(body, 1, 87) = 'Thu arbeitet an einem kleinen Stand auf dem Markt, wo sie Kleidung von Hand repariert.
' AND instr(body, '

Ich bin Thus Tante, und ich will euch erzählen, wie ich mich an diesem Abend gefühlt habe.') AND instr(body, '

Warum tun Thus Finger weh?');
UPDATE texts SET body = 'In dieser Geschichte geht es um Noor, die allergisch gegen Nüsse ist, und ein Abendessen.
' || replace(replace(body, '

Mein Sohn Sam hat ein gutes Herz, aber er vergisst oft Dinge.', '

Jetzt dieselbe Geschichte, erzählt von Sams Mutter.
Mein Sohn Sam hat ein gutes Herz, aber er vergisst oft Dinge.'), '

Wogegen ist Noor allergisch?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wogegen ist Noor allergisch?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '43. Bitte keine Nüsse'
  AND substr(body, 1, 70) = 'Noor studiert an der Universität, und sie ist allergisch gegen Nüsse.
' AND instr(body, '

Mein Sohn Sam hat ein gutes Herz, aber er vergisst oft Dinge.') AND instr(body, '

Wogegen ist Noor allergisch?');
UPDATE texts SET body = 'Unsere nächste Geschichte handelt von Bilal, der plötzlich zu Fuß zur Arbeit geht.
' || replace(replace(body, '

Als mein Arzt gesagt hat, dass ich zu Fuß gehen soll, habe ich zu Hause niemandem etwas gesagt.', '

Jetzt dieselbe Geschichte, erzählt von Bilal, dem Vater.
Als mein Arzt gesagt hat, dass ich zu Fuß gehen soll, habe ich zu Hause niemandem etwas gesagt.'), '

Wie ist Bilal jahrelang zur Arbeit gekommen?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wie ist Bilal jahrelang zur Arbeit gekommen?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '44. Warum Papa zu Fuß geht'
  AND substr(body, 1, 72) = 'Bilal ist Buchhalter, und seit Jahren fährt er mit dem Auto zur Arbeit.
' AND instr(body, '

Als mein Arzt gesagt hat, dass ich zu Fuß gehen soll, habe ich zu Hause niemandem etwas gesagt.') AND instr(body, '

Wie ist Bilal jahrelang zur Arbeit gekommen?');
UPDATE texts SET body = 'In dieser Geschichte teilen Irina und Koji einen Schreibtisch, treffen sich aber nie.
' || replace(replace(body, '

Ich bin Koji, und ich erzähle euch das aus meiner Sicht.', '

Jetzt dieselbe Geschichte, erzählt von Koji.
Ich bin Koji, und ich erzähle euch das aus meiner Sicht.'), '

Warum schreibt Irina den ersten Zettel?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Warum schreibt Irina den ersten Zettel?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '45. Der gemeinsame Schreibtisch'
  AND substr(body, 1, 104) = 'Irina und Koji benutzen in einem Büro denselben Schreibtisch, obwohl sie sich noch nie getroffen haben.
' AND instr(body, '

Ich bin Koji, und ich erzähle euch das aus meiner Sicht.') AND instr(body, '

Warum schreibt Irina den ersten Zettel?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Mateo, der für seine Tochter ein Gratisklavier findet.
' || replace(replace(body, '

Mein Papa sagt, dass das Klavier die teuerste Gratissache in seinem Leben war.', '

Jetzt dieselbe Geschichte, erzählt von Mateos Tochter.
Mein Papa sagt, dass das Klavier die teuerste Gratissache in seinem Leben war.'), '

Warum bekommt Mateos Tochter ein Klavier?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Warum bekommt Mateos Tochter ein Klavier?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '46. Ein Klavier gratis'
  AND substr(body, 1, 78) = 'Mateo ist Mechaniker, und seine Tochter wünscht sich schon lange ein Klavier.
' AND instr(body, '

Mein Papa sagt, dass das Klavier die teuerste Gratissache in seinem Leben war.') AND instr(body, '

Warum bekommt Mateos Tochter ein Klavier?');
UPDATE texts SET body = 'Das ist eine Geschichte über Aisha, die mit fünfzig wieder in die Schule geht.
' || replace(replace(body, '

Ich hatte seit über dreißig Jahren nicht mehr gelernt, als ich in dieses Klassenzimmer gegangen bin.', '

Jetzt dieselbe Geschichte, erzählt von Aisha.
Ich hatte seit über dreißig Jahren nicht mehr gelernt, als ich in dieses Klassenzimmer gegangen bin.'), '

Warum hat Aisha nie die Abschlussprüfung gemacht?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Warum hat Aisha nie die Abschlussprüfung gemacht?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '47. Abendschule'
  AND substr(body, 1, 96) = 'Aisha ist fünfzig, sie hat einen Enkel, und sie hat entschieden, wieder in die Schule zu gehen.
' AND instr(body, '

Ich hatte seit über dreißig Jahren nicht mehr gelernt, als ich in dieses Klassenzimmer gegangen bin.') AND instr(body, '

Warum hat Aisha nie die Abschlussprüfung gemacht?');
UPDATE texts SET body = 'Unsere Geschichte handelt von den Nachbarn Ana und Viktor und einem Pflaumenbaum.
' || replace(replace(body, '

Ich wohne nebenan, und ich habe Ana und Viktor viele Sommer lang beobachtet.', '

Jetzt dieselbe Geschichte, erzählt von jemandem von nebenan.
Ich wohne nebenan, und ich habe Ana und Viktor viele Sommer lang beobachtet.'), '

Wo wächst der Pflaumenbaum?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo wächst der Pflaumenbaum?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '48. Der Obstbaum'
  AND substr(body, 1, 81) = 'Ana und Viktor sind Nachbarn, und zwischen ihren Gärten ist eine niedrige Mauer.
' AND instr(body, '

Ich wohne nebenan, und ich habe Ana und Viktor viele Sommer lang beobachtet.') AND instr(body, '

Wo wächst der Pflaumenbaum?');
UPDATE texts SET body = 'Das ist eine Geschichte über Joy, eine vorsichtige Kassiererin, die einen Fehler macht.
' || replace(replace(body, '

Ich reise viel für die Arbeit, und ich sehe mir mein Wechselgeld selten an.', '

Jetzt dieselbe Geschichte, erzählt von dem Kunden.
Ich reise viel für die Arbeit, und ich sehe mir mein Wechselgeld selten an.'), '

Wo arbeitet Joy?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo arbeitet Joy?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '49. Zu viel Wechselgeld'
  AND substr(body, 1, 99) = 'Joy ist Kassiererin in einem kleinen Laden in der Nähe vom Flughafen, und sie ist sehr vorsichtig.
' AND instr(body, '

Ich reise viel für die Arbeit, und ich sehe mir mein Wechselgeld selten an.') AND instr(body, '

Wo arbeitet Joy?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Minh, der eine Woche ohne Bildschirm will.
' || replace(replace(body, '

Unsere Familie redet immer noch über die Woche, in der Papa seine Regel gemacht hat.', '

Jetzt dieselbe Geschichte, erzählt von Minhs Tochter.
Unsere Familie redet immer noch über die Woche, in der Papa seine Regel gemacht hat.'), '

Warum macht Minh die neue Regel?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Warum macht Minh die neue Regel?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '50. Eine Woche ohne Bildschirm'
  AND substr(body, 1, 74) = 'Minh denkt, dass seine Familie zu viel Zeit vor dem Bildschirm verbringt.
' AND instr(body, '

Unsere Familie redet immer noch über die Woche, in der Papa seine Regel gemacht hat.') AND instr(body, '

Warum macht Minh die neue Regel?');
UPDATE texts SET body = 'In dieser Geschichte geht es um Karim, dessen Cousine Samira zwei Tage bleiben will.
' || replace(replace(body, '

Ich wollte nur zwei Tage bleiben, weil ich kein Problem sein wollte.', '

Jetzt dieselbe Geschichte, erzählt von Samira, Karims Cousine.
Ich wollte nur zwei Tage bleiben, weil ich kein Problem sein wollte.'), '

Warum ruft Samira Karim an?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Warum ruft Samira Karim an?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '51. Die Cousine, die geblieben ist'
  AND substr(body, 1, 89) = 'Karim arbeitet in Frankreich nachts als Bäcker, deshalb schläft er normalerweise am Tag.
' AND instr(body, '

Ich wollte nur zwei Tage bleiben, weil ich kein Problem sein wollte.') AND instr(body, '

Warum ruft Samira Karim an?');
UPDATE texts SET body = 'Das ist eine Geschichte über die Geschwister Mina und Jun, die sich ein Zimmer teilen.
' || replace(replace(body, '

Meine Schwester denkt, dass sie die Chefin von allem ist, also hat sie eine Linie gemacht.', '

Jetzt dieselbe Geschichte, erzählt von Jun, Minas Bruder.
Meine Schwester denkt, dass sie die Chefin von allem ist, also hat sie eine Linie gemacht.'), '

Wo wohnen Mina und Jun?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo wohnen Mina und Jun?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '52. Ein Zimmer für zwei'
  AND substr(body, 1, 86) = 'Mina und ihr Bruder Jun sind zwei Kinder in Südkorea, und sie teilen sich ein Zimmer.
' AND instr(body, '

Meine Schwester denkt, dass sie die Chefin von allem ist, also hat sie eine Linie gemacht.') AND instr(body, '

Wo wohnen Mina und Jun?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Dr. Mensah, die sich an ihrem freien Tag ausruhen will.
' || replace(replace(body, '

Ich wollte die Ärztin nicht stören, weil alle wissen, dass der Montag ihr besonderer freier Tag ist.', '

Jetzt dieselbe Geschichte, erzählt von dem Vater mit dem Baby.
Ich wollte die Ärztin nicht stören, weil alle wissen, dass der Montag ihr besonderer freier Tag ist.'), '

Warum sitzt Dr. Mensah unter dem Baum?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Warum sitzt Dr. Mensah unter dem Baum?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '53. Der freie Tag der Ärztin'
  AND substr(body, 1, 98) = 'Dr. Mensah ist eine engagierte Ärztin in einem Dorf in Ghana, und heute hat sie ihren freien Tag.
' AND instr(body, '

Ich wollte die Ärztin nicht stören, weil alle wissen, dass der Montag ihr besonderer freier Tag ist.') AND instr(body, '

Warum sitzt Dr. Mensah unter dem Baum?');
UPDATE texts SET body = 'Das ist eine Geschichte über Ruth, der in einem langen Meeting sehr langweilig ist.
' || replace(replace(body, '

Ich hatte jahrelang erfolgreich in der Firma gearbeitet, und ich hatte noch nie eine falsche Nachricht geschickt.', '

Jetzt dieselbe Geschichte, erzählt von Ruth.
Ich hatte jahrelang erfolgreich in der Firma gearbeitet, und ich hatte noch nie eine falsche Nachricht geschickt.'), '

Wo arbeitet Ruth?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo arbeitet Ruth?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '54. An den Chef geschickt'
  AND substr(body, 1, 82) = 'Ruth arbeitet am Empfang in einer Firma in Australien, die Gartenstühle verkauft.
' AND instr(body, '

Ich hatte jahrelang erfolgreich in der Firma gearbeitet, und ich hatte noch nie eine falsche Nachricht geschickt.') AND instr(body, '

Wo arbeitet Ruth?');
UPDATE texts SET body = 'Unsere nächste Geschichte handelt von Trainer André und seiner Fußballmannschaft für Kinder.
' || replace(replace(body, '

Ich bin Amina, und ich hatte kein einziges Tor vergessen, das die andere Mannschaft geschossen hat.', '

Jetzt dieselbe Geschichte, erzählt von Amina, der besten Spielerin.
Ich bin Amina, und ich hatte kein einziges Tor vergessen, das die andere Mannschaft geschossen hat.'), '

Was macht André in Kamerun?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was macht André in Kamerun?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '55. Das Mannschaftsfoto'
  AND substr(body, 1, 85) = 'André trainiert eine Fußballmannschaft für Kinder in einer kleinen Stadt in Kamerun.
' AND instr(body, '

Ich bin Amina, und ich hatte kein einziges Tor vergessen, das die andere Mannschaft geschossen hat.') AND instr(body, '

Was macht André in Kamerun?');
UPDATE texts SET body = 'In dieser Geschichte sitzt der Lehrer Dmitri an einem Flughafen im Nebel fest.
' || replace(replace(body, '

Ich hatte ein sehr wichtiges Meeting in der Stadt, und ich hatte jede Minute geplant.', '

Jetzt dieselbe Geschichte, erzählt von dem Geschäftsmann.
Ich hatte ein sehr wichtiges Meeting in der Stadt, und ich hatte jede Minute geplant.'), '

Warum kann kein Flugzeug abfliegen?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Warum kann kein Flugzeug abfliegen?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '56. Nebel am Flughafen'
  AND substr(body, 1, 98) = 'Dmitri ist Lehrer in Georgien, und er fliegt in eine große Stadt, um seine Schwester zu besuchen.
' AND instr(body, '

Ich hatte ein sehr wichtiges Meeting in der Stadt, und ich hatte jede Minute geplant.') AND instr(body, '

Warum kann kein Flugzeug abfliegen?');
UPDATE texts SET body = 'Hier ist eine Geschichte über Carmen und die Suppe von ihrer Großmutter.
' || replace(replace(body, '

Meine Tochter kennt sich sehr gut mit Motoren aus, aber eine Suppe ist kein Motor.', '

Jetzt dieselbe Geschichte, erzählt von Carmens Mutter.
Meine Tochter kennt sich sehr gut mit Motoren aus, aber eine Suppe ist kein Motor.'), '

Was ist Carmens Arbeit?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was ist Carmens Arbeit?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '57. Die Zutat, die fehlt'
  AND substr(body, 1, 76) = 'Carmen repariert in Spanien Stadtbusse, und sie kann fast alles reparieren.
' AND instr(body, '

Meine Tochter kennt sich sehr gut mit Motoren aus, aber eine Suppe ist kein Motor.') AND instr(body, '

Was ist Carmens Arbeit?');
UPDATE texts SET body = 'Das ist eine Geschichte über Tunde, der für einen Freund eine Rede halten muss.
' || replace(replace(body, '

Ich bin Emeka, und ich mag keine Reden, besonders wenn die Reden über mich sind.', '

Jetzt dieselbe Geschichte, erzählt von Emeka, Tundes Freund.
Ich bin Emeka, und ich mag keine Reden, besonders wenn die Reden über mich sind.'), '

Wo arbeitet Tunde?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wo arbeitet Tunde?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '58. Drei Minuten'
  AND substr(body, 1, 101) = 'Tunde arbeitet in einem großen Lager in Nigeria, wo er Kartons trägt und Autos und Lastwagen belädt.
' AND instr(body, '

Ich bin Emeka, und ich mag keine Reden, besonders wenn die Reden über mich sind.') AND instr(body, '

Wo arbeitet Tunde?');
UPDATE texts SET body = 'Das ist eine Geschichte über Zofia, die achtzig ist, und ihren neuen Nachbarn Sami.
' || replace(replace(body, '

Ich habe nicht viel Englisch gesprochen, als ich gekommen bin, und ich war zu schüchtern, um nach etwas zu fragen.', '

Jetzt dieselbe Geschichte, erzählt von Sami, dem neuen Nachbarn.
Ich habe nicht viel Englisch gesprochen, als ich gekommen bin, und ich war zu schüchtern, um nach etwas zu fragen.'), '

Wie alt ist Zofia?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Wie alt ist Zofia?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '59. Wörter über den Zaun'
  AND substr(body, 1, 66) = 'Zofia ist achtzig Jahre alt, aber sie hat immer noch viel zu tun.
' AND instr(body, '

Ich habe nicht viel Englisch gesprochen, als ich gekommen bin, und ich war zu schüchtern, um nach etwas zu fragen.') AND instr(body, '

Wie alt ist Zofia?');
UPDATE texts SET body = 'In dieser Geschichte geht es um die Bibliothekarin Yara, deren kleine Bibliothek vielleicht schließt.
' || replace(replace(body, '

Ich bin mit Zahlen über Kosten und Nachfrage zum Meeting gekommen, weil die Stadt mich gebeten hatte, Geld zu sparen.', '

Jetzt dieselbe Geschichte, erzählt von dem Mann von der Stadt.
Ich bin mit Zahlen über Kosten und Nachfrage zum Meeting gekommen, weil die Stadt mich gebeten hatte, Geld zu sparen.'), '

Was ist Yaras Arbeit?', '

Jetzt ein paar Fragen zur Geschichte. Du kannst antworten oder einfach zuhören.
Was ist Yaras Arbeit?')
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '60. Die kleine Bibliothek'
  AND substr(body, 1, 100) = 'Yara ist Bibliothekarin in Jordanien, und sie arbeitet seit Jahren in derselben kleinen Bibliothek.
' AND instr(body, '

Ich bin mit Zahlen über Kosten und Nachfrage zum Meeting gekommen, weil die Stadt mich gebeten hatte, Geld zu sparen.') AND instr(body, '

Was ist Yaras Arbeit?');
