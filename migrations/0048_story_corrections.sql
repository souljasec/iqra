-- Everyday Stories: small corrections in stories 8, 14, 24, 37, 47 and 54, in all languages.
-- Only a line that still reads as published is changed. Word times belong to the old text, so they go.
-- en
UPDATE texts SET body = replace(body, '"What is your room number?" asks Peter, who is answering the phone.', 'Peter answers the phone first, and then he asks, "What is your room number?"'), words = ''
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '8. Room Twelve' AND instr(body, '"What is your room number?" asks Peter, who is answering the phone.');
UPDATE texts SET body = replace(body, 'The hotel provides free coffee, and he orders one for me.', 'The hotel provides free coffee, so I order a cup.'), words = ''
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '8. Room Twelve' AND instr(body, 'The hotel provides free coffee, and he orders one for me.');
UPDATE texts SET body = replace(body, 'His phone checks the way for him.', 'He checks the way on his phone.'), words = ''
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '14. The Paper Map' AND instr(body, 'His phone checks the way for him.');
UPDATE texts SET body = replace(body, '"You checked the way very well," says Luca.', '"You know the way very well," says Luca.'), words = ''
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '14. The Paper Map' AND instr(body, '"You checked the way very well," says Luca.');
UPDATE texts SET body = replace(body, 'He arrived with dirty clothes and a bag of presents.', 'He brought a bag of presents.'), words = ''
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '24. The Flat Tire' AND instr(body, 'He arrived with dirty clothes and a bag of presents.');
UPDATE texts SET body = replace(body, 'On Sunday he told her everything.', 'The boss invited me too, and on Sunday Raj told her everything.'), words = ''
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '37. The Office Lunch' AND instr(body, 'On Sunday he told her everything.');
UPDATE texts SET body = replace(body, 'Aisha is fifty, she has a grandson, and she has decided to go back to school.', 'Aisha is fifty, she has a grandson and a granddaughter, and she has decided to go back to school.'), words = ''
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '47. Night School' AND instr(body, 'Aisha is fifty, she has a grandson, and she has decided to go back to school.');
UPDATE texts SET body = replace(body, 'Yesterday, however, I was looking at the screen while we heard about exports.', 'That Monday, however, I was looking at the screen while we heard about exports.'), words = ''
  WHERE owner_id IS NULL AND lang = 'en' AND category = 'Everyday Stories' AND title = '54. Sent to the Boss' AND instr(body, 'Yesterday, however, I was looking at the screen while we heard about exports.');
