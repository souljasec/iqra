-- Everyday Stories, tr: every part now says what comes: what the story is about, who tells it again, the questions.
-- Only stories that still begin their parts as published are changed; one that a school has edited stays as it is.
UPDATE texts SET body = 'Bu, Lena''nın ve eski kırmızı bisikletli küçük bir çocuğun hikâyesi.
' || replace(replace(body, '

Dedemin eski bisikleti bende.', '

Şimdi aynı hikâyeyi Leo anlatıyor.
Dedemin eski bisikleti bende.'), '

Lena''nın restoranı var mı?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Lena''nın restoranı var mı?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '1. Eski Kırmızı Bisiklet'
  AND substr(body, 1, 41) = 'Lena''nın küçük bir bisiklet dükkânı var.
' AND instr(body, '

Dedemin eski bisikleti bende.') AND instr(body, '

Lena''nın restoranı var mı?');
UPDATE texts SET body = 'Bu hikâye, büyük bir şehirde otobüs şoförü olan Omar hakkında.
' || replace(replace(body, '

Bugün yeni işimde ilk günüm.', '

Şimdi aynı hikâyeyi yeni takım elbiseli adam anlatıyor.
Bugün yeni işimde ilk günüm.'), '

Omar araba mı kullanıyor, otobüs mü?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Omar araba mı kullanıyor, otobüs mü?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '2. Otobüsteki Yemek Kutusu'
  AND substr(body, 1, 38) = 'Omar büyük bir şehirde otobüs şoförü.
' AND instr(body, '

Bugün yeni işimde ilk günüm.') AND instr(body, '

Omar araba mı kullanıyor, otobüs mü?');
UPDATE texts SET body = 'Bu, geceleri müzik sesi duyan hemşire Mei''nin hikâyesi.
' || replace(replace(body, '

Piyanoyu seviyorum, ama şarkımın bir yeri çok zor.', '

Şimdi aynı hikâyeyi Nora anlatıyor.
Piyanoyu seviyorum, ama şarkımın bir yeri çok zor.'), '

Mei öğretmen mi, hemşire mi?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Mei öğretmen mi, hemşire mi?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '3. Gece Müziği'
  AND substr(body, 1, 44) = 'Mei hemşire ve sabah erkenden işe başlıyor.
' AND instr(body, '

Piyanoyu seviyorum, ama şarkımın bir yeri çok zor.') AND instr(body, '

Mei öğretmen mi, hemşire mi?');
UPDATE texts SET body = 'Bu hikâye, Anne için çorba yapan Diego ve Luz hakkında.
' || replace(replace(body, '

Annem hasta ve babam onun için yemek yapmak istiyor.', '

Şimdi aynı hikâyeyi Luz anlatıyor.
Annem hasta ve babam onun için yemek yapmak istiyor.'), '

Anne bugün iyi mi, hasta mı?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Anne bugün iyi mi, hasta mı?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '4. Çok Fazla Tuz'
  AND substr(body, 1, 18) = 'Anne bugün hasta.
' AND instr(body, '

Annem hasta ve babam onun için yemek yapmak istiyor.') AND instr(body, '

Anne bugün iyi mi, hasta mı?');
UPDATE texts SET body = 'Bu, Grace''in, yeni telefonunun ve torunu Daniel''in hikâyesi.
' || replace(replace(body, '

Ben öğrenciyim ve her pazar saat yedide anneannemi arıyorum.', '

Şimdi aynı hikâyeyi Daniel anlatıyor.
Ben öğrenciyim ve her pazar saat yedide anneannemi arıyorum.'), '

Daniel nerede okuyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Daniel nerede okuyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '5. Anneannenin Yeni Telefonu'
  AND substr(body, 1, 24) = 'Grace Kenya''da yaşıyor.
' AND instr(body, '

Ben öğrenciyim ve her pazar saat yedide anneannemi arıyorum.') AND instr(body, '

Daniel nerede okuyor?');
UPDATE texts SET body = 'Bu hikâye, Yusuf adında bir çocuk ve kütüphane kitabı hakkında.
' || replace(replace(body, '

Oğlum Yusuf okumayı sever, ama temizlik yapmayı sevmez.', '

Şimdi aynı hikâyeyi Yusuf''un annesi anlatıyor.
Oğlum Yusuf okumayı sever, ama temizlik yapmayı sevmez.'), '

Yusuf kaç yaşında?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Yusuf kaç yaşında?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '6. Yatağın Altındaki Kitap'
  AND substr(body, 1, 53) = 'Yusuf dokuz yaşında ve kütüphaneden bir kitap almış.
' AND instr(body, '

Oğlum Yusuf okumayı sever, ama temizlik yapmayı sevmez.') AND instr(body, '

Yusuf kaç yaşında?');
UPDATE texts SET body = 'Bu, pazarda şemsiye satan Hana''nın hikâyesi.
' || replace(replace(body, '

Pazarda Hana''nın yanında takı satıyorum.', '

Şimdi aynı hikâyeyi Hana''nın yanındaki kadın anlatıyor.
Pazarda Hana''nın yanında takı satıyorum.'), '

Hana pazarda ne satıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Hana pazarda ne satıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '7. Güneşte Şemsiyeler'
  AND substr(body, 1, 30) = 'Hana pazarda şemsiye satıyor.
' AND instr(body, '

Pazarda Hana''nın yanında takı satıyorum.') AND instr(body, '

Hana pazarda ne satıyor?');
UPDATE texts SET body = 'Bu hikâye, geceleri küçük bir otelde çalışan Peter hakkında.
' || replace(replace(body, '

Tatildeyim ve uçağım çok geç kalıyor.', '

Şimdi aynı hikâyeyi oteldeki müşteri anlatıyor.
Tatildeyim ve uçağım çok geç kalıyor.'), '

Peter geceleri nerede çalışıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Peter geceleri nerede çalışıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '8. On İki Numaralı Oda'
  AND substr(body, 1, 58) = 'Peter geceleri küçük bir otelin resepsiyonunda çalışıyor.
' AND instr(body, '

