-- Everyday Stories: corrections, so that every line says the same in all languages: a line is shown as
-- the translation of the same line (src/lib/stories.ts). Only a line that still reads as published is changed.
-- vi
UPDATE texts SET body = replace(body, 'Chị Nadia từng làm việc cho một nha sĩ ở một văn phòng bận rộn.', 'Chị Nadia làm việc cho một nha sĩ ở một văn phòng bận rộn.'), words = ''
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '21. Sớm một ngày' AND instr(body, 'Chị Nadia từng làm việc cho một nha sĩ ở một văn phòng bận rộn.');
-- id
UPDATE texts SET body = replace(body, 'Sekarang cerita yang sama, diceritakan oleh adik Marta.', 'Sekarang cerita yang sama, diceritakan oleh seseorang di keluarga Marta.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '23. Surat untuk Diri Sendiri' AND instr(body, 'Sekarang cerita yang sama, diceritakan oleh adik Marta.');
UPDATE texts SET body = replace(body, 'Sekarang cerita yang sama, diceritakan oleh pelatih kecil Priya.', 'Sekarang cerita yang sama, diceritakan oleh pelatih Priya, seorang anak perempuan berumur dua belas tahun.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '25. Masuk ke Air' AND instr(body, 'Sekarang cerita yang sama, diceritakan oleh pelatih kecil Priya.');
UPDATE texts SET body = replace(body, 'Cerita kita berikutnya tentang Pelatih André dan tim sepak bola anak-anaknya.', 'Cerita kita berikutnya tentang Pelatih André dan tim sepak bola anak-anak asuhannya.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '55. Foto Tim' AND instr(body, 'Cerita kita berikutnya tentang Pelatih André dan tim sepak bola anak-anaknya.');
-- ar
UPDATE texts SET body = replace(body, 'وَالْآنَ الْقِصَّةُ نَفْسُهَا عَلَى لِسَانِ الرَّجُلِ الطَّوِيلِ الَّذِي كَانَ فِي الْحَافِلَةِ.', 'وَالْآنَ الْقِصَّةُ نَفْسُهَا عَلَى لِسَانِ الرَّجُلِ ذِي الْبَدْلَةِ الْجَدِيدَةِ.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ar' AND category = 'Everyday Stories' AND title = '2. صُنْدُوقُ الْغَدَاءِ فِي الْحَافِلَةِ' AND instr(body, 'وَالْآنَ الْقِصَّةُ نَفْسُهَا عَلَى لِسَانِ الرَّجُلِ الطَّوِيلِ الَّذِي كَانَ فِي الْحَافِلَةِ.');
-- es
UPDATE texts SET body = replace(body, '“Doce es mi habitación en el último hotel”, dice.', '“Doce es mi habitación en el hotel anterior”, dice.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '8. La habitación doce' AND instr(body, '“Doce es mi habitación en el último hotel”, dice.');
UPDATE texts SET body = replace(body, 'No quería decirle a Nadia que había llegado un día antes.', 'No quería decirle a Nadia que se había adelantado un día.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '21. Un día antes' AND instr(body, 'No quería decirle a Nadia que había llegado un día antes.');
UPDATE texts SET body = replace(body, 'Lo llamé mientras veía la televisión.', 'Lo llamé mientras él veía la televisión.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '31. Mañana va a llover' AND instr(body, 'Lo llamé mientras veía la televisión.');
UPDATE texts SET body = replace(body, 'Las letras eran muy pequeñas, así que puso el frasco muy lejos.', 'Las letras eran muy pequeñas, así que alejó mucho el frasco.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '32. Lee la etiqueta' AND instr(body, 'Las letras eran muy pequeñas, así que puso el frasco muy lejos.');
-- fr
UPDATE texts SET body = replace(body, 'Son frère, qui déteste faire de la peine aux gens, dit que la soupe n''est pas mal, et ça, c''est pire que tout.', 'Son frère, qui déteste faire de la peine aux gens, dit que la soupe est très bonne, et ça, c''est pire que tout.'), words = ''
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '57. L''ingrédient qui manque' AND instr(body, 'Son frère, qui déteste faire de la peine aux gens, dit que la soupe n''est pas mal, et ça, c''est pire que tout.');
UPDATE texts SET body = replace(body, 'Des études récentes disent que les gens empruntent moins de livres qu''avant.', 'Des études récentes disent que moins de gens empruntent des livres qu''avant.'), words = ''
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '60. La petite bibliothèque' AND instr(body, 'Des études récentes disent que les gens empruntent moins de livres qu''avant.');
-- de
UPDATE texts SET body = replace(body, 'Er findet Socken, Hausaufgaben in Geschichte und Physik und sogar alte Pizza.', 'Er findet Socken, Hausaufgaben in Geschichte und Naturwissenschaften und sogar alte Pizza.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '6. Das Buch unter dem Bett' AND instr(body, 'Er findet Socken, Hausaufgaben in Geschichte und Physik und sogar alte Pizza.');
UPDATE texts SET body = replace(body, '„Du hast den Weg sehr gut gefunden“, sagt Luca.', '„Du kennst den Weg sehr gut“, sagt Luca.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '14. Die Karte aus Papier' AND instr(body, '„Du hast den Weg sehr gut gefunden“, sagt Luca.');
UPDATE texts SET body = replace(body, 'Samuel war ein neuer Physiklehrer an einer kleinen Schule in der Stadt.', 'Samuel war ein neuer Lehrer für Naturwissenschaften an einer kleinen Schule in der Stadt.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '22. Der neue Lehrer' AND instr(body, 'Samuel war ein neuer Physiklehrer an einer kleinen Schule in der Stadt.');
UPDATE texts SET body = replace(body, '„Peter wird uns sagen, was Physik ist“, hat er gesagt.', '„Peter wird uns sagen, was Naturwissenschaft ist“, hat er gesagt.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '22. Der neue Lehrer' AND instr(body, '„Peter wird uns sagen, was Physik ist“, hat er gesagt.');
UPDATE texts SET body = replace(body, 'Jetzt ist es für mich nicht mehr so schwer, Physik zu lernen.', 'Jetzt ist es für mich nicht mehr so schwer, Naturwissenschaften zu lernen.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '22. Der neue Lehrer' AND instr(body, 'Jetzt ist es für mich nicht mehr so schwer, Physik zu lernen.');
UPDATE texts SET body = replace(body, 'Bald mache ich meinen Abschluss, und ich möchte an der Universität Physik studieren.', 'Bald mache ich meinen Abschluss, und ich möchte an der Universität Naturwissenschaften studieren.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '22. Der neue Lehrer' AND instr(body, 'Bald mache ich meinen Abschluss, und ich möchte an der Universität Physik studieren.');
UPDATE texts SET body = replace(body, 'Er war ein neuer Physiklehrer an einer kleinen Schule in der Stadt.', 'Er war ein neuer Lehrer für Naturwissenschaften an einer kleinen Schule in der Stadt.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '22. Der neue Lehrer' AND instr(body, 'Er war ein neuer Physiklehrer an einer kleinen Schule in der Stadt.');
UPDATE texts SET body = replace(body, 'Wo möchte das Mädchen Physik studieren?', 'Wo möchte das Mädchen Naturwissenschaften studieren?'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '22. Der neue Lehrer' AND instr(body, 'Wo möchte das Mädchen Physik studieren?');
UPDATE texts SET body = replace(body, 'Sie möchte an der Universität Physik studieren.', 'Sie möchte an der Universität Naturwissenschaften studieren.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '22. Der neue Lehrer' AND instr(body, 'Sie möchte an der Universität Physik studieren.');
UPDATE texts SET body = replace(body, '„Ich spare bis nächsten Monat dafür“, sagte Leila.', '„Nächsten Monat spare ich dafür“, sagte Leila.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '33. Der erste Lohn' AND instr(body, '„Ich spare bis nächsten Monat dafür“, sagte Leila.');
UPDATE texts SET body = replace(body, 'Hier ist eine Geschichte über Carmen und die Suppe von ihrer Großmutter.', 'Hier ist eine Geschichte über Carmen, die die Suppe von ihrer Großmutter kochen will.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '57. Die Zutat, die fehlt' AND instr(body, 'Hier ist eine Geschichte über Carmen und die Suppe von ihrer Großmutter.');
-- it
UPDATE texts SET body = replace(body, 'Questa è la storia di Tariq, un uomo grande e forte che va dal dentista.', 'Questa è la storia di Tariq, un uomo forte che va dal dentista.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '10. Quella coraggiosa' AND instr(body, 'Questa è la storia di Tariq, un uomo grande e forte che va dal dentista.');
UPDATE texts SET body = replace(body, '«Stai bene», dice il suo capo. «L''orario è sul muro».', '«Stai bene», dice la sua responsabile. «L''orario è sul muro».'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '13. Il tavolo cinque' AND instr(body, '«Stai bene», dice il suo capo. «L''orario è sul muro».');
UPDATE texts SET body = replace(body, 'Il capo è arrabbiato finché non si guarda intorno.', 'La responsabile è arrabbiata finché non si guarda intorno.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '13. Il tavolo cinque' AND instr(body, 'Il capo è arrabbiato finché non si guarda intorno.');
UPDATE texts SET body = replace(body, 'La mensa della scuola è noiosa, e questo posto è vicino alla mia lezione.', 'La mensa della scuola è noiosa, e questo posto è vicino a dove ho lezione.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '13. Il tavolo cinque' AND instr(body, 'La mensa della scuola è noiosa, e questo posto è vicino alla mia lezione.');
UPDATE texts SET body = replace(body, 'Il capo è arrabbiato tutto il giorno?', 'La responsabile è arrabbiata tutto il giorno?'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '13. Il tavolo cinque' AND instr(body, 'Il capo è arrabbiato tutto il giorno?');
UPDATE texts SET body = replace(body, 'No, è arrabbiato solo finché non si guarda intorno.', 'No, è arrabbiata solo finché non si guarda intorno.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '13. Il tavolo cinque' AND instr(body, 'No, è arrabbiato solo finché non si guarda intorno.');
UPDATE texts SET body = replace(body, 'Sembra stanco e un po'' nervoso.', 'Sembra stanco e un po'' frustrato.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '14. La mappa di carta' AND instr(body, 'Sembra stanco e un po'' nervoso.');
UPDATE texts SET body = replace(body, 'Che cosa ha in grande quantità?', 'Che cosa ha di troppo?'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '18. Troppi pomodori' AND instr(body, 'Che cosa ha in grande quantità?');
UPDATE texts SET body = replace(body, 'Questa è la storia di Nadia, di una torta e di un''amica al lavoro.', 'Questa è la storia di Nadia, di una torta di compleanno e di un''amica al lavoro.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '21. Un giorno prima' AND instr(body, 'Questa è la storia di Nadia, di una torta e di un''amica al lavoro.');
UPDATE texts SET body = replace(body, 'Questa è la storia di Samuel, un nuovo insegnante, e della sua prima mattina.', 'Questa è la storia di Samuel, un nuovo insegnante, e della sua prima mattina a scuola.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '22. Il nuovo insegnante' AND instr(body, 'Questa è la storia di Samuel, un nuovo insegnante, e della sua prima mattina.');
UPDATE texts SET body = replace(body, 'Questa è la storia di Astrid, la dottoressa degli animali, in una mattina di neve.', 'Questa è la storia di Astrid, la dottoressa degli animali, in una mattina d''inverno con la neve.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '40. Neve sulla strada' AND instr(body, 'Questa è la storia di Astrid, la dottoressa degli animali, in una mattina di neve.');
UPDATE texts SET body = replace(body, 'Questa è la storia di Rafael, che consegna cibo e ha un problema con il telefono.', 'Questa è la storia di Rafael, che consegna cibo e ha un telefono che si spegne in continuazione.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '41. Ripararlo o comprarlo' AND instr(body, 'Questa è la storia di Rafael, che consegna cibo e ha un problema con il telefono.');
UPDATE texts SET body = replace(body, 'Parliamo di scuola, di cani, di montagne e di quanto pesano le nuvole.', 'Parliamo di scuola, di cani, di montagne e ci chiediamo se le nuvole sono pesanti.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '44. Perché papà va a piedi' AND instr(body, 'Parliamo di scuola, di cani, di montagne e di quanto pesano le nuvole.');
UPDATE texts SET body = replace(body, 'Devono togliere una porta, e Mateo rompe una finestra mentre la sposta.', 'Devono togliere una porta, e Mateo rompe una finestra mentre lo sposta.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '46. Un pianoforte gratis' AND instr(body, 'Devono togliere una porta, e Mateo rompe una finestra mentre la sposta.');
UPDATE texts SET body = replace(body, 'La maggior parte dei miei compagni di classe voleva un diploma o un lavoro migliore dopo la scuola.', 'La maggior parte dei miei compagni di classe voleva una laurea o un lavoro migliore dopo la scuola.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '47. La scuola serale' AND instr(body, 'La maggior parte dei miei compagni di classe voleva un diploma o un lavoro migliore dopo la scuola.');
UPDATE texts SET body = replace(body, 'La maggior parte voleva un diploma o un lavoro migliore.', 'La maggior parte voleva una laurea o un lavoro migliore.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '47. La scuola serale' AND instr(body, 'La maggior parte voleva un diploma o un lavoro migliore.');
UPDATE texts SET body = replace(body, 'Sua moglie è d''accordo e mette tutti i telefoni e i cellulari in una scatola su uno scaffale alto.', 'Sua moglie è d''accordo e mette tutti i telefoni e i dispositivi mobili in una scatola su uno scaffale alto.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '50. Una settimana senza schermi' AND instr(body, 'Sua moglie è d''accordo e mette tutti i telefoni e i cellulari in una scatola su uno scaffale alto.');
UPDATE texts SET body = replace(body, 'Ha detto che i nuovi papà hanno bisogno di più aiuto dei nuovi bambini.', 'Ha detto che i nuovi papà hanno bisogno di più aiuto dei neonati.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '53. Il giorno libero della dottoressa' AND instr(body, 'Ha detto che i nuovi papà hanno bisogno di più aiuto dei nuovi bambini.');
-- pt
UPDATE texts SET body = replace(body, 'De quem foi a ideia da peça?', 'De quem foi a ideia da brincadeira?'), words = ''
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '22. O professor novo' AND instr(body, 'De quem foi a ideia da peça?');
UPDATE texts SET body = replace(body, 'Como Bilal ia para o trabalho há anos?', 'Como Bilal vai para o trabalho há anos?'), words = ''
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '44. Por que o papai vai a pé' AND instr(body, 'Como Bilal ia para o trabalho há anos?');
UPDATE texts SET body = replace(body, 'Mais tarde, ela escreveu que tinha estudado letras na faculdade e que tinha dois cachorros.', 'Mais tarde, ela escreveu que tinha estudado ciências humanas na faculdade e que tinha dois cachorros.'), words = ''
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '45. A mesa dividida' AND instr(body, 'Mais tarde, ela escreveu que tinha estudado letras na faculdade e que tinha dois cachorros.');
-- tr
UPDATE texts SET body = replace(body, 'Şimdi aynı hikâyeyi Anika''nın bir iş arkadaşı anlatıyor.', 'Şimdi aynı hikâyeyi Anika''nın ofisindeki bir adam anlatıyor.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '9. Yeşil Bitki' AND instr(body, 'Şimdi aynı hikâyeyi Anika''nın bir iş arkadaşı anlatıyor.');
UPDATE texts SET body = replace(body, 'Şimdi aynı hikâyeyi Marta''nın kardeşi anlatıyor.', 'Şimdi aynı hikâyeyi Marta''nın ailesinden biri anlatıyor.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '23. Kendime Bir Mektup' AND instr(body, 'Şimdi aynı hikâyeyi Marta''nın kardeşi anlatıyor.');
UPDATE texts SET body = replace(body, 'Bana etiketi kendim okuttu.', 'Etiketi bizzat bana okuttu.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '32. Etiketi Oku' AND instr(body, 'Bana etiketi kendim okuttu.');
UPDATE texts SET body = replace(body, 'Hiç üniversite sınavı geçmedim, ama mutlu oldum.', 'Üniversitede hiçbir sınavı geçmedim, ama mutlu oldum.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '38. Dedenin Ceketi' AND instr(body, 'Hiç üniversite sınavı geçmedim, ama mutlu oldum.');
-- ru
UPDATE texts SET body = replace(body, 'Многие её покупатели думают, что это очень смешно.', 'Большинство её покупателей считают, что это очень смешно.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '1. Старый красный велосипед' AND instr(body, 'Многие её покупатели думают, что это очень смешно.');
UPDATE texts SET body = replace(body, 'Он находит носки, домашнее задание по истории и биологии и даже старую пиццу.', 'Он находит носки, домашнее задание по истории и естествознанию и даже старую пиццу.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '6. Книга под кроватью' AND instr(body, 'Он находит носки, домашнее задание по истории и биологии и даже старую пиццу.');
UPDATE texts SET body = replace(body, '«Ты отлично показала дорогу», — говорит Лука.', '«Ты очень хорошо знаешь дорогу», — говорит Лука.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '14. Бумажная карта' AND instr(body, '«Ты отлично показала дорогу», — говорит Лука.');
UPDATE texts SET body = replace(body, 'Сэмюэл был новым учителем биологии в небольшой городской школе.', 'Сэмюэл был новым учителем естествознания в небольшой городской школе.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '22. Новый учитель' AND instr(body, 'Сэмюэл был новым учителем биологии в небольшой городской школе.');
UPDATE texts SET body = replace(body, 'Я все выходные учила к экзаменам, но не это.', 'Я все выходные готовилась к экзаменам, но не к этому.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '22. Новый учитель' AND instr(body, 'Я все выходные учила к экзаменам, но не это.');
UPDATE texts SET body = replace(body, '«Питер расскажет нам, что такое биология», — сказал он.', '«Питер расскажет нам, что такое наука», — сказал он.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '22. Новый учитель' AND instr(body, '«Питер расскажет нам, что такое биология», — сказал он.');
UPDATE texts SET body = replace(body, 'Теперь учить биологию для меня не так трудно.', 'Теперь учить естественные науки для меня не так трудно.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '22. Новый учитель' AND instr(body, 'Теперь учить биологию для меня не так трудно.');
UPDATE texts SET body = replace(body, 'Скоро я окончу школу и хочу изучать биологию в университете.', 'Скоро я окончу школу и хочу изучать естественные науки в университете.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '22. Новый учитель' AND instr(body, 'Скоро я окончу школу и хочу изучать биологию в университете.');
UPDATE texts SET body = replace(body, 'Он был новым учителем биологии в небольшой городской школе.', 'Он был новым учителем естествознания в небольшой городской школе.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '22. Новый учитель' AND instr(body, 'Он был новым учителем биологии в небольшой городской школе.');
UPDATE texts SET body = replace(body, 'Где девочка хочет изучать биологию?', 'Где девочка хочет изучать естественные науки?'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '22. Новый учитель' AND instr(body, 'Где девочка хочет изучать биологию?');
UPDATE texts SET body = replace(body, 'Она хочет изучать биологию в университете.', 'Она хочет изучать естественные науки в университете.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '22. Новый учитель' AND instr(body, 'Она хочет изучать биологию в университете.');
UPDATE texts SET body = replace(body, 'А теперь эту же историю расскажет сестра Марты.', 'А теперь эту же историю расскажет кто-то из семьи Марты.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '23. Письмо самой себе' AND instr(body, 'А теперь эту же историю расскажет сестра Марты.');
UPDATE texts SET body = replace(body, 'Мой кашель почти прошёл, хотя начальник всё ещё смотрит на меня.', 'Мой кашель стал меньше, хотя начальник всё ещё смотрит на меня.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '32. Прочитайте этикетку' AND instr(body, 'Мой кашель почти прошёл, хотя начальник всё ещё смотрит на меня.');
UPDATE texts SET body = replace(body, 'Мы ходим туда с клиентами, потому что другие рестораны не очень хорошие.', 'Мы ходим туда с клиентами, потому что большинство ресторанов не такие хорошие.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '37. Обед на работе' AND instr(body, 'Мы ходим туда с клиентами, потому что другие рестораны не очень хорошие.');
UPDATE texts SET body = replace(body, 'Тху работает на рынке, где она чинит одежду вручную.', 'Тху работает за маленьким прилавком на рынке, где она чинит одежду вручную.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '42. Швейная машина' AND instr(body, 'Тху работает на рынке, где она чинит одежду вручную.');
UPDATE texts SET body = replace(body, 'Это история о Кариме, к которому на два дня приезжает двоюродная сестра.', 'Это история о Кариме, к которому на два дня приезжает двоюродная сестра Самира.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '51. Сестра, которая осталась' AND instr(body, 'Это история о Кариме, к которому на два дня приезжает двоюродная сестра.');
-- uk
UPDATE texts SET body = replace(body, 'Чия це була ідея?', 'Чиєю ідеєю був розіграш?'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '22. Новий учитель' AND instr(body, 'Чия це була ідея?');
UPDATE texts SET body = replace(body, 'А тепер та сама історія. Її розповідає сестра Марти.', 'А тепер та сама історія. Її розповідає хтось із родини Марти.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '23. Лист самій собі' AND instr(body, 'А тепер та сама історія. Її розповідає сестра Марти.');
UPDATE texts SET body = replace(body, 'Він розповів нам усім про колесо й про дорогу.', 'Він розповів нам усе про колесо, яке спустило дорогою.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '24. Спущене колесо' AND instr(body, 'Він розповів нам усім про колесо й про дорогу.');
UPDATE texts SET body = replace(body, 'Прія керувала невеликим магазином одягу у великому місті.', 'Прія керувала невеликим магазином одягу в жвавому місті.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '25. У воду' AND instr(body, 'Прія керувала невеликим магазином одягу у великому місті.');
UPDATE texts SET body = replace(body, 'Вона керувала невеликим магазином одягу у великому місті.', 'Вона керувала невеликим магазином одягу в жвавому місті.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '25. У воду' AND instr(body, 'Вона керувала невеликим магазином одягу у великому місті.');
UPDATE texts SET body = replace(body, 'Старший слухав гучну музику і робив безлад.', 'Старший слухав музику і робив безлад.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '35. Коробка номер дев''ять' AND instr(body, 'Старший слухав гучну музику і робив безлад.');
UPDATE texts SET body = replace(body, 'Однак мій телефон і ноутбук розрядилися, і більше не було чого робити.', 'Однак у мене розрядилася батарея, і більше не було чого робити.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '56. Туман в аеропорту' AND instr(body, 'Однак мій телефон і ноутбук розрядилися, і більше не було чого робити.');
UPDATE texts SET body = replace(body, 'Її брат, який не любить ображати людей, каже, що суп дуже цікавий, а це гірше за все.', 'Її брат, який не любить ображати людей, каже, що суп дуже смачний, а це гірше за все.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '57. Чого не вистачає?' AND instr(body, 'Її брат, який не любить ображати людей, каже, що суп дуже цікавий, а це гірше за все.');
UPDATE texts SET body = replace(body, 'Вона сказала йому, що це не щастя, а потім спробувала сказати це моєю мовою.', 'Вона сказала йому, що це не везіння, а потім спробувала сказати це моєю мовою.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '59. Слова через паркан' AND instr(body, 'Вона сказала йому, що це не щастя, а потім спробувала сказати це моєю мовою.');