-- vi
UPDATE texts SET body = replace(body, '“Ông ở phòng số mấy?” anh Peter hỏi, trong khi anh đang nghe điện thoại.', 'Anh Peter nghe điện thoại trước, rồi anh hỏi: “Ông ở phòng số mấy?”'), words = ''
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '8. Phòng mười hai' AND instr(body, '“Ông ở phòng số mấy?” anh Peter hỏi, trong khi anh đang nghe điện thoại.');
UPDATE texts SET body = replace(body, 'Khách sạn có cà phê miễn phí, và anh gọi cho tôi một cốc.', 'Khách sạn có cà phê miễn phí, nên tôi gọi một cốc.'), words = ''
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '8. Phòng mười hai' AND instr(body, 'Khách sạn có cà phê miễn phí, và anh gọi cho tôi một cốc.');
UPDATE texts SET body = replace(body, 'Anh đến với quần áo bẩn và một túi quà.', 'Anh mang theo một túi quà.'), words = ''
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '24. Cái lốp xẹp' AND instr(body, 'Anh đến với quần áo bẩn và một túi quà.');
UPDATE texts SET body = replace(body, 'Đến Chủ nhật, anh ấy kể hết với sếp.', 'Sếp mời cả tôi nữa, và đến Chủ nhật, anh Raj kể hết với sếp.'), words = ''
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '37. Bữa trưa ở văn phòng' AND instr(body, 'Đến Chủ nhật, anh ấy kể hết với sếp.');
UPDATE texts SET body = replace(body, 'Bà Aisha năm mươi tuổi, bà đã có cháu trai, và bà đã quyết định đi học lại.', 'Bà Aisha năm mươi tuổi, bà đã có một cháu trai và một cháu gái, và bà đã quyết định đi học lại.'), words = ''
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '47. Lớp học buổi tối' AND instr(body, 'Bà Aisha năm mươi tuổi, bà đã có cháu trai, và bà đã quyết định đi học lại.');
UPDATE texts SET body = replace(body, 'Vậy mà hôm qua, tôi lại nhìn vào màn hình trong lúc mọi người nghe báo cáo về xuất khẩu.', 'Vậy mà thứ Hai hôm đó, tôi lại nhìn vào màn hình trong lúc mọi người nghe báo cáo về xuất khẩu.'), words = ''
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '54. Gửi nhầm cho sếp' AND instr(body, 'Vậy mà hôm qua, tôi lại nhìn vào màn hình trong lúc mọi người nghe báo cáo về xuất khẩu.');
-- id
UPDATE texts SET body = replace(body, '"Berapa nomor kamar Bapak?" tanya Peter, yang sedang menjawab telepon.', 'Peter menjawab telepon dulu, lalu dia bertanya, "Berapa nomor kamar Bapak?"'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '8. Kamar Dua Belas' AND instr(body, '"Berapa nomor kamar Bapak?" tanya Peter, yang sedang menjawab telepon.');
UPDATE texts SET body = replace(body, 'Hotel itu menyediakan kopi gratis, dan dia memesan satu untuk saya.', 'Hotel itu menyediakan kopi gratis, jadi saya memesan satu.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '8. Kamar Dua Belas' AND instr(body, 'Hotel itu menyediakan kopi gratis, dan dia memesan satu untuk saya.');
UPDATE texts SET body = replace(body, 'Teleponnya memeriksa jalan untuknya.', 'Dia memeriksa jalan di teleponnya.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '14. Peta Kertas' AND instr(body, 'Teleponnya memeriksa jalan untuknya.');
UPDATE texts SET body = replace(body, '"Kamu memeriksa jalannya dengan sangat baik," kata Luca.', '"Kamu hafal sekali jalannya," kata Luca.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '14. Peta Kertas' AND instr(body, '"Kamu memeriksa jalannya dengan sangat baik," kata Luca.');
UPDATE texts SET body = replace(body, 'Dia datang dengan pakaian kotor dan sebuah tas berisi hadiah.', 'Dia membawa sebuah tas berisi hadiah.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '24. Ban Kempis' AND instr(body, 'Dia datang dengan pakaian kotor dan sebuah tas berisi hadiah.');
UPDATE texts SET body = replace(body, 'Pada hari Minggu dia menceritakan semuanya kepada atasan kami.', 'Atasan kami juga mengundang saya, dan pada hari Minggu Raj menceritakan semuanya kepadanya.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '37. Makan Siang di Kantor' AND instr(body, 'Pada hari Minggu dia menceritakan semuanya kepada atasan kami.');
UPDATE texts SET body = replace(body, 'Aisha berumur lima puluh tahun, dia punya seorang cucu, dan dia sudah memutuskan untuk bersekolah lagi.', 'Aisha berumur lima puluh tahun, dia punya cucu laki-laki dan cucu perempuan, dan dia sudah memutuskan untuk bersekolah lagi.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '47. Sekolah Malam' AND instr(body, 'Aisha berumur lima puluh tahun, dia punya seorang cucu, dan dia sudah memutuskan untuk bersekolah lagi.');
UPDATE texts SET body = replace(body, 'Saya sudah sering mengunjungi sekolah cucu saya, tetapi saya belum pernah merasa begitu sendirian di sebuah ruangan.', 'Saya sudah sering mengunjungi sekolah cucu laki-laki saya, tetapi saya belum pernah merasa begitu sendirian di sebuah ruangan.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '47. Sekolah Malam' AND instr(body, 'Saya sudah sering mengunjungi sekolah cucu saya, tetapi saya belum pernah merasa begitu sendirian di sebuah ruangan.');
UPDATE texts SET body = replace(body, 'Setiap kali saya ingin berhenti, saya teringat wajah cucu saya.', 'Setiap kali saya ingin berhenti, saya teringat wajah cucu laki-laki saya.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '47. Sekolah Malam' AND instr(body, 'Setiap kali saya ingin berhenti, saya teringat wajah cucu saya.');
UPDATE texts SET body = replace(body, 'Namun, kemarin, saya sedang melihat layar ketika kami mendengarkan soal ekspor.', 'Namun, pada hari Senin itu, saya sedang melihat layar ketika kami mendengarkan soal ekspor.'), words = ''
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '54. Terkirim ke Atasan' AND instr(body, 'Namun, kemarin, saya sedang melihat layar ketika kami mendengarkan soal ekspor.');
-- ar
UPDATE texts SET body = replace(body, 'يَسْأَلُ بِيتَرُ وَهُوَ يَرُدُّ عَلَى الْهَاتِفِ: «مَا رَقْمُ غُرْفَتِكَ؟»', 'يَرُدُّ بِيتَرُ عَلَى الْهَاتِفِ أَوَّلًا، ثُمَّ يَسْأَلُ: «مَا رَقْمُ غُرْفَتِكَ؟»'), words = ''
  WHERE owner_id IS NULL AND lang = 'ar' AND category = 'Everyday Stories' AND title = '8. الْغُرْفَةُ رَقْمُ اثْنَيْ عَشَرَ' AND instr(body, 'يَسْأَلُ بِيتَرُ وَهُوَ يَرُدُّ عَلَى الْهَاتِفِ: «مَا رَقْمُ غُرْفَتِكَ؟»');
UPDATE texts SET body = replace(body, 'الْفُنْدُقُ يُقَدِّمُ قَهْوَةً مَجَّانِيَّةً، وَهُوَ يَطْلُبُ لِي فِنْجَانًا.', 'الْفُنْدُقُ يُقَدِّمُ قَهْوَةً مَجَّانِيَّةً، فَأَطْلُبُ فِنْجَانًا.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ar' AND category = 'Everyday Stories' AND title = '8. الْغُرْفَةُ رَقْمُ اثْنَيْ عَشَرَ' AND instr(body, 'الْفُنْدُقُ يُقَدِّمُ قَهْوَةً مَجَّانِيَّةً، وَهُوَ يَطْلُبُ لِي فِنْجَانًا.');
UPDATE texts SET body = replace(body, 'وَصَلَ بِمَلَابِسَ مُتَّسِخَةٍ وَكِيسٍ مِنَ الْهَدَايَا.', 'أَحْضَرَ كِيسًا مِنَ الْهَدَايَا.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ar' AND category = 'Everyday Stories' AND title = '24. الْإِطَارُ الْمَثْقُوبُ' AND instr(body, 'وَصَلَ بِمَلَابِسَ مُتَّسِخَةٍ وَكِيسٍ مِنَ الْهَدَايَا.');
UPDATE texts SET body = replace(body, 'يَوْمَ الْأَحَدِ قَالَ لَهَا كُلَّ شَيْءٍ.', 'دَعَتْنِي الْمُدِيرَةُ أَيْضًا، وَيَوْمَ الْأَحَدِ قَالَ لَهَا رَاجُ كُلَّ شَيْءٍ.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ar' AND category = 'Everyday Stories' AND title = '37. غَدَاءُ الْمَكْتَبِ' AND instr(body, 'يَوْمَ الْأَحَدِ قَالَ لَهَا كُلَّ شَيْءٍ.');
UPDATE texts SET body = replace(body, 'عَائِشَةُ عُمْرُهَا خَمْسُونَ سَنَةً، وَلَدَيْهَا حَفِيدٌ، وَقَدْ قَرَّرَتْ أَنْ تَعُودَ إِلَى الْمَدْرَسَةِ.', 'عَائِشَةُ عُمْرُهَا خَمْسُونَ سَنَةً، وَلَدَيْهَا حَفِيدٌ وَحَفِيدَةٌ، وَقَدْ قَرَّرَتْ أَنْ تَعُودَ إِلَى الْمَدْرَسَةِ.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ar' AND category = 'Everyday Stories' AND title = '47. الْمَدْرَسَةُ الْمَسَائِيَّةُ' AND instr(body, 'عَائِشَةُ عُمْرُهَا خَمْسُونَ سَنَةً، وَلَدَيْهَا حَفِيدٌ، وَقَدْ قَرَّرَتْ أَنْ تَعُودَ إِلَى الْمَدْرَسَةِ.');
UPDATE texts SET body = replace(body, 'لَكِنَّنِي أَمْسِ كُنْتُ أَنْظُرُ إِلَى الشَّاشَةِ وَنَحْنُ نَسْتَمِعُ إِلَى الْكَلَامِ عَنِ الصَّادِرَاتِ.', 'لَكِنَّنِي فِي ذَلِكَ الِاثْنَيْنِ كُنْتُ أَنْظُرُ إِلَى الشَّاشَةِ وَنَحْنُ نَسْتَمِعُ إِلَى الْكَلَامِ عَنِ الصَّادِرَاتِ.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ar' AND category = 'Everyday Stories' AND title = '54. رِسَالَةٌ إِلَى الْمُدِيرِ' AND instr(body, 'لَكِنَّنِي أَمْسِ كُنْتُ أَنْظُرُ إِلَى الشَّاشَةِ وَنَحْنُ نَسْتَمِعُ إِلَى الْكَلَامِ عَنِ الصَّادِرَاتِ.');
-- es
UPDATE texts SET body = replace(body, '“¿Cuál es su número de habitación?”, pregunta Peter, que está contestando el teléfono.', 'Peter contesta el teléfono primero y luego pregunta: “¿Cuál es su número de habitación?”'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '8. La habitación doce' AND instr(body, '“¿Cuál es su número de habitación?”, pregunta Peter, que está contestando el teléfono.');
UPDATE texts SET body = replace(body, 'El hotel ofrece café gratis, y él pide uno para mí.', 'El hotel ofrece café gratis, así que pido uno.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '8. La habitación doce' AND instr(body, 'El hotel ofrece café gratis, y él pide uno para mí.');
UPDATE texts SET body = replace(body, 'Su teléfono revisa el camino por él.', 'Revisa el camino en su teléfono.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '14. El mapa de papel' AND instr(body, 'Su teléfono revisa el camino por él.');
UPDATE texts SET body = replace(body, '“Revisaste muy bien el camino”, dice Luca.', '“Conoces muy bien el camino”, dice Luca.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '14. El mapa de papel' AND instr(body, '“Revisaste muy bien el camino”, dice Luca.');
UPDATE texts SET body = replace(body, 'Llegó con la ropa sucia y una bolsa de regalos.', 'Llevó una bolsa de regalos.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '24. La llanta desinflada' AND instr(body, 'Llegó con la ropa sucia y una bolsa de regalos.');
UPDATE texts SET body = replace(body, 'El domingo le contó todo.', 'La jefa también me invitó a mí, y el domingo Raj le contó todo.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '37. El almuerzo de la oficina' AND instr(body, 'El domingo le contó todo.');
UPDATE texts SET body = replace(body, 'Aisha tiene cincuenta años, tiene un nieto y ha decidido volver a la escuela.', 'Aisha tiene cincuenta años, tiene un nieto y una nieta, y ha decidido volver a la escuela.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '47. Escuela de noche' AND instr(body, 'Aisha tiene cincuenta años, tiene un nieto y ha decidido volver a la escuela.');
UPDATE texts SET body = replace(body, 'Ayer, sin embargo, estaba mirando la pantalla mientras nos hablaban de las exportaciones.', 'Ese lunes, sin embargo, estaba mirando la pantalla mientras nos hablaban de las exportaciones.'), words = ''
  WHERE owner_id IS NULL AND lang = 'es' AND category = 'Everyday Stories' AND title = '54. Enviado al jefe' AND instr(body, 'Ayer, sin embargo, estaba mirando la pantalla mientras nos hablaban de las exportaciones.');
-- fr
UPDATE texts SET body = replace(body, '« Quel est le numéro de votre chambre ? » demande Peter, qui répond au téléphone.', 'Peter répond d''abord au téléphone, puis il demande : « Quel est le numéro de votre chambre ? »'), words = ''
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '8. La chambre douze' AND instr(body, '« Quel est le numéro de votre chambre ? » demande Peter, qui répond au téléphone.');
UPDATE texts SET body = replace(body, 'À l''hôtel, le café est gratuit, et il en commande un pour moi.', 'À l''hôtel, le café est gratuit, alors j''en commande un.'), words = ''
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '8. La chambre douze' AND instr(body, 'À l''hôtel, le café est gratuit, et il en commande un pour moi.');
UPDATE texts SET body = replace(body, 'Il est arrivé avec des vêtements sales et un sac de cadeaux.', 'Il a apporté un sac de cadeaux.'), words = ''
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '24. Le pneu crevé' AND instr(body, 'Il est arrivé avec des vêtements sales et un sac de cadeaux.');
UPDATE texts SET body = replace(body, 'Dimanche, il lui a tout dit.', 'La cheffe m''a invité aussi, et dimanche, Raj lui a tout dit.'), words = ''
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '37. Le déjeuner au bureau' AND instr(body, 'Dimanche, il lui a tout dit.');
UPDATE texts SET body = replace(body, 'Aisha a cinquante ans, elle a un petit-fils, et elle a décidé de retourner à l''école.', 'Aisha a cinquante ans, elle a un petit-fils et une petite-fille, et elle a décidé de retourner à l''école.'), words = ''
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '47. L''école du soir' AND instr(body, 'Aisha a cinquante ans, elle a un petit-fils, et elle a décidé de retourner à l''école.');
UPDATE texts SET body = replace(body, 'Mais hier, je regardais l''écran pendant qu''on nous parlait des exportations.', 'Mais ce lundi-là, je regardais l''écran pendant qu''on nous parlait des exportations.'), words = ''
  WHERE owner_id IS NULL AND lang = 'fr' AND category = 'Everyday Stories' AND title = '54. Envoyé au chef' AND instr(body, 'Mais hier, je regardais l''écran pendant qu''on nous parlait des exportations.');
-- de
UPDATE texts SET body = replace(body, '„Was ist Ihre Zimmernummer?“, fragt Peter, der gerade ans Telefon geht.', 'Peter geht zuerst ans Telefon, und dann fragt er: „Was ist Ihre Zimmernummer?“'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '8. Zimmer zwölf' AND instr(body, '„Was ist Ihre Zimmernummer?“, fragt Peter, der gerade ans Telefon geht.');
UPDATE texts SET body = replace(body, 'Im Hotel gibt es Kaffee umsonst, und er bestellt einen für mich.', 'Im Hotel gibt es Kaffee umsonst, also bestelle ich einen.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '8. Zimmer zwölf' AND instr(body, 'Im Hotel gibt es Kaffee umsonst, und er bestellt einen für mich.');
UPDATE texts SET body = replace(body, 'Er ist mit schmutziger Kleidung und einer Tasche voll Geschenke gekommen.', 'Er hat eine Tasche voll Geschenke mitgebracht.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '24. Der platte Reifen' AND instr(body, 'Er ist mit schmutziger Kleidung und einer Tasche voll Geschenke gekommen.');
UPDATE texts SET body = replace(body, 'Am Sonntag hat er ihr alles erzählt.', 'Die Chefin hat mich auch eingeladen, und am Sonntag hat Raj ihr alles erzählt.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '37. Das Mittagessen im Büro' AND instr(body, 'Am Sonntag hat er ihr alles erzählt.');
UPDATE texts SET body = replace(body, 'Aisha ist fünfzig, sie hat einen Enkel, und sie hat entschieden, wieder in die Schule zu gehen.', 'Aisha ist fünfzig, sie hat einen Enkel und eine Enkelin, und sie hat entschieden, wieder in die Schule zu gehen.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '47. Abendschule' AND instr(body, 'Aisha ist fünfzig, sie hat einen Enkel, und sie hat entschieden, wieder in die Schule zu gehen.');
UPDATE texts SET body = replace(body, 'Aber gestern habe ich auf den Bildschirm geschaut, während wir etwas über Exporte gehört haben.', 'Aber an dem Montag habe ich auf den Bildschirm geschaut, während wir etwas über Exporte gehört haben.'), words = ''
  WHERE owner_id IS NULL AND lang = 'de' AND category = 'Everyday Stories' AND title = '54. An den Chef geschickt' AND instr(body, 'Aber gestern habe ich auf den Bildschirm geschaut, während wir etwas über Exporte gehört haben.');
-- it
UPDATE texts SET body = replace(body, '«Qual è il numero della sua camera?», chiede Peter, che sta rispondendo al telefono.', 'Peter prima risponde al telefono, poi chiede: «Qual è il numero della sua camera?»'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '8. La camera dodici' AND instr(body, '«Qual è il numero della sua camera?», chiede Peter, che sta rispondendo al telefono.');
UPDATE texts SET body = replace(body, 'L''albergo offre il caffè gratis, e lui ne ordina uno per me.', 'L''albergo offre il caffè gratis, così ne ordino uno.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '8. La camera dodici' AND instr(body, 'L''albergo offre il caffè gratis, e lui ne ordina uno per me.');
UPDATE texts SET body = replace(body, 'Il suo cellulare controlla la strada per lui.', 'Controlla la strada sul cellulare.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '14. La mappa di carta' AND instr(body, 'Il suo cellulare controlla la strada per lui.');
UPDATE texts SET body = replace(body, '«Hai controllato la strada molto bene», dice Luca.', '«Conosci la strada molto bene», dice Luca.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '14. La mappa di carta' AND instr(body, '«Hai controllato la strada molto bene», dice Luca.');
UPDATE texts SET body = replace(body, 'È arrivato con i vestiti sporchi e una borsa di regali.', 'Ha portato una borsa di regali.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '24. La gomma a terra' AND instr(body, 'È arrivato con i vestiti sporchi e una borsa di regali.');
UPDATE texts SET body = replace(body, 'Domenica le ha detto tutto.', 'La direttrice ha invitato anche me, e domenica Raj le ha detto tutto.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '37. Il pranzo in ufficio' AND instr(body, 'Domenica le ha detto tutto.');
UPDATE texts SET body = replace(body, 'Aisha ha cinquant''anni e un nipote, e ha deciso di tornare a scuola.', 'Aisha ha cinquant''anni, un nipote e una nipote, e ha deciso di tornare a scuola.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '47. La scuola serale' AND instr(body, 'Aisha ha cinquant''anni e un nipote, e ha deciso di tornare a scuola.');
UPDATE texts SET body = replace(body, 'Ieri, però, guardavo lo schermo mentre sentivamo parlare di esportazioni.', 'Quel lunedì, però, guardavo lo schermo mentre sentivamo parlare di esportazioni.'), words = ''
  WHERE owner_id IS NULL AND lang = 'it' AND category = 'Everyday Stories' AND title = '54. Mandato al capo' AND instr(body, 'Ieri, però, guardavo lo schermo mentre sentivamo parlare di esportazioni.');
-- pt
UPDATE texts SET body = replace(body, '“Qual é o número do seu quarto?”, pergunta o Peter, que está atendendo o telefone.', 'O Peter atende o telefone primeiro, e depois pergunta: “Qual é o número do seu quarto?”'), words = ''
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '8. Quarto doze' AND instr(body, '“Qual é o número do seu quarto?”, pergunta o Peter, que está atendendo o telefone.');
UPDATE texts SET body = replace(body, 'O hotel oferece café de graça, e ele pede um para mim.', 'O hotel oferece café de graça, então eu peço um.'), words = ''
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '8. Quarto doze' AND instr(body, 'O hotel oferece café de graça, e ele pede um para mim.');
UPDATE texts SET body = replace(body, 'O celular dele verifica o caminho para ele.', 'Ele verifica o caminho no celular.'), words = ''
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '14. O mapa de papel' AND instr(body, 'O celular dele verifica o caminho para ele.');
UPDATE texts SET body = replace(body, 'Ele chegou com roupas sujas e uma sacola de presentes.', 'Ele levou uma sacola de presentes.'), words = ''
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '24. O pneu furado' AND instr(body, 'Ele chegou com roupas sujas e uma sacola de presentes.');
UPDATE texts SET body = replace(body, 'No domingo, ele contou tudo para ela.', 'A chefe também me convidou, e no domingo o Raj contou tudo para ela.'), words = ''
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '37. O almoço no escritório' AND instr(body, 'No domingo, ele contou tudo para ela.');
UPDATE texts SET body = replace(body, 'Aisha tem cinquenta anos, tem um neto e decidiu voltar para a escola.', 'Aisha tem cinquenta anos, tem um neto e uma neta, e decidiu voltar para a escola.'), words = ''
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '47. Escola à noite' AND instr(body, 'Aisha tem cinquenta anos, tem um neto e decidiu voltar para a escola.');
UPDATE texts SET body = replace(body, 'Ontem, no entanto, eu estava olhando para a tela enquanto ouvíamos sobre exportações.', 'Naquela segunda-feira, no entanto, eu estava olhando para a tela enquanto ouvíamos sobre exportações.'), words = ''
  WHERE owner_id IS NULL AND lang = 'pt' AND category = 'Everyday Stories' AND title = '54. Enviado para o chefe' AND instr(body, 'Ontem, no entanto, eu estava olhando para a tela enquanto ouvíamos sobre exportações.');
-- tr
UPDATE texts SET body = replace(body, '"Oda numaranız kaç?" diye soruyor telefona cevap veren Peter.', 'Peter önce telefona cevap veriyor, sonra "Oda numaranız kaç?" diye soruyor.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '8. On İki Numaralı Oda' AND instr(body, '"Oda numaranız kaç?" diye soruyor telefona cevap veren Peter.');
UPDATE texts SET body = replace(body, 'Otel ücretsiz kahve veriyor ve adam bana bir tane istiyor.', 'Otel ücretsiz kahve veriyor, ben de bir tane istiyorum.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '8. On İki Numaralı Oda' AND instr(body, 'Otel ücretsiz kahve veriyor ve adam bana bir tane istiyor.');
UPDATE texts SET body = replace(body, 'Telefonu onun için yolu kontrol ediyor.', 'Yolu telefonundan kontrol ediyor.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '14. Kâğıt Harita' AND instr(body, 'Telefonu onun için yolu kontrol ediyor.');
UPDATE texts SET body = replace(body, '"Yolu çok iyi kontrol ettin," diyor Luca.', '"Yolu çok iyi biliyorsun," diyor Luca.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '14. Kâğıt Harita' AND instr(body, '"Yolu çok iyi kontrol ettin," diyor Luca.');
UPDATE texts SET body = replace(body, 'Kirli kıyafetlerle ve bir çanta hediyeyle geldi.', 'Bir çanta hediye getirdi.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '24. Patlak Lastik' AND instr(body, 'Kirli kıyafetlerle ve bir çanta hediyeyle geldi.');
UPDATE texts SET body = replace(body, 'Pazar günü patrona her şeyi söyledi.', 'Patron beni de davet etti ve pazar günü Raj ona her şeyi söyledi.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '37. Ofiste Öğle Yemeği' AND instr(body, 'Pazar günü patrona her şeyi söyledi.');
UPDATE texts SET body = replace(body, 'Aisha elli yaşında, bir erkek torunu var ve okula geri dönmeye karar verdi.', 'Aisha elli yaşında, bir erkek ve bir kız torunu var ve okula geri dönmeye karar verdi.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '47. Gece Okulu' AND instr(body, 'Aisha elli yaşında, bir erkek torunu var ve okula geri dönmeye karar verdi.');
UPDATE texts SET body = replace(body, 'Ne zaman bırakmak istesem, torunumun yüzünü düşündüm.', 'Ne zaman bırakmak istesem, erkek torunumun yüzünü düşündüm.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '47. Gece Okulu' AND instr(body, 'Ne zaman bırakmak istesem, torunumun yüzünü düşündüm.');
UPDATE texts SET body = replace(body, 'Ancak dün ihracat hakkında konuşulurken ekrana bakıyordum.', 'Ancak o pazartesi ihracat hakkında konuşulurken ekrana bakıyordum.'), words = ''
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '54. Patrona Giden Mesaj' AND instr(body, 'Ancak dün ihracat hakkında konuşulurken ekrana bakıyordum.');
-- ru
UPDATE texts SET body = replace(body, '«Какой у вас номер?» — спрашивает Питер, который отвечает на телефонный звонок.', 'Питер сначала отвечает на телефонный звонок, а потом спрашивает: «Какой у вас номер?»'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '8. Двенадцатый номер' AND instr(body, '«Какой у вас номер?» — спрашивает Питер, который отвечает на телефонный звонок.');
UPDATE texts SET body = replace(body, 'В гостинице есть бесплатный кофе, и он заказывает для меня чашку.', 'В гостинице есть бесплатный кофе, и я заказываю чашку.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '8. Двенадцатый номер' AND instr(body, 'В гостинице есть бесплатный кофе, и он заказывает для меня чашку.');
UPDATE texts SET body = replace(body, 'Он приехал в грязной одежде и с пакетом подарков.', 'Он привёз пакет подарков.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '24. Спущенное колесо' AND instr(body, 'Он приехал в грязной одежде и с пакетом подарков.');
UPDATE texts SET body = replace(body, 'В воскресенье он всё ей рассказал.', 'Начальница пригласила и меня, и в воскресенье Радж всё ей рассказал.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '37. Обед на работе' AND instr(body, 'В воскресенье он всё ей рассказал.');
UPDATE texts SET body = replace(body, 'Аише пятьдесят лет, у неё есть внук, и она решила снова пойти в школу.', 'Аише пятьдесят лет, у неё есть внук и внучка, и она решила снова пойти в школу.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '47. Вечерняя школа' AND instr(body, 'Аише пятьдесят лет, у неё есть внук, и она решила снова пойти в школу.');
UPDATE texts SET body = replace(body, 'Однако вчера я смотрела на экран, пока мы слушали об экспорте.', 'Однако в тот понедельник я смотрела на экран, пока мы слушали об экспорте.'), words = ''
  WHERE owner_id IS NULL AND lang = 'ru' AND category = 'Everyday Stories' AND title = '54. Отправлено начальнику' AND instr(body, 'Однако вчера я смотрела на экран, пока мы слушали об экспорте.');
-- uk
UPDATE texts SET body = replace(body, '«Який у вас номер?» — питає Пітер і тим часом відповідає на телефонний дзвінок.', 'Пітер спочатку відповідає на телефонний дзвінок, а потім питає: «Який у вас номер?»'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '8. Номер дванадцять' AND instr(body, '«Який у вас номер?» — питає Пітер і тим часом відповідає на телефонний дзвінок.');
UPDATE texts SET body = replace(body, 'У готелі є безкоштовна кава, і він замовляє мені чашку.', 'У готелі є безкоштовна кава, і я замовляю чашку.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '8. Номер дванадцять' AND instr(body, 'У готелі є безкоштовна кава, і він замовляє мені чашку.');
UPDATE texts SET body = replace(body, 'Телефон перевіряє для нього дорогу.', 'Він перевіряє дорогу в телефоні.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '14. Паперова карта' AND instr(body, 'Телефон перевіряє для нього дорогу.');
UPDATE texts SET body = replace(body, 'Він приїхав у брудному одязі та з пакетом подарунків.', 'Він привіз пакет подарунків.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '24. Спущене колесо' AND instr(body, 'Він приїхав у брудному одязі та з пакетом подарунків.');
UPDATE texts SET body = replace(body, 'У неділю він усе їй розповів.', 'Начальниця запросила й мене, і в неділю Радж усе їй розповів.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '37. Обід в офісі' AND instr(body, 'У неділю він усе їй розповів.');
UPDATE texts SET body = replace(body, 'Аїші п''ятдесят років, у неї є онук, і вона вирішила знову піти до школи.', 'Аїші п''ятдесят років, у неї є онук і онука, і вона вирішила знову піти до школи.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '47. Вечірня школа' AND instr(body, 'Аїші п''ятдесят років, у неї є онук, і вона вирішила знову піти до школи.');
UPDATE texts SET body = replace(body, 'Але вчора я дивилася на екран, поки нам розповідали про експорт.', 'Але того понеділка я дивилася на екран, поки нам розповідали про експорт.'), words = ''
  WHERE owner_id IS NULL AND lang = 'uk' AND category = 'Everyday Stories' AND title = '54. Повідомлення начальникові' AND instr(body, 'Але вчора я дивилася на екран, поки нам розповідали про експорт.');