Tatildeyim ve uçağım çok geç kalıyor.') AND instr(body, '

Peter geceleri nerede çalışıyor?');
UPDATE texts SET body = 'Bu, Anika''nın ve masasının yanındaki yeşil bitkinin hikâyesi.
' || replace(replace(body, '

Benim masam Anika''nın masasının yanında.', '

Şimdi aynı hikâyeyi Anika''nın bir iş arkadaşı anlatıyor.
Benim masam Anika''nın masasının yanında.'), '

Anika nerede çalışıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Anika nerede çalışıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '9. Yeşil Bitki'
  AND substr(body, 1, 48) = 'Anika bir ofiste bütün gün sayılarla çalışıyor.
' AND instr(body, '

Benim masam Anika''nın masasının yanında.') AND instr(body, '

Anika nerede çalışıyor?');
UPDATE texts SET body = 'Bu, dişçiye giden güçlü bir adamın, Tariq''in hikâyesi.
' || replace(replace(body, '

Bugün babamla dişçideyim.', '

Şimdi aynı hikâyeyi küçük kız anlatıyor.
Bugün babamla dişçideyim.'), '

Tariq ne iş yapıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Tariq ne iş yapıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '10. Cesur Arkadaş'
  AND substr(body, 1, 47) = 'Tariq ev yapıyor ve çok iri ve güçlü bir adam.
' AND instr(body, '

Bugün babamla dişçideyim.') AND instr(body, '

Tariq ne iş yapıyor?');
UPDATE texts SET body = 'Bu hikâye, büyük bir sorunu olan fırıncı Elena hakkında.
' || replace(replace(body, '

Bebeğim geceleri çok uyumuyor.', '

Şimdi aynı hikâyeyi komşusu Bayan Pappas anlatıyor.
Bebeğim geceleri çok uyumuyor.'), '

Elena ne iş yapıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Elena ne iş yapıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '11. Saat Altıda Ekmek'
  AND substr(body, 1, 33) = 'Elena küçük bir şehirde fırıncı.
' AND instr(body, '

Bebeğim geceleri çok uyumuyor.') AND instr(body, '

Elena ne iş yapıyor?');
UPDATE texts SET body = 'Bu, balık tutmayı çok seven yaşlı denizci Nils''in hikâyesi.
' || replace(replace(body, '

Dedem elektronik eşya almayı seviyor.', '

Şimdi aynı hikâyeyi Liv anlatıyor.
Dedem elektronik eşya almayı seviyor.'), '

Nils neyi çok seviyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Nils neyi çok seviyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '12. Büyük Balık'
  AND substr(body, 1, 48) = 'Nils yaşlı bir denizci ve artık çok zamanı var.
' AND instr(body, '

Dedem elektronik eşya almayı seviyor.') AND instr(body, '

Nils neyi çok seviyor?');
UPDATE texts SET body = 'Bu hikâye, Amara''nın yeni bir restorandaki ilk günü hakkında.
' || replace(replace(body, '

Her hafta burada öğle yemeği yiyorum ve hep aynı salatayı sipariş ediyorum.', '

Şimdi aynı hikâyeyi beş numaralı masadaki adam anlatıyor.
Her hafta burada öğle yemeği yiyorum ve hep aynı salatayı sipariş ediyorum.'), '

Amara nerede çalışıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Amara nerede çalışıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '13. Beş Numaralı Masa'
  AND substr(body, 1, 46) = 'Bugün Amara''nın yeni bir restoranda ilk günü.
' AND instr(body, '

Her hafta burada öğle yemeği yiyorum ve hep aynı salatayı sipariş ediyorum.') AND instr(body, '

Amara nerede çalışıyor?');
UPDATE texts SET body = 'Bu, tepelere bir paket götüren Luca''nın hikâyesi.
' || replace(replace(body, '

Her gün bisikletimle bu yoldan aşağı yukarı gidiyorum.', '

Şimdi aynı hikâyeyi bisikletli kız anlatıyor.
Her gün bisikletimle bu yoldan aşağı yukarı gidiyorum.'), '

Luca ne iş yapıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Luca ne iş yapıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '14. Kâğıt Harita'
  AND substr(body, 1, 63) = 'Luca küçük bir kamyon kullanıyor ve insanlara paket götürüyor.
' AND instr(body, '

Her gün bisikletimle bu yoldan aşağı yukarı gidiyorum.') AND instr(body, '

Luca ne iş yapıyor?');
UPDATE texts SET body = 'Bu hikâye, öğrenci Ines ve çok ağır çantası hakkında.
' || replace(replace(body, '

Egzersiz yapmayı gerçekten çok severim.', '

Şimdi aynı hikâyeyi Marco anlatıyor.
Egzersiz yapmayı gerçekten çok severim.'), '

Ines nereye taşınıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Ines nereye taşınıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '15. Ağır Çanta'
  AND substr(body, 1, 48) = 'Ines bir öğrenci ve yeni bir daireye taşınıyor.
' AND instr(body, '

Egzersiz yapmayı gerçekten çok severim.') AND instr(body, '

Ines nereye taşınıyor?');
UPDATE texts SET body = 'Bu, Kofi''nin ve trendeki koltuğunun hikâyesi.
' || replace(replace(body, '

Ailemi görmek için eve gidiyorum.', '

Şimdi aynı hikâyeyi koltuktaki kadın anlatıyor.
Ailemi görmek için eve gidiyorum.'), '

Kofi bugün nerede olmak zorunda?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Kofi bugün nerede olmak zorunda?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '16. Bir Koltuk, İki Bilet'
  AND substr(body, 1, 56) = 'Kofi telefon satıyor ve bugün büyük bir toplantısı var.
' AND instr(body, '

Ailemi görmek için eve gidiyorum.') AND instr(body, '

Kofi bugün nerede olmak zorunda?');
UPDATE texts SET body = 'Bu hikâye, Rosa ve kızının matematik ödevi hakkında.
' || replace(replace(body, '

Annem bana yardım etmek istiyor, ama sinirleniyor.', '

Şimdi aynı hikâyeyi Lupe anlatıyor.
Annem bana yardım etmek istiyor, ama sinirleniyor.'), '

Rosa nerede çalışıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Rosa nerede çalışıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '17. Mutfak Masasında Matematik'
  AND substr(body, 1, 56) = 'Rosa bilgisayar klavyesi yapan bir fabrikada çalışıyor.
' AND instr(body, '

Annem bana yardım etmek istiyor, ama sinirleniyor.') AND instr(body, '

Rosa nerede çalışıyor?');
UPDATE texts SET body = 'Bu, çok fazla domatesi olan Ivan''ın hikâyesi.
' || replace(replace(body, '

Komşum Ivan''ı severim, ama daha fazla domates yiyemiyorum.', '

Şimdi aynı hikâyeyi Ivan''ın bir komşusu anlatıyor.
Komşum Ivan''ı severim, ama daha fazla domates yiyemiyorum.'), '

Ivan''ın evinin arkasında ne var?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Ivan''ın evinin arkasında ne var?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '18. Çok Fazla Domates'
  AND substr(body, 1, 48) = 'Ivan''ın evinin arkasında küçük bir bahçesi var.
' AND instr(body, '

Komşum Ivan''ı severim, ama daha fazla domates yiyemiyorum.') AND instr(body, '

Ivan''ın evinin arkasında ne var?');
UPDATE texts SET body = 'Bu hikâye, Farid, Mona ve ofislerindeki pencere hakkında.
' || replace(replace(body, '

Farid ve Mona''nın yakınında çalışıyorum ve bir sorunum var.', '

Şimdi aynı hikâyeyi onlarla birlikte çalışan biri anlatıyor.
Farid ve Mona''nın yakınında çalışıyorum ve bir sorunum var.'), '

Farid ve Mona nerede çalışıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Farid ve Mona nerede çalışıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '19. Açık mı, Kapalı mı?'
  AND substr(body, 1, 37) = 'Farid ve Mona aynı ofiste çalışıyor.
' AND instr(body, '

Farid ve Mona''nın yakınında çalışıyorum ve bir sorunum var.') AND instr(body, '

Farid ve Mona nerede çalışıyor?');
UPDATE texts SET body = 'Bu, gözlüklerini bulamayan Arthur''un hikâyesi.
' || replace(replace(body, '

Kocam her gün gözlüklerini kaybeder.', '

Şimdi aynı hikâyeyi Arthur''un eşi June anlatıyor.
Kocam her gün gözlüklerini kaybeder.'), '

Arthur kaç yaşında?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Arthur kaç yaşında?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '20. Arthur''un Gözlükleri'
  AND substr(body, 1, 47) = 'Arthur yetmiş beş yaşında ve artık çalışmıyor.
' AND instr(body, '

Kocam her gün gözlüklerini kaybeder.') AND instr(body, '

Arthur kaç yaşında?');
UPDATE texts SET body = 'Bu hikâye, Nadia, bir doğum günü pastası ve iş arkadaşı hakkında.
' || replace(replace(body, '

Arkadaşım Nadia ofisimizdeki her doğum gününü hatırlar.', '

Şimdi aynı hikâyeyi Nadia''nın arkadaşı Maya anlatıyor.
Arkadaşım Nadia ofisimizdeki her doğum gününü hatırlar.'), '

Nadia nerede çalışıyordu?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Nadia nerede çalışıyordu?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '21. Bir Gün Erken'
  AND substr(body, 1, 57) = 'Nadia yoğun bir ofiste bir dişçinin yanında çalışıyordu.
' AND instr(body, '

Arkadaşım Nadia ofisimizdeki her doğum gününü hatırlar.') AND instr(body, '

Nadia nerede çalışıyordu?');
UPDATE texts SET body = 'Bu, yeni öğretmen Samuel''in okuldaki ilk sabahının hikâyesi.
' || replace(replace(body, '

Yeni öğretmene bir oyun oynamak istedik.', '

Şimdi aynı hikâyeyi sınıftaki Mary adlı kız anlatıyor.
Yeni öğretmene bir oyun oynamak istedik.'), '

Samuel kimdi?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Samuel kimdi?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '22. Yeni Öğretmen'
  AND substr(body, 1, 59) = 'Samuel küçük bir şehir okulunda yeni bir fen öğretmeniydi.
' AND instr(body, '

Yeni öğretmene bir oyun oynamak istedik.') AND instr(body, '

Samuel kimdi?');
UPDATE texts SET body = 'Bu hikâye, yatağının altında eski bir mektup bulan Marta hakkında.
' || replace(replace(body, '

Ablam eskiden her gece hikâye yazardı.', '

Şimdi aynı hikâyeyi Marta''nın kardeşi anlatıyor.
Ablam eskiden her gece hikâye yazardı.'), '

Marta nerede çalışıyordu?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Marta nerede çalışıyordu?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '23. Kendime Bir Mektup'
  AND substr(body, 1, 50) = 'Marta bir otobüs şirketinin ofisinde çalışıyordu.
' AND instr(body, '

Ablam eskiden her gece hikâye yazardı.') AND instr(body, '

Marta nerede çalışıyordu?');
UPDATE texts SET body = 'Bu, taksi şoförü Ali''nin ve bir parti yolculuğunun hikâyesi.
' || replace(replace(body, '

Oğlum hiç geç kalmaz, o yüzden endişelendim.', '

Şimdi aynı hikâyeyi Ali''nin annesi anlatıyor.
Oğlum hiç geç kalmaz, o yüzden endişelendim.'), '

Partide kimler olacaktı?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Partide kimler olacaktı?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '24. Patlak Lastik'
  AND substr(body, 1, 56) = 'Ali şehirde taksi kullanıyordu, ama bugün izin günüydü.
' AND instr(body, '

Oğlum hiç geç kalmaz, o yüzden endişelendim.') AND instr(body, '

Partide kimler olacaktı?');
UPDATE texts SET body = 'Bu hikâye, yüzme öğrenmek isteyen Priya hakkında.
' || replace(replace(body, '

On iki yaşındayım ve teyzemle birlikte yüzme öğretiyorum.', '

Şimdi aynı hikâyeyi Priya''nın on iki yaşındaki antrenörü anlatıyor.
On iki yaşındayım ve teyzemle birlikte yüzme öğretiyorum.'), '

Priya nerede çalışıyordu?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Priya nerede çalışıyordu?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '25. Suyun İçine'
  AND substr(body, 1, 61) = 'Priya yoğun bir şehirde küçük bir giyim dükkânı işletiyordu.
' AND instr(body, '

On iki yaşındayım ve teyzemle birlikte yüzme öğretiyorum.') AND instr(body, '

Priya nerede çalışıyordu?');
UPDATE texts SET body = 'Bu, Jonas''ın ve bozulan çamaşır makinesinin hikâyesi.
' || replace(replace(body, '

Kardeşimin genellikle iyi fikirleri olur, ama geçen hafta sonu öyle olmadı.', '

Şimdi aynı hikâyeyi Jonas''ın ablası anlatıyor.
Kardeşimin genellikle iyi fikirleri olur, ama geçen hafta sonu öyle olmadı.'), '

Bir cumartesi ne durdu?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Bir cumartesi ne durdu?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '26. Çamaşır Makinesi'
  AND substr(body, 1, 76) = 'Bir cumartesi Jonas''ın çamaşır makinesi, içinde bütün kıyafetleriyle durdu.
' AND instr(body, '

Kardeşimin genellikle iyi fikirleri olur, ama geçen hafta sonu öyle olmadı.') AND instr(body, '

Bir cumartesi ne durdu?');
UPDATE texts SET body = 'Bu hikâye, tuhaf bir ses duyan gece bekçisi Chen hakkında.
' || replace(replace(body, '

Erken kalktım ve bahçemde boş bir yatak buldum.', '

Şimdi aynı hikâyeyi yandaki çiftçi anlatıyor.
Erken kalktım ve bahçemde boş bir yatak buldum.'), '

Chen nerede çalışıyordu?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Chen nerede çalışıyordu?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '27. Gece Gelen Ses'
  AND substr(body, 1, 41) = 'Chen büyük bir markette gece bekçisiydi.
' AND instr(body, '

Erken kalktım ve bahçemde boş bir yatak buldum.') AND instr(body, '

Chen nerede çalışıyordu?');
UPDATE texts SET body = 'Bu, Fatima''nın, çocuklarının ve bir kutunun hikâyesi.
' || replace(replace(body, '

Komşumuz eve geç geldi ve kutuyu ona götürdük.', '

Şimdi aynı hikâyeyi Fatima''nın oğullarından biri anlatıyor.
Komşumuz eve geç geldi ve kutuyu ona götürdük.'), '

Fatima kiminle yaşıyordu?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Fatima kiminle yaşıyordu?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '28. Konuşan Kutu'
  AND substr(body, 1, 44) = 'Fatima iki oğlu ve bebek kızıyla yaşıyordu.
' AND instr(body, '

Komşumuz eve geç geldi ve kutuyu ona götürdük.') AND instr(body, '

Fatima kiminle yaşıyordu?');
UPDATE texts SET body = 'Bu hikâye, şehir koşusuna katılmak isteyen Walter hakkında.
' || replace(replace(body, '

Kocam ne beni ne de doktoru dinler.', '

Şimdi aynı hikâyeyi Walter''ın eşi anlatıyor.
Kocam ne beni ne de doktoru dinler.'), '

Walter kimdi?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Walter kimdi?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '29. Sonuncu'
  AND substr(body, 1, 54) = 'Walter emekli bir postacıydı ve altmış üç yaşındaydı.
' AND instr(body, '

Kocam ne beni ne de doktoru dinler.') AND instr(body, '

Walter kimdi?');
UPDATE texts SET body = 'Bu, Sofia''nın ve babasının eski yeşil koltuğunun hikâyesi.
' || replace(replace(body, '

Ben eski eşya alıp satan bir kadınım.', '

Şimdi aynı hikâyeyi koltuğu satın alan kadın anlatıyor.
Ben eski eşya alıp satan bir kadınım.'), '

Sofia ne iş yapıyordu?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Sofia ne iş yapıyordu?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '30. Yeşil Koltuk'
  AND substr(body, 1, 62) = 'Sofia kalabalık bir sokakta küçük bir dükkânda saç kesiyordu.
' AND instr(body, '

Ben eski eşya alıp satan bir kadınım.') AND instr(body, '

Sofia ne iş yapıyordu?');
UPDATE texts SET body = 'Bu hikâye, yağmuru bekleyen çiftçi Kwame hakkında.
' || replace(replace(body, '

Torunum radyosunu çok seviyor.', '

Şimdi aynı hikâyeyi Kwame''nin büyükannesi anlatıyor.
Torunum radyosunu çok seviyor.'), '

Radyo pazartesi günü ne söyledi?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Radyo pazartesi günü ne söyledi?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '31. Yarın Yağmur Var'
  AND substr(body, 1, 62) = 'Kwame''nin küçük bir çiftliği ve büyük bir torba tohumu vardı.
' AND instr(body, '

Torunum radyosunu çok seviyor.') AND instr(body, '

Radyo pazartesi günü ne söyledi?');
UPDATE texts SET body = 'Bu, Dina''nın ve eczaneye gelen çok yorgun bir adamın hikâyesi.
' || replace(replace(body, '

Geçen haftayı unutmayacağım.', '

Şimdi aynı hikâyeyi öksürüğü olan adam anlatıyor.
Geçen haftayı unutmayacağım.'), '

Eczanede kim çalışıyordu?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Eczanede kim çalışıyordu?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '32. Etiketi Oku'
  AND substr(body, 1, 48) = 'Dina ilaç satan küçük bir eczanede çalışıyordu.
' AND instr(body, '

Geçen haftayı unutmayacağım.') AND instr(body, '

Eczanede kim çalışıyordu?');
UPDATE texts SET body = 'Bu hikâye, Leila, ilk işi ve ilk maaşı hakkında.
' || replace(replace(body, '

Kızım ilk işine girdi.', '

Şimdi aynı hikâyeyi Leila''nın babası anlatıyor.
Kızım ilk işine girdi.'), '

Leila geçen ay neye başladı?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Leila geçen ay neye başladı?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '33. İlk Maaş'
  AND substr(body, 1, 51) = 'Leila geçen ay büyük bir ofiste ilk işine başladı.
' AND instr(body, '

Kızım ilk işine girdi.') AND instr(body, '

Leila geçen ay neye başladı?');
UPDATE texts SET body = 'Bu, sallanan bir dişi olan küçük Pablo''nun hikâyesi.
' || replace(replace(body, '

Küçük kardeşim bugün bir diş kaybetti, daha doğrusu az kalsın kaybediyordu.', '

Şimdi aynı hikâyeyi Pablo''nun ablası anlatıyor.
Küçük kardeşim bugün bir diş kaybetti, daha doğrusu az kalsın kaybediyordu.'), '

Pablo kaç yaşındaydı?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Pablo kaç yaşındaydı?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '34. Kayıp Diş'
  AND substr(body, 1, 50) = 'Pablo altı yaşındaydı ve sallanan bir dişi vardı.
' AND instr(body, '

Küçük kardeşim bugün bir diş kaybetti, daha doğrusu az kalsın kaybediyordu.') AND instr(body, '

Pablo kaç yaşındaydı?');
UPDATE texts SET body = 'Bu hikâye, bir ailenin yeni evine taşınmasına yardım eden Hassan hakkında.
' || replace(replace(body, '

Geçen hafta yeni bir daireye taşındık ve bunu hiç unutmayacağım.', '

Şimdi aynı hikâyeyi ailenin annesi anlatıyor.
Geçen hafta yeni bir daireye taşındık ve bunu hiç unutmayacağım.'), '

Hassan''ın işi neydi?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Hassan''ın işi neydi?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '35. Dokuz Numaralı Koli'
  AND substr(body, 1, 49) = 'Hassan''ın işi insanları yeni evlerine taşımaktı.
' AND instr(body, '

Geçen hafta yeni bir daireye taşındık ve bunu hiç unutmayacağım.') AND instr(body, '

Hassan''ın işi neydi?');
UPDATE texts SET body = 'Bu, Olga''nın ve her sabah gördüğü yaşlı bir adamın hikâyesi.
' || replace(replace(body, '

Otuz yıldır bu sokakta yaşıyorum.', '

Şimdi aynı hikâyeyi köpekli yaşlı adam anlatıyor.
Otuz yıldır bu sokakta yaşıyorum.'), '

Sokağın fotoğraflarını kim çekti?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Sokağın fotoğraflarını kim çekti?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '36. Aynı Sokak'
  AND substr(body, 1, 56) = 'Olga çok seyahat ediyor ve işi için fotoğraf çekiyordu.
' AND instr(body, '

Otuz yıldır bu sokakta yaşıyorum.') AND instr(body, '

Sokağın fotoğraflarını kim çekti?');
UPDATE texts SET body = 'Bu hikâye, Raj ve ofise getirdiği yemek hakkında.
' || replace(replace(body, '

Raj ofisimizdeki en kötü yalancı.', '

Şimdi aynı hikâyeyi Raj''ın bir iş arkadaşı anlatıyor.
Raj ofisimizdeki en kötü yalancı.'), '

İnsanlar cuma günü ofise ne getirdi?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
İnsanlar cuma günü ofise ne getirdi?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '37. Ofiste Öğle Yemeği'
  AND substr(body, 1, 58) = 'Cuma günü ofiste herkes öğle yemeği için yiyecek getirdi.
' AND instr(body, '

Raj ofisimizdeki en kötü yalancı.') AND instr(body, '

İnsanlar cuma günü ofise ne getirdi?');
UPDATE texts SET body = 'Bu, Emil''in, eski bir ceketin ve eski bir tren biletinin hikâyesi.
' || replace(replace(body, '

Gençken aktör olmak istiyordum.', '

Şimdi aynı hikâyeyi Emil''in dedesi anlatıyor.
Gençken aktör olmak istiyordum.'), '

Emil kutuda ne buldu?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Emil kutuda ne buldu?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '38. Dedenin Ceketi'
  AND substr(body, 1, 58) = 'Emil bir kutuda dedesinin eski kahverengi ceketini buldu.
' AND instr(body, '

Gençken aktör olmak istiyordum.') AND instr(body, '

Emil kutuda ne buldu?');
UPDATE texts SET body = 'Bu hikâye, Lucia, yaşlı Bay Silva ve yeşil bir papağan hakkında.
' || replace(replace(body, '

On beş yıldır Coco ile yaşıyorum.', '

Şimdi aynı hikâyeyi Bay Silva anlatıyor.
On beş yıldır Coco ile yaşıyorum.'), '

Kimin papağanı vardı?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Kimin papağanı vardı?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '39. Kuşun Söylediği Şey'
  AND substr(body, 1, 60) = 'Lucia''nın yeni bir işi vardı, yaşlı Bay Silva''ya bakıyordu.
' AND instr(body, '

On beş yıldır Coco ile yaşıyorum.') AND instr(body, '

Kimin papağanı vardı?');
UPDATE texts SET body = 'Bu, karlı bir kış sabahında yola çıkan veteriner Astrid''in hikâyesi.
' || replace(replace(body, '

Size yılımın en uzun sabahını anlatacağım.', '

Şimdi aynı hikâyeyi ineği hasta olan çiftçi anlatıyor.
Size yılımın en uzun sabahını anlatacağım.'), '

Astrid ne iş yapıyordu?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Astrid ne iş yapıyordu?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '40. Yoldaki Kar'
  AND substr(body, 1, 39) = 'Astrid küçük bir kasabada veterinerdi.
' AND instr(body, '

Size yılımın en uzun sabahını anlatacağım.') AND instr(body, '

Astrid ne iş yapıyordu?');
UPDATE texts SET body = 'Bu hikâye, telefonu sürekli kapanan kurye Rafael hakkında.
' || replace(replace(body, '

Kardeşim Rafael geçen hafta yeni bir telefon almak istedi.', '

Şimdi aynı hikâyeyi Rafael''in kız kardeşi anlatıyor.
Kardeşim Rafael geçen hafta yeni bir telefon almak istedi.'), '

Rafael''in telefonu neden bütün gün çalışmalı?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Rafael''in telefonu neden bütün gün çalışmalı?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '41. Tamir mi, Yeni Telefon mu?'
  AND substr(body, 1, 85) = 'Rafael bütün şehirde yemek dağıtıyor, bu yüzden telefonu sahip olduğu en önemli şey.
' AND instr(body, '

Kardeşim Rafael geçen hafta yeni bir telefon almak istedi.') AND instr(body, '

Rafael''in telefonu neden bütün gün çalışmalı?');
UPDATE texts SET body = 'Bu, hızlı bir dikiş makinesi almak isteyen Thu''nun hikâyesi.
' || replace(replace(body, '

Ben Thu''nun teyzesiyim ve size o akşam neler hissettiğimi anlatmak istiyorum.', '

Şimdi aynı hikâyeyi Thu''nun teyzesi anlatıyor.
Ben Thu''nun teyzesiyim ve size o akşam neler hissettiğimi anlatmak istiyorum.'), '

Thu''nun parmakları neden ağrıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Thu''nun parmakları neden ağrıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '42. Dikiş Makinesi'
  AND substr(body, 1, 77) = 'Thu pazarda küçük bir tezgâhta çalışıyor ve orada elle kıyafet tamir ediyor.
' AND instr(body, '

Ben Thu''nun teyzesiyim ve size o akşam neler hissettiğimi anlatmak istiyorum.') AND instr(body, '

Thu''nun parmakları neden ağrıyor?');
UPDATE texts SET body = 'Bu hikâye, kuruyemiş yiyemeyen Noor ve bir akşam yemeği daveti hakkında.
' || replace(replace(body, '

Oğlum Sam iyi kalpli, ama bir şeyleri unutmaya yatkın.', '

Şimdi aynı hikâyeyi Sam''in annesi anlatıyor.
Oğlum Sam iyi kalpli, ama bir şeyleri unutmaya yatkın.'), '

Noor''un neye alerjisi var?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Noor''un neye alerjisi var?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '43. Kuruyemiş Olmasın, Lütfen'
  AND substr(body, 1, 53) = 'Noor üniversitede okuyor ve kuruyemişe alerjisi var.
' AND instr(body, '

Oğlum Sam iyi kalpli, ama bir şeyleri unutmaya yatkın.') AND instr(body, '

Noor''un neye alerjisi var?');
UPDATE texts SET body = 'Sıradaki hikâyemiz, birden işe yürümeye başlayan Bilal hakkında.
' || replace(replace(body, '

Doktorum yürümemi söylediğinde evde kimseye anlatmadım.', '

Şimdi aynı hikâyeyi Hamza''nın babası Bilal anlatıyor.
Doktorum yürümemi söylediğinde evde kimseye anlatmadım.'), '

Bilal yıllardır işe nasıl gidiyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Bilal yıllardır işe nasıl gidiyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '44. Babam Neden Yürüyor?'
  AND substr(body, 1, 54) = 'Bilal muhasebeci ve yıllardır işe arabasıyla gidiyor.
' AND instr(body, '

Doktorum yürümemi söylediğinde evde kimseye anlatmadım.') AND instr(body, '

Bilal yıllardır işe nasıl gidiyor?');
UPDATE texts SET body = 'Bu, aynı masayı kullanan ama hiç tanışmayan Irina ve Koji''nin hikâyesi.
' || replace(replace(body, '

Ben Koji ve size bunu kendi bakış açımdan anlatacağım.', '

Şimdi aynı hikâyeyi Koji anlatıyor.
Ben Koji ve size bunu kendi bakış açımdan anlatacağım.'), '

Irina ilk notu neden yazıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Irina ilk notu neden yazıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '45. Ortak Masa'
  AND substr(body, 1, 74) = 'Irina ve Koji hiç tanışmamış olsalar da ofiste aynı masayı kullanıyorlar.
' AND instr(body, '

Ben Koji ve size bunu kendi bakış açımdan anlatacağım.') AND instr(body, '

Irina ilk notu neden yazıyor?');
UPDATE texts SET body = 'Bu hikâye, kızı için bedava bir piyano bulan Mateo hakkında.
' || replace(replace(body, '

Babam, o piyanonun hayatındaki en pahalı bedava şey olduğunu söylüyor.', '

Şimdi aynı hikâyeyi Mateo''nun kızı anlatıyor.
Babam, o piyanonun hayatındaki en pahalı bedava şey olduğunu söylüyor.'), '

Mateo''nun kızı neden bir piyano sahibi oluyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Mateo''nun kızı neden bir piyano sahibi oluyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '46. Bedava Bir Piyano'
  AND substr(body, 1, 56) = 'Mateo tamirci ve kızı uzun zamandır bir piyano istiyor.
' AND instr(body, '

Babam, o piyanonun hayatındaki en pahalı bedava şey olduğunu söylüyor.') AND instr(body, '

Mateo''nun kızı neden bir piyano sahibi oluyor?');
UPDATE texts SET body = 'Bu, elli yaşında okula geri dönen Aisha''nın hikâyesi.
' || replace(replace(body, '

O sınıfa girdiğimde otuz yıldan fazladır ders çalışmamıştım.', '

Şimdi aynı hikâyeyi Aisha anlatıyor.
O sınıfa girdiğimde otuz yıldan fazladır ders çalışmamıştım.'), '

Aisha bitirme sınavına neden hiç girmedi?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Aisha bitirme sınavına neden hiç girmedi?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '47. Gece Okulu'
  AND substr(body, 1, 76) = 'Aisha elli yaşında, bir erkek torunu var ve okula geri dönmeye karar verdi.
' AND instr(body, '

O sınıfa girdiğimde otuz yıldan fazladır ders çalışmamıştım.') AND instr(body, '

Aisha bitirme sınavına neden hiç girmedi?');
UPDATE texts SET body = 'Hikâyemiz, iki komşu, Ana ile Viktor ve bir erik ağacı hakkında.
' || replace(replace(body, '

Ben yan evde oturuyorum ve Ana ile Viktor''u birçok yaz izledim.', '

Şimdi aynı hikâyeyi bir başka komşu anlatıyor.
Ben yan evde oturuyorum ve Ana ile Viktor''u birçok yaz izledim.'), '

Erik ağacı nerede büyüyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Erik ağacı nerede büyüyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '48. Meyve Ağacı'
  AND substr(body, 1, 66) = 'Ana ve Viktor komşu ve bahçelerinin arasında alçak bir duvar var.
' AND instr(body, '

Ben yan evde oturuyorum ve Ana ile Viktor''u birçok yaz izledim.') AND instr(body, '

Erik ağacı nerede büyüyor?');
UPDATE texts SET body = 'Bu, hata yapan dikkatli bir kasiyerin, Joy''un hikâyesi.
' || replace(replace(body, '

İşim için çok seyahat ediyorum ve para üstümü nadiren kontrol ediyorum.', '

Şimdi aynı hikâyeyi müşteri anlatıyor.
İşim için çok seyahat ediyorum ve para üstümü nadiren kontrol ediyorum.'), '

Joy nerede çalışıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Joy nerede çalışıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '49. Fazla Para Üstü'
  AND substr(body, 1, 73) = 'Joy havaalanının yakınındaki küçük bir mağazada kasiyer ve çok dikkatli.
' AND instr(body, '

İşim için çok seyahat ediyorum ve para üstümü nadiren kontrol ediyorum.') AND instr(body, '

Joy nerede çalışıyor?');
UPDATE texts SET body = 'Bu hikâye, ekransız bir hafta geçirmek isteyen Minh hakkında.
' || replace(replace(body, '

Ailemiz hâlâ babamın kuralını koyduğu o haftayı konuşuyor.', '

Şimdi aynı hikâyeyi Minh''in kızı anlatıyor.
Ailemiz hâlâ babamın kuralını koyduğu o haftayı konuşuyor.'), '

Minh yeni kuralı neden koyuyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Minh yeni kuralı neden koyuyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '50. Ekransız Bir Hafta'
  AND substr(body, 1, 72) = 'Minh ailesinin ekranlara bakarak çok fazla zaman geçirdiğini düşünüyor.
' AND instr(body, '

Ailemiz hâlâ babamın kuralını koyduğu o haftayı konuşuyor.') AND instr(body, '

Minh yeni kuralı neden koyuyor?');
UPDATE texts SET body = 'Bu, kuzeni Samira iki günlüğüne kalmaya gelen Karim''in hikâyesi.
' || replace(replace(body, '

Sadece iki gün kalmak istiyordum, çünkü sorun olmak istemiyordum.', '

Şimdi aynı hikâyeyi Karim''in kuzeni Samira anlatıyor.
Sadece iki gün kalmak istiyordum, çünkü sorun olmak istemiyordum.'), '

Samira Karim''i neden arıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Samira Karim''i neden arıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '51. Gitmeyen Kuzen'
  AND substr(body, 1, 85) = 'Karim Fransa''da gece fırıncısı olarak çalışıyor, bu yüzden genellikle gündüz uyuyor.
' AND instr(body, '

Sadece iki gün kalmak istiyordum, çünkü sorun olmak istemiyordum.') AND instr(body, '

Samira Karim''i neden arıyor?');
UPDATE texts SET body = 'Bu hikâye, aynı odayı paylaşan iki kardeş, Mina ve Jun hakkında.
' || replace(replace(body, '

Ablam her şeyin müdürü olduğunu sanıyor, bu yüzden bir çizgi çekti.', '

Şimdi aynı hikâyeyi Mina''nın erkek kardeşi Jun anlatıyor.
Ablam her şeyin müdürü olduğunu sanıyor, bu yüzden bir çizgi çekti.'), '

Mina ve Jun nerede yaşıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Mina ve Jun nerede yaşıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '52. İki Kişiye Bir Oda'
  AND substr(body, 1, 87) = 'Mina ve erkek kardeşi Jun Güney Kore''de yaşayan iki çocuk ve aynı odayı paylaşıyorlar.
' AND instr(body, '

Ablam her şeyin müdürü olduğunu sanıyor, bu yüzden bir çizgi çekti.') AND instr(body, '

Mina ve Jun nerede yaşıyor?');
UPDATE texts SET body = 'Bu, izin gününde dinlenmek isteyen Doktor Mensah''ın hikâyesi.
' || replace(replace(body, '

Doktoru rahatsız etmek istemiyordum, çünkü pazartesinin onun özel izin günü olduğunu herkes bilir.', '

Şimdi aynı hikâyeyi bebeğin babası anlatıyor.
Doktoru rahatsız etmek istemiyordum, çünkü pazartesinin onun özel izin günü olduğunu herkes bilir.'), '

Doktor Mensah neden ağacın altında oturuyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Doktor Mensah neden ağacın altında oturuyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '53. Doktorun İzin Günü'
  AND substr(body, 1, 84) = 'Doktor Mensah Gana''da bir köyde işine çok bağlı bir doktor ve bugün onun izin günü.
' AND instr(body, '

Doktoru rahatsız etmek istemiyordum, çünkü pazartesinin onun özel izin günü olduğunu herkes bilir.') AND instr(body, '

Doktor Mensah neden ağacın altında oturuyor?');
UPDATE texts SET body = 'Bu hikâye, uzun bir toplantıda çok sıkılan Ruth hakkında.
' || replace(replace(body, '

Şirkette yıllarca başarılı bir şekilde çalışmıştım ve daha önce hiç yanlış mesaj göndermemiştim.', '

Şimdi aynı hikâyeyi Ruth anlatıyor.
Şirkette yıllarca başarılı bir şekilde çalışmıştım ve daha önce hiç yanlış mesaj göndermemiştim.'), '

Ruth nerede çalışıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Ruth nerede çalışıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '54. Patrona Giden Mesaj'
  AND substr(body, 1, 70) = 'Ruth Avustralya''da bahçe sandalyesi satan bir şirkette resepsiyonist.
' AND instr(body, '

Şirkette yıllarca başarılı bir şekilde çalışmıştım ve daha önce hiç yanlış mesaj göndermemiştim.') AND instr(body, '

Ruth nerede çalışıyor?');
UPDATE texts SET body = 'Sıradaki hikâyemiz, Koç André ve çocuk futbol takımı hakkında.
' || replace(replace(body, '

Ben Amina ve diğer takımın attığı tek bir golü bile unutmamıştım.', '

Şimdi aynı hikâyeyi takımın en iyi oyuncusu Amina anlatıyor.
Ben Amina ve diğer takımın attığı tek bir golü bile unutmamıştım.'), '

André Kamerun''da ne yapıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
André Kamerun''da ne yapıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '55. Takım Fotoğrafı'
  AND substr(body, 1, 76) = 'André Kamerun''da küçük bir kasabada bir çocuk futbol takımını çalıştırıyor.
' AND instr(body, '

Ben Amina ve diğer takımın attığı tek bir golü bile unutmamıştım.') AND instr(body, '

André Kamerun''da ne yapıyor?');
UPDATE texts SET body = 'Bu, sisli bir havaalanında mahsur kalan öğretmen Dmitri''nin hikâyesi.
' || replace(replace(body, '

Şehirde çok önemli bir toplantım vardı ve her dakikayı planlamıştım.', '

Şimdi aynı hikâyeyi iş adamı anlatıyor.
Şehirde çok önemli bir toplantım vardı ve her dakikayı planlamıştım.'), '

Neden hiçbir uçuş havaalanından kalkamıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Neden hiçbir uçuş havaalanından kalkamıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '56. Havaalanında Sis'
  AND substr(body, 1, 89) = 'Dmitri Gürcistan''da öğretmen ve kız kardeşini ziyaret etmek için büyük bir şehre uçacak.
' AND instr(body, '

Şehirde çok önemli bir toplantım vardı ve her dakikayı planlamıştım.') AND instr(body, '

Neden hiçbir uçuş havaalanından kalkamıyor?');
UPDATE texts SET body = 'Bu hikâye, büyükannesinin çorbasını yapmak isteyen Carmen hakkında.
' || replace(replace(body, '

Kızım motorlardan çok iyi anlar, ama çorba bir motor değil.', '

Şimdi aynı hikâyeyi Carmen''in annesi anlatıyor.
Kızım motorlardan çok iyi anlar, ama çorba bir motor değil.'), '

Carmen''in işi ne?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Carmen''in işi ne?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '57. Eksik Malzeme'
  AND substr(body, 1, 86) = 'Carmen İspanya''da şehir otobüslerini tamir ediyor ve neredeyse her şeyi onarabiliyor.
' AND instr(body, '

Kızım motorlardan çok iyi anlar, ama çorba bir motor değil.') AND instr(body, '

Carmen''in işi ne?');
UPDATE texts SET body = 'Bu, arkadaşı için konuşma yapması gereken Tunde''nin hikâyesi.
' || replace(replace(body, '

Ben Emeka ve konuşmaları sevmem, hele benim hakkımdaysa.', '

Şimdi aynı hikâyeyi Tunde''nin arkadaşı Emeka anlatıyor.
Ben Emeka ve konuşmaları sevmem, hele benim hakkımdaysa.'), '

Tunde nerede çalışıyor?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Tunde nerede çalışıyor?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '58. Üç Dakika'
  AND substr(body, 1, 99) = 'Tunde Nijerya''da büyük bir depoda çalışıyor, orada koli taşıyor ve arabalarla kamyonları yüklüyor.
' AND instr(body, '

Ben Emeka ve konuşmaları sevmem, hele benim hakkımdaysa.') AND instr(body, '

Tunde nerede çalışıyor?');
UPDATE texts SET body = 'Bu hikâye, seksen yaşındaki Zofia ve yeni komşusu Sami hakkında.
' || replace(replace(body, '

Geldiğimde pek İngilizce konuşamıyordum ve bir şey istemeye çok utanıyordum.', '

Şimdi aynı hikâyeyi yeni komşu Sami anlatıyor.
Geldiğimde pek İngilizce konuşamıyordum ve bir şey istemeye çok utanıyordum.'), '

Zofia kaç yaşında?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Zofia kaç yaşında?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '59. Çitin Üstünden Kelimeler'
  AND substr(body, 1, 43) = 'Zofia seksen yaşında, ama hâlâ çok meşgul.
' AND instr(body, '

Geldiğimde pek İngilizce konuşamıyordum ve bir şey istemeye çok utanıyordum.') AND instr(body, '

Zofia kaç yaşında?');
UPDATE texts SET body = 'Bu, küçük kütüphanesi kapanma tehlikesinde olan kütüphaneci Yara''nın hikâyesi.
' || replace(replace(body, '

Toplantıya maliyet ve talep rakamlarıyla geldim, çünkü belediye benden para tasarrufu yapmamı istemişti.', '

Şimdi aynı hikâyeyi belediyedeki adam anlatıyor.
Toplantıya maliyet ve talep rakamlarıyla geldim, çünkü belediye benden para tasarrufu yapmamı istemişti.'), '

Yara''nın işi ne?', '

Şimdi hikâyeyle ilgili birkaç soru. Cevap verebilirsiniz ya da sadece dinleyebilirsiniz.
Yara''nın işi ne?')
  WHERE owner_id IS NULL AND lang = 'tr' AND category = 'Everyday Stories' AND title = '60. Küçük Kütüphane'
  AND substr(body, 1, 73) = 'Yara Ürdün''de kütüphaneci ve yıllardır aynı küçük kütüphanede çalışıyor.
' AND instr(body, '

Toplantıya maliyet ve talep rakamlarıyla geldim, çünkü belediye benden para tasarrufu yapmamı istemişti.') AND instr(body, '

Yara''nın işi ne?');
