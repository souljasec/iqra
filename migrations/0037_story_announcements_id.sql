-- Everyday Stories, id: every part now says what comes: what the story is about, who tells it again, the questions.
-- Only stories that still begin their parts as published are changed; one that a school has edited stays as it is.
UPDATE texts SET body = 'Ini cerita tentang Lena dan seorang anak lelaki dengan sepeda merah yang tua.
' || replace(replace(body, '

Saya punya sepeda tua kakek saya.', '

Sekarang cerita yang sama, diceritakan oleh Leo.
Saya punya sepeda tua kakek saya.'), '

Apakah Lena punya restoran?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apakah Lena punya restoran?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '1. Sepeda Merah yang Tua'
  AND substr(body, 1, 37) = 'Lena punya sebuah toko sepeda kecil.
' AND instr(body, '

Saya punya sepeda tua kakek saya.') AND instr(body, '

Apakah Lena punya restoran?');
UPDATE texts SET body = 'Berikut ini cerita tentang Omar, seorang sopir bus di kota besar.
' || replace(replace(body, '

Hari ini hari pertama saya di pekerjaan baru.', '

Sekarang cerita yang sama, diceritakan oleh lelaki yang memakai jas baru.
Hari ini hari pertama saya di pekerjaan baru.'), '

Apakah Omar mengemudi mobil atau bus?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apakah Omar mengemudi mobil atau bus?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '2. Kotak Makan Siang di Bus'
  AND substr(body, 1, 41) = 'Omar mengemudi bus di sebuah kota besar.
' AND instr(body, '

Hari ini hari pertama saya di pekerjaan baru.') AND instr(body, '

Apakah Omar mengemudi mobil atau bus?');
UPDATE texts SET body = 'Ini cerita tentang Mei, seorang perawat yang mendengar musik di malam hari.
' || replace(replace(body, '

Saya suka piano, tetapi satu bagian dari lagu saya sangat susah.', '

Sekarang cerita yang sama, diceritakan oleh Nora.
Saya suka piano, tetapi satu bagian dari lagu saya sangat susah.'), '

Apakah Mei seorang guru atau seorang perawat?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apakah Mei seorang guru atau seorang perawat?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '3. Musik di Malam Hari'
  AND substr(body, 1, 68) = 'Mei adalah seorang perawat, dan dia mulai bekerja pagi-pagi sekali.
' AND instr(body, '

Saya suka piano, tetapi satu bagian dari lagu saya sangat susah.') AND instr(body, '

Apakah Mei seorang guru atau seorang perawat?');
UPDATE texts SET body = 'Cerita ini tentang Diego dan Luz, yang memasak sup untuk Ibu.
' || replace(replace(body, '

Ibu saya sakit, dan Ayah ingin memasak untuk Ibu.', '

Sekarang cerita yang sama, diceritakan oleh Luz.
Ibu saya sakit, dan Ayah ingin memasak untuk Ibu.'), '

Apakah Ibu sehat atau sakit hari ini?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apakah Ibu sehat atau sakit hari ini?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '4. Terlalu Banyak Garam'
  AND substr(body, 1, 27) = 'Ibu sedang sakit hari ini.
' AND instr(body, '

Ibu saya sakit, dan Ayah ingin memasak untuk Ibu.') AND instr(body, '

Apakah Ibu sehat atau sakit hari ini?');
UPDATE texts SET body = 'Berikut ini cerita tentang Grace, telepon barunya, dan cucu lelakinya, Daniel.
' || replace(replace(body, '

Saya seorang mahasiswa, dan saya menelepon Nenek setiap hari Minggu jam tujuh.', '

Sekarang cerita yang sama, diceritakan oleh Daniel.
Saya seorang mahasiswa, dan saya menelepon Nenek setiap hari Minggu jam tujuh.'), '

Di mana Daniel belajar?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Daniel belajar?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '5. Telepon Baru Nenek'
  AND substr(body, 1, 24) = 'Grace tinggal di Kenya.
' AND instr(body, '

Saya seorang mahasiswa, dan saya menelepon Nenek setiap hari Minggu jam tujuh.') AND instr(body, '

Di mana Daniel belajar?');
UPDATE texts SET body = 'Cerita ini tentang seorang anak lelaki bernama Yusuf dan buku perpustakaannya.
' || replace(replace(body, '

Anak lelaki saya, Yusuf, suka membaca, tetapi dia tidak suka bersih-bersih.', '

Sekarang cerita yang sama, diceritakan oleh ibu Yusuf.
Anak lelaki saya, Yusuf, suka membaca, tetapi dia tidak suka bersih-bersih.'), '

Berapa umur Yusuf?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Berapa umur Yusuf?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '6. Buku di Kolong Ranjang'
  AND substr(body, 1, 70) = 'Yusuf berumur sembilan tahun, dan dia punya sebuah buku perpustakaan.
' AND instr(body, '

Anak lelaki saya, Yusuf, suka membaca, tetapi dia tidak suka bersih-bersih.') AND instr(body, '

Berapa umur Yusuf?');
UPDATE texts SET body = 'Ini cerita tentang Hana, yang menjual payung di pasar.
' || replace(replace(body, '

Saya menjual perhiasan di sebelah Hana di pasar.', '

Sekarang cerita yang sama, diceritakan oleh perempuan di sebelah Hana.
Saya menjual perhiasan di sebelah Hana di pasar.'), '

Apa yang Hana jual di pasar?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa yang Hana jual di pasar?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '7. Payung di Bawah Matahari'
  AND substr(body, 1, 30) = 'Hana menjual payung di pasar.
' AND instr(body, '

Saya menjual perhiasan di sebelah Hana di pasar.') AND instr(body, '

Apa yang Hana jual di pasar?');
UPDATE texts SET body = 'Berikut ini cerita tentang Peter, yang bekerja pada malam hari di sebuah hotel kecil.
' || replace(replace(body, '

Saya sedang cuti liburan, dan pesawat saya sangat terlambat.', '

Sekarang cerita yang sama, diceritakan oleh tamu hotel itu.
Saya sedang cuti liburan, dan pesawat saya sangat terlambat.'), '

Di mana Peter bekerja pada malam hari?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Peter bekerja pada malam hari?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '8. Kamar Dua Belas'
  AND substr(body, 1, 64) = 'Peter bekerja di meja depan sebuah hotel kecil pada malam hari.
' AND instr(body, '

Saya sedang cuti liburan, dan pesawat saya sangat terlambat.') AND instr(body, '

Di mana Peter bekerja pada malam hari?');
UPDATE texts SET body = 'Cerita ini tentang Anika dan tanaman hijau di sebelah mejanya.
' || replace(replace(body, '

Meja saya di sebelah meja Anika.', '

Sekarang cerita yang sama, diceritakan oleh seorang lelaki di kantor Anika.
Meja saya di sebelah meja Anika.'), '

Di mana Anika bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Anika bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '9. Tanaman Hijau'
  AND substr(body, 1, 53) = 'Anika bekerja di kantor dengan angka sepanjang hari.
' AND instr(body, '

Meja saya di sebelah meja Anika.') AND instr(body, '

Di mana Anika bekerja?');
UPDATE texts SET body = 'Ini cerita tentang Tariq, lelaki kuat yang pergi ke dokter gigi.
' || replace(replace(body, '

Hari ini saya ada di dokter gigi bersama Ayah.', '

Sekarang cerita yang sama, diceritakan oleh anak perempuan kecil itu.
Hari ini saya ada di dokter gigi bersama Ayah.'), '

Apa pekerjaan Tariq?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa pekerjaan Tariq?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '10. Si Pemberani'
  AND substr(body, 1, 54) = 'Tariq membangun rumah, dan dia sangat besar dan kuat.
' AND instr(body, '

Hari ini saya ada di dokter gigi bersama Ayah.') AND instr(body, '

Apa pekerjaan Tariq?');
UPDATE texts SET body = 'Berikut ini cerita tentang Elena, tukang roti yang punya masalah besar.
' || replace(replace(body, '

Bayi saya tidak banyak tidur di malam hari.', '

Sekarang cerita yang sama, diceritakan oleh Bu Pappas, tetangga Elena.
Bayi saya tidak banyak tidur di malam hari.'), '

Apa pekerjaan Elena?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa pekerjaan Elena?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '11. Roti Jam Enam'
  AND substr(body, 1, 48) = 'Elena seorang tukang roti di sebuah kota kecil.
' AND instr(body, '

Bayi saya tidak banyak tidur di malam hari.') AND instr(body, '

Apa pekerjaan Elena?');
UPDATE texts SET body = 'Ini cerita tentang Nils, seorang pelaut tua yang suka memancing.
' || replace(replace(body, '

Kakek saya suka membeli barang elektronik.', '

Sekarang cerita yang sama, diceritakan oleh Liv.
Kakek saya suka membeli barang elektronik.'), '

Nils suka apa?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Nils suka apa?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '12. Ikan Besar'
  AND substr(body, 1, 62) = 'Nils seorang pelaut tua, dan sekarang dia punya banyak waktu.
' AND instr(body, '

Kakek saya suka membeli barang elektronik.') AND instr(body, '

Nils suka apa?');
UPDATE texts SET body = 'Cerita ini tentang Amara dan hari pertamanya di restoran baru.
' || replace(replace(body, '

Saya makan siang di sini setiap minggu, dan saya selalu memesan salad yang sama.', '

Sekarang cerita yang sama, diceritakan oleh lelaki di meja lima.
Saya makan siang di sini setiap minggu, dan saya selalu memesan salad yang sama.'), '

Di mana Amara bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Amara bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '13. Meja Lima'
  AND substr(body, 1, 53) = 'Hari ini hari pertama Amara di sebuah restoran baru.
' AND instr(body, '

Saya makan siang di sini setiap minggu, dan saya selalu memesan salad yang sama.') AND instr(body, '

Di mana Amara bekerja?');
UPDATE texts SET body = 'Berikut ini cerita tentang Luca, yang mengantar paket ke arah bukit.
' || replace(replace(body, '

Setiap hari saya bersepeda naik turun di jalan ini.', '

Sekarang cerita yang sama, diceritakan oleh anak perempuan bersepeda itu.
Setiap hari saya bersepeda naik turun di jalan ini.'), '

Apa pekerjaan Luca?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa pekerjaan Luca?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '14. Peta Kertas'
  AND substr(body, 1, 71) = 'Luca mengemudi truk kecil, dan dia mengantar paket kepada orang-orang.
' AND instr(body, '

Setiap hari saya bersepeda naik turun di jalan ini.') AND instr(body, '

Apa pekerjaan Luca?');
UPDATE texts SET body = 'Cerita ini tentang Ines, seorang mahasiswa, dan tasnya yang sangat berat.
' || replace(replace(body, '

Saya sangat menikmati olahraga.', '

Sekarang cerita yang sama, diceritakan oleh Marco.
Saya sangat menikmati olahraga.'), '

Ines pindah ke mana?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Ines pindah ke mana?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '15. Tas yang Berat'
  AND substr(body, 1, 65) = 'Ines seorang mahasiswa, dan dia sedang pindah ke apartemen baru.
' AND instr(body, '

Saya sangat menikmati olahraga.') AND instr(body, '

Ines pindah ke mana?');
UPDATE texts SET body = 'Ini cerita tentang Kofi dan tempat duduknya di kereta.
' || replace(replace(body, '

Saya sedang pulang untuk bertemu keluarga saya.', '

Sekarang cerita yang sama, diceritakan oleh perempuan di tempat duduk itu.
Saya sedang pulang untuk bertemu keluarga saya.'), '

Kofi harus berada di mana hari ini?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Kofi harus berada di mana hari ini?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '16. Satu Tempat Duduk, Dua Tiket'
  AND substr(body, 1, 58) = 'Kofi menjual telepon, dan hari ini dia punya rapat besar.
' AND instr(body, '

Saya sedang pulang untuk bertemu keluarga saya.') AND instr(body, '

Kofi harus berada di mana hari ini?');
UPDATE texts SET body = 'Berikut ini cerita tentang Rosa dan PR matematika anak perempuannya.
' || replace(replace(body, '

Ibu saya ingin membantu saya, tetapi dia jadi kesal.', '

Sekarang cerita yang sama, diceritakan oleh Lupe.
Ibu saya ingin membantu saya, tetapi dia jadi kesal.'), '

Di mana Rosa bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Rosa bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '17. Matematika di Meja Dapur'
  AND substr(body, 1, 72) = 'Rosa bekerja di sebuah pabrik yang membuat papan tombol untuk komputer.
' AND instr(body, '

Ibu saya ingin membantu saya, tetapi dia jadi kesal.') AND instr(body, '

Di mana Rosa bekerja?');
UPDATE texts SET body = 'Cerita ini tentang Ivan, yang punya terlalu banyak tomat.
' || replace(replace(body, '

Saya suka tetangga saya Ivan, tetapi saya tidak bisa makan tomat lagi.', '

Sekarang cerita yang sama, diceritakan oleh salah satu tetangga Ivan.
Saya suka tetangga saya Ivan, tetapi saya tidak bisa makan tomat lagi.'), '

Apa yang Ivan punya di belakang rumahnya?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa yang Ivan punya di belakang rumahnya?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '18. Banyak Sekali Tomat'
  AND substr(body, 1, 45) = 'Ivan punya kebun kecil di belakang rumahnya.
' AND instr(body, '

Saya suka tetangga saya Ivan, tetapi saya tidak bisa makan tomat lagi.') AND instr(body, '

Apa yang Ivan punya di belakang rumahnya?');
UPDATE texts SET body = 'Berikut ini cerita tentang Farid, Mona, dan jendela di kantor mereka.
' || replace(replace(body, '

Saya bekerja di dekat Farid dan Mona, dan saya punya masalah.', '

Sekarang cerita yang sama, diceritakan oleh seorang rekan kerja mereka.
Saya bekerja di dekat Farid dan Mona, dan saya punya masalah.'), '

Di mana Farid dan Mona bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Farid dan Mona bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '19. Buka atau Tutup'
  AND substr(body, 1, 44) = 'Farid dan Mona bekerja di kantor yang sama.
' AND instr(body, '

Saya bekerja di dekat Farid dan Mona, dan saya punya masalah.') AND instr(body, '

Di mana Farid dan Mona bekerja?');
UPDATE texts SET body = 'Ini cerita tentang Arthur, yang tidak bisa menemukan kacamatanya.
' || replace(replace(body, '

Suami saya kehilangan kacamatanya setiap hari.', '

Sekarang cerita yang sama, diceritakan oleh June, istri Arthur.
Suami saya kehilangan kacamatanya setiap hari.'), '

Berapa umur Arthur?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Berapa umur Arthur?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '20. Kacamata Arthur'
  AND substr(body, 1, 71) = 'Arthur berumur tujuh puluh lima tahun, dan sekarang dia tidak bekerja.
' AND instr(body, '

Suami saya kehilangan kacamatanya setiap hari.') AND instr(body, '

Berapa umur Arthur?');
UPDATE texts SET body = 'Ini cerita tentang Nadia, sebuah kue ulang tahun, dan temannya di kantor.
' || replace(replace(body, '

Teman saya Nadia ingat setiap ulang tahun di kantor kami.', '

Sekarang cerita yang sama, diceritakan oleh Maya, teman Nadia.
Teman saya Nadia ingat setiap ulang tahun di kantor kami.'), '

Di mana Nadia bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Nadia bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '21. Terlalu Cepat Satu Hari'
  AND substr(body, 1, 62) = 'Nadia bekerja untuk seorang dokter gigi di kantor yang sibuk.
' AND instr(body, '

Teman saya Nadia ingat setiap ulang tahun di kantor kami.') AND instr(body, '

Di mana Nadia bekerja?');
UPDATE texts SET body = 'Ini cerita tentang Samuel, seorang guru baru, dan pagi pertamanya di sekolah.
' || replace(replace(body, '

Kami ingin mengerjai guru baru itu.', '

Sekarang cerita yang sama, diceritakan oleh Mary, seorang murid di kelas itu.
Kami ingin mengerjai guru baru itu.'), '

Siapa Samuel?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Siapa Samuel?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '22. Guru Baru'
  AND substr(body, 1, 72) = 'Samuel adalah guru ilmu alam yang baru di sebuah sekolah kecil di kota.
' AND instr(body, '

Kami ingin mengerjai guru baru itu.') AND instr(body, '

Siapa Samuel?');
UPDATE texts SET body = 'Berikut ini cerita tentang Marta, yang menemukan surat lama di kolong ranjang.
' || replace(replace(body, '

Dulu kakak saya menulis cerita fiksi setiap malam.', '

Sekarang cerita yang sama, diceritakan oleh adik Marta.
Dulu kakak saya menulis cerita fiksi setiap malam.'), '

Di mana Marta bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Marta bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '23. Surat untuk Diri Sendiri'
  AND substr(body, 1, 47) = 'Marta bekerja di kantor sebuah perusahaan bus.
' AND instr(body, '

Dulu kakak saya menulis cerita fiksi setiap malam.') AND instr(body, '

Di mana Marta bekerja?');
UPDATE texts SET body = 'Ini cerita tentang Ali, seorang sopir taksi, dan perjalanan ke sebuah pesta.
' || replace(replace(body, '

Anak lelaki saya tidak pernah terlambat, jadi saya khawatir.', '

Sekarang cerita yang sama, diceritakan oleh ibu Ali.
Anak lelaki saya tidak pernah terlambat, jadi saya khawatir.'), '

Siapa yang akan ada di pesta itu?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Siapa yang akan ada di pesta itu?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '24. Ban Kempis'
  AND substr(body, 1, 63) = 'Ali mengemudi taksi di kota, tetapi hari ini dia sedang libur.
' AND instr(body, '

Anak lelaki saya tidak pernah terlambat, jadi saya khawatir.') AND instr(body, '

Siapa yang akan ada di pesta itu?');
UPDATE texts SET body = 'Berikut ini cerita tentang Priya, yang ingin belajar berenang.
' || replace(replace(body, '

Saya berumur dua belas tahun, dan saya mengajar renang bersama bibi saya.', '

Sekarang cerita yang sama, diceritakan oleh pelatih kecil Priya.
Saya berumur dua belas tahun, dan saya mengajar renang bersama bibi saya.'), '

Di mana Priya bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Priya bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '25. Masuk ke Air'
  AND substr(body, 1, 62) = 'Priya mengelola sebuah toko pakaian kecil di kota yang sibuk.
' AND instr(body, '

Saya berumur dua belas tahun, dan saya mengajar renang bersama bibi saya.') AND instr(body, '

Di mana Priya bekerja?');
UPDATE texts SET body = 'Ini cerita tentang Jonas dan mesin cucinya yang rusak.
' || replace(replace(body, '

Saudara lelaki saya biasanya punya ide bagus, tetapi tidak akhir pekan lalu.', '

Sekarang cerita yang sama, diceritakan oleh saudara perempuan Jonas.
Saudara lelaki saya biasanya punya ide bagus, tetapi tidak akhir pekan lalu.'), '

Apa yang berhenti pada suatu hari Sabtu?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa yang berhenti pada suatu hari Sabtu?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '26. Mesin Cuci'
  AND substr(body, 1, 83) = 'Pada suatu hari Sabtu, mesin cuci Jonas berhenti dengan semua pakaiannya di dalam.
' AND instr(body, '

Saudara lelaki saya biasanya punya ide bagus, tetapi tidak akhir pekan lalu.') AND instr(body, '

Apa yang berhenti pada suatu hari Sabtu?');
UPDATE texts SET body = 'Berikut ini cerita tentang Chen, penjaga malam yang mendengar suara aneh.
' || replace(replace(body, '

Saya bangun pagi-pagi dan menemukan tempat tidur kosong di halaman saya.', '

Sekarang cerita yang sama, diceritakan oleh petani sebelah.
Saya bangun pagi-pagi dan menemukan tempat tidur kosong di halaman saya.'), '

Di mana Chen bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Chen bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '27. Suara di Malam Hari'
  AND substr(body, 1, 70) = 'Chen bekerja sebagai penjaga malam di sebuah toko makanan yang besar.
' AND instr(body, '

Saya bangun pagi-pagi dan menemukan tempat tidur kosong di halaman saya.') AND instr(body, '

Di mana Chen bekerja?');
UPDATE texts SET body = 'Ini cerita tentang Fatima, anak-anaknya, dan sebuah kotak di pintu.
' || replace(replace(body, '

Tetangga kami pulang larut, dan kami membawa kotak itu kepadanya.', '

Sekarang cerita yang sama, diceritakan oleh salah satu anak lelaki Fatima.
Tetangga kami pulang larut, dan kami membawa kotak itu kepadanya.'), '

Fatima tinggal bersama siapa?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Fatima tinggal bersama siapa?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '28. Kotak yang Berbicara'
  AND substr(body, 1, 65) = 'Fatima tinggal bersama dua anak lelakinya dan bayi perempuannya.
' AND instr(body, '

Tetangga kami pulang larut, dan kami membawa kotak itu kepadanya.') AND instr(body, '

Fatima tinggal bersama siapa?');
UPDATE texts SET body = 'Berikut ini cerita tentang Walter, yang ingin ikut lomba lari di kota.
' || replace(replace(body, '

Suami saya tidak pernah mendengarkan saya atau dokter.', '

Sekarang cerita yang sama, diceritakan oleh istri Walter.
Suami saya tidak pernah mendengarkan saya atau dokter.'), '

Siapa Walter?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Siapa Walter?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '29. Tempat Terakhir'
  AND substr(body, 1, 72) = 'Walter seorang pensiunan tukang pos, dan umurnya enam puluh tiga tahun.
' AND instr(body, '

Suami saya tidak pernah mendengarkan saya atau dokter.') AND instr(body, '

Siapa Walter?');
UPDATE texts SET body = 'Ini cerita tentang Sofia dan kursi hijau tua milik ayahnya.
' || replace(replace(body, '

Saya seorang perempuan yang membeli dan menjual barang-barang lama.', '

Sekarang cerita yang sama, diceritakan oleh perempuan yang membeli kursi itu.
Saya seorang perempuan yang membeli dan menjual barang-barang lama.'), '

Apa pekerjaan Sofia?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa pekerjaan Sofia?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '30. Kursi Hijau'
  AND substr(body, 1, 64) = 'Sofia memotong rambut di sebuah toko kecil di jalan yang ramai.
' AND instr(body, '

Saya seorang perempuan yang membeli dan menjual barang-barang lama.') AND instr(body, '

Apa pekerjaan Sofia?');
UPDATE texts SET body = 'Berikut ini cerita tentang Kwame, seorang petani yang sedang menunggu hujan.
' || replace(replace(body, '

Cucu saya sangat menyukai radionya.', '

Sekarang cerita yang sama, diceritakan oleh nenek Kwame.
Cucu saya sangat menyukai radionya.'), '

Apa yang dikatakan radio pada hari Senin?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa yang dikatakan radio pada hari Senin?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '31. Besok Hujan'
  AND substr(body, 1, 51) = 'Kwame punya ladang kecil dan sekarung besar benih.
' AND instr(body, '

Cucu saya sangat menyukai radionya.') AND instr(body, '

Apa yang dikatakan radio pada hari Senin?');
UPDATE texts SET body = 'Ini cerita tentang Dina dan lelaki yang sangat lelah di tokonya.
' || replace(replace(body, '

Saya tidak akan melupakan minggu lalu.', '

Sekarang cerita yang sama, diceritakan oleh lelaki yang batuk itu.
Saya tidak akan melupakan minggu lalu.'), '

Siapa yang bekerja di toko obat?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Siapa yang bekerja di toko obat?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '32. Baca Labelnya'
  AND substr(body, 1, 53) = 'Dina bekerja di sebuah toko kecil yang menjual obat.
' AND instr(body, '

Saya tidak akan melupakan minggu lalu.') AND instr(body, '

Siapa yang bekerja di toko obat?');
UPDATE texts SET body = 'Berikut ini cerita tentang Leila, pekerjaan pertamanya, dan gaji pertamanya.
' || replace(replace(body, '

Putri saya punya pekerjaan pertamanya.', '

Sekarang cerita yang sama, diceritakan oleh ayah Leila.
Putri saya punya pekerjaan pertamanya.'), '

Apa yang dimulai Leila bulan lalu?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa yang dimulai Leila bulan lalu?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '33. Gaji Pertama'
  AND substr(body, 1, 77) = 'Bulan lalu Leila mulai bekerja untuk pertama kalinya di sebuah kantor besar.
' AND instr(body, '

Putri saya punya pekerjaan pertamanya.') AND instr(body, '

Apa yang dimulai Leila bulan lalu?');
UPDATE texts SET body = 'Ini cerita tentang seorang anak kecil bernama Pablo dan giginya yang goyang.
' || replace(replace(body, '

Hari ini satu gigi adik saya hilang, atau hampir hilang.', '

Sekarang cerita yang sama, diceritakan oleh kakak perempuan Pablo.
Hari ini satu gigi adik saya hilang, atau hampir hilang.'), '

Berapa umur Pablo?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Berapa umur Pablo?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '34. Gigi yang Hilang'
  AND substr(body, 1, 57) = 'Pablo berumur enam tahun, dan salah satu giginya goyang.
' AND instr(body, '

Hari ini satu gigi adik saya hilang, atau hampir hilang.') AND instr(body, '

Berapa umur Pablo?');
UPDATE texts SET body = 'Berikut ini cerita tentang Hassan, yang membantu sebuah keluarga pindah rumah.
' || replace(replace(body, '

Minggu lalu kami pindah ke apartemen baru, dan saya tidak akan pernah melupakannya.', '

Sekarang cerita yang sama, diceritakan oleh ibu dari keluarga itu.
Minggu lalu kami pindah ke apartemen baru, dan saya tidak akan pernah melupakannya.'), '

Apa pekerjaan Hassan?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa pekerjaan Hassan?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '35. Kardus Nomor Sembilan'
  AND substr(body, 1, 48) = 'Hassan bekerja memindahkan orang ke rumah baru.
' AND instr(body, '

Minggu lalu kami pindah ke apartemen baru, dan saya tidak akan pernah melupakannya.') AND instr(body, '

Apa pekerjaan Hassan?');
UPDATE texts SET body = 'Ini cerita tentang Olga dan lelaki tua yang dia lihat setiap pagi.
' || replace(replace(body, '

Sudah tiga puluh tahun saya tinggal di jalan ini.', '

Sekarang cerita yang sama, diceritakan oleh lelaki tua dengan anjing itu.
Sudah tiga puluh tahun saya tinggal di jalan ini.'), '

Siapa yang mengambil foto jalan itu?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Siapa yang mengambil foto jalan itu?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '36. Jalan yang Sama'
  AND substr(body, 1, 61) = 'Olga sering bepergian dan mengambil foto untuk pekerjaannya.
' AND instr(body, '

Sudah tiga puluh tahun saya tinggal di jalan ini.') AND instr(body, '

Siapa yang mengambil foto jalan itu?');
UPDATE texts SET body = 'Berikut ini cerita tentang Raj dan makanan yang dia bawa ke kantor.
' || replace(replace(body, '

Raj adalah pembohong paling payah di kantor kami.', '

Sekarang cerita yang sama, diceritakan oleh seorang teman kerja Raj.
Raj adalah pembohong paling payah di kantor kami.'), '

Apa yang dibawa orang-orang ke kantor pada hari Jumat?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa yang dibawa orang-orang ke kantor pada hari Jumat?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '37. Makan Siang di Kantor'
  AND substr(body, 1, 73) = 'Pada hari Jumat semua orang di kantor membawa makanan untuk makan siang.
' AND instr(body, '

Raj adalah pembohong paling payah di kantor kami.') AND instr(body, '

Apa yang dibawa orang-orang ke kantor pada hari Jumat?');
UPDATE texts SET body = 'Ini cerita tentang Emil, sebuah jaket lama, dan tiket kereta tua.
' || replace(replace(body, '

Waktu saya muda, saya ingin menjadi aktor.', '

Sekarang cerita yang sama, diceritakan oleh kakek Emil.
Waktu saya muda, saya ingin menjadi aktor.'), '

Apa yang ditemukan Emil di dalam kotak?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa yang ditemukan Emil di dalam kotak?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '38. Jaket Kakek'
  AND substr(body, 1, 72) = 'Emil menemukan jaket cokelat lama milik kakeknya di dalam sebuah kotak.
' AND instr(body, '

Waktu saya muda, saya ingin menjadi aktor.') AND instr(body, '

Apa yang ditemukan Emil di dalam kotak?');
UPDATE texts SET body = 'Berikut ini cerita tentang Lucia, Pak Silva yang sudah tua, dan burung beo hijau.
' || replace(replace(body, '

Saya sudah memelihara Coco selama lima belas tahun.', '

Sekarang cerita yang sama, diceritakan oleh Pak Silva.
Saya sudah memelihara Coco selama lima belas tahun.'), '

Siapa yang punya burung beo?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Siapa yang punya burung beo?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '39. Kata Si Burung'
  AND substr(body, 1, 68) = 'Lucia punya pekerjaan baru, yaitu merawat Pak Silva yang sudah tua.
' AND instr(body, '

Saya sudah memelihara Coco selama lima belas tahun.') AND instr(body, '

Siapa yang punya burung beo?');
UPDATE texts SET body = 'Ini cerita tentang Astrid, seorang dokter hewan, pada pagi musim dingin yang bersalju.
' || replace(replace(body, '

Saya akan bercerita tentang pagi terpanjang saya tahun ini.', '

Sekarang cerita yang sama, diceritakan oleh petani yang sapinya sakit.
Saya akan bercerita tentang pagi terpanjang saya tahun ini.'), '

Apa pekerjaan Astrid?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa pekerjaan Astrid?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '40. Salju di Jalan'
  AND substr(body, 1, 57) = 'Astrid adalah seorang dokter hewan di sebuah kota kecil.
' AND instr(body, '

Saya akan bercerita tentang pagi terpanjang saya tahun ini.') AND instr(body, '

Apa pekerjaan Astrid?');
UPDATE texts SET body = 'Ini cerita tentang Rafael, seorang pengantar makanan yang ponselnya terus mati.
' || replace(replace(body, '

Saudara lelaki saya, Rafael, ingin membeli ponsel baru minggu lalu.', '

Sekarang cerita yang sama, diceritakan oleh adik perempuan Rafael.
Saudara lelaki saya, Rafael, ingin membeli ponsel baru minggu lalu.'), '

Mengapa ponsel Rafael harus menyala sepanjang hari?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Mengapa ponsel Rafael harus menyala sepanjang hari?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '41. Perbaiki atau Beli Baru'
  AND substr(body, 1, 99) = 'Rafael mengantar makanan ke seluruh kota, jadi ponselnya adalah barang terpenting yang dia miliki.
' AND instr(body, '

Saudara lelaki saya, Rafael, ingin membeli ponsel baru minggu lalu.') AND instr(body, '

Mengapa ponsel Rafael harus menyala sepanjang hari?');
UPDATE texts SET body = 'Berikut ini cerita tentang Thu, yang ingin membeli mesin jahit yang cepat.
' || replace(replace(body, '

Saya bibinya Thu, dan saya ingin bercerita tentang perasaan saya sore itu.', '

Sekarang cerita yang sama, diceritakan oleh bibi Thu.
Saya bibinya Thu, dan saya ingin bercerita tentang perasaan saya sore itu.'), '

Mengapa jari-jari Thu sakit?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Mengapa jari-jari Thu sakit?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '42. Mesin Jahit'
  AND substr(body, 1, 90) = 'Thu bekerja di sebuah kios kecil di pasar, di mana dia memperbaiki pakaian dengan tangan.
' AND instr(body, '

Saya bibinya Thu, dan saya ingin bercerita tentang perasaan saya sore itu.') AND instr(body, '

Mengapa jari-jari Thu sakit?');
UPDATE texts SET body = 'Ini cerita tentang Noor, yang alergi kacang, dan sebuah undangan makan malam.
' || replace(replace(body, '

Anak saya, Sam, berhati baik, tetapi dia sering lupa.', '

Sekarang cerita yang sama, diceritakan oleh ibu Sam.
Anak saya, Sam, berhati baik, tetapi dia sering lupa.'), '

Noor alergi apa?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Noor alergi apa?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '43. Jangan Pakai Kacang'
  AND substr(body, 1, 59) = 'Noor sedang belajar di universitas, dan dia alergi kacang.
' AND instr(body, '

Anak saya, Sam, berhati baik, tetapi dia sering lupa.') AND instr(body, '

Noor alergi apa?');
UPDATE texts SET body = 'Cerita kita berikutnya tentang Bilal, yang tiba-tiba mulai berjalan kaki ke kantor.
' || replace(replace(body, '

Ketika dokter menyuruh saya berjalan kaki, saya tidak memberi tahu siapa pun di rumah.', '

Sekarang cerita yang sama, diceritakan oleh Bilal, sang ayah.
Ketika dokter menyuruh saya berjalan kaki, saya tidak memberi tahu siapa pun di rumah.'), '

Bagaimana Bilal pergi ke tempat kerja selama bertahun-tahun?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Bagaimana Bilal pergi ke tempat kerja selama bertahun-tahun?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '44. Mengapa Ayah Berjalan Kaki'
  AND substr(body, 1, 81) = 'Bilal seorang akuntan, dan selama bertahun-tahun dia naik mobil ke tempat kerja.
' AND instr(body, '

Ketika dokter menyuruh saya berjalan kaki, saya tidak memberi tahu siapa pun di rumah.') AND instr(body, '

Bagaimana Bilal pergi ke tempat kerja selama bertahun-tahun?');
UPDATE texts SET body = 'Cerita ini tentang Irina dan Koji, yang berbagi meja tetapi belum pernah bertemu.
' || replace(replace(body, '

Saya Koji, dan saya akan menceritakan hal ini dari sudut pandang saya.', '

Sekarang cerita yang sama, diceritakan oleh Koji.
Saya Koji, dan saya akan menceritakan hal ini dari sudut pandang saya.'), '

Mengapa Irina menulis pesan pertama?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Mengapa Irina menulis pesan pertama?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '45. Meja Bersama'
  AND substr(body, 1, 94) = 'Irina dan Koji memakai meja yang sama di sebuah kantor, walaupun mereka belum pernah bertemu.
' AND instr(body, '

Saya Koji, dan saya akan menceritakan hal ini dari sudut pandang saya.') AND instr(body, '

Mengapa Irina menulis pesan pertama?');
UPDATE texts SET body = 'Berikut ini cerita tentang Mateo, yang menemukan piano gratis untuk anak perempuannya.
' || replace(replace(body, '

Ayah saya berkata bahwa piano itu barang gratis paling mahal dalam hidupnya.', '

Sekarang cerita yang sama, diceritakan oleh anak perempuan Mateo.
Ayah saya berkata bahwa piano itu barang gratis paling mahal dalam hidupnya.'), '

Mengapa anak perempuan Mateo mendapat piano?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Mengapa anak perempuan Mateo mendapat piano?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '46. Piano Gratis'
  AND substr(body, 1, 74) = 'Mateo seorang montir, dan anak perempuannya sudah lama ingin punya piano.
' AND instr(body, '

Ayah saya berkata bahwa piano itu barang gratis paling mahal dalam hidupnya.') AND instr(body, '

Mengapa anak perempuan Mateo mendapat piano?');
UPDATE texts SET body = 'Ini cerita tentang Aisha, yang bersekolah lagi pada usia lima puluh tahun.
' || replace(replace(body, '

Saya sudah lebih dari tiga puluh tahun tidak belajar ketika saya masuk ke ruang kelas itu.', '

Sekarang cerita yang sama, diceritakan oleh Aisha.
Saya sudah lebih dari tiga puluh tahun tidak belajar ketika saya masuk ke ruang kelas itu.'), '

Mengapa Aisha belum pernah mengikuti ujian akhir?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Mengapa Aisha belum pernah mengikuti ujian akhir?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '47. Sekolah Malam'
  AND substr(body, 1, 104) = 'Aisha berumur lima puluh tahun, dia punya seorang cucu, dan dia sudah memutuskan untuk bersekolah lagi.
' AND instr(body, '

Saya sudah lebih dari tiga puluh tahun tidak belajar ketika saya masuk ke ruang kelas itu.') AND instr(body, '

Mengapa Aisha belum pernah mengikuti ujian akhir?');
UPDATE texts SET body = 'Cerita kali ini tentang dua tetangga, Ana dan Viktor, dan sebatang pohon plum.
' || replace(replace(body, '

Saya tinggal di sebelah rumah mereka, dan saya sudah memperhatikan Ana dan Viktor selama banyak musim panas.', '

Sekarang cerita yang sama, diceritakan oleh seorang tetangga lain.
Saya tinggal di sebelah rumah mereka, dan saya sudah memperhatikan Ana dan Viktor selama banyak musim panas.'), '

Di mana pohon plum itu tumbuh?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana pohon plum itu tumbuh?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '48. Pohon Buah'
  AND substr(body, 1, 74) = 'Ana dan Viktor bertetangga, dan ada tembok rendah di antara kebun mereka.
' AND instr(body, '

Saya tinggal di sebelah rumah mereka, dan saya sudah memperhatikan Ana dan Viktor selama banyak musim panas.') AND instr(body, '

Di mana pohon plum itu tumbuh?');
UPDATE texts SET body = 'Ini cerita tentang Joy, seorang kasir teliti yang membuat kesalahan.
' || replace(replace(body, '

Saya sering bepergian untuk bekerja, dan saya jarang memeriksa uang kembalian.', '

Sekarang cerita yang sama, diceritakan oleh pelanggan itu.
Saya sering bepergian untuk bekerja, dan saya jarang memeriksa uang kembalian.'), '

Di mana Joy bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Joy bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '49. Kembalian Terlalu Banyak'
  AND substr(body, 1, 79) = 'Joy adalah kasir di sebuah toko kecil di dekat bandara, dan dia sangat teliti.
' AND instr(body, '

Saya sering bepergian untuk bekerja, dan saya jarang memeriksa uang kembalian.') AND instr(body, '

Di mana Joy bekerja?');
UPDATE texts SET body = 'Berikut ini cerita tentang Minh, yang ingin seminggu tanpa layar.
' || replace(replace(body, '

Keluarga kami masih membicarakan minggu ketika Ayah membuat aturannya.', '

Sekarang cerita yang sama, diceritakan oleh anak perempuan Minh.
Keluarga kami masih membicarakan minggu ketika Ayah membuat aturannya.'), '

Mengapa Minh membuat aturan baru?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Mengapa Minh membuat aturan baru?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '50. Seminggu Tanpa Layar'
  AND substr(body, 1, 87) = 'Minh berpikir bahwa keluarganya menghabiskan terlalu banyak waktu untuk melihat layar.
' AND instr(body, '

Keluarga kami masih membicarakan minggu ketika Ayah membuat aturannya.') AND instr(body, '

Mengapa Minh membuat aturan baru?');
UPDATE texts SET body = 'Cerita ini tentang Karim, yang sepupunya, Samira, datang menginap dua hari.
' || replace(replace(body, '

Saya hanya ingin menginap dua hari, karena saya tidak ingin merepotkan.', '

Sekarang cerita yang sama, diceritakan oleh Samira, sepupu Karim.
Saya hanya ingin menginap dua hari, karena saya tidak ingin merepotkan.'), '

Mengapa Samira menelepon Karim?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Mengapa Samira menelepon Karim?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '51. Sepupu yang Menetap'
  AND substr(body, 1, 97) = 'Karim bekerja sebagai tukang roti sif malam di Prancis, jadi dia biasanya tidur pada siang hari.
' AND instr(body, '

Saya hanya ingin menginap dua hari, karena saya tidak ingin merepotkan.') AND instr(body, '

Mengapa Samira menelepon Karim?');
UPDATE texts SET body = 'Ini cerita tentang Mina dan Jun, kakak beradik yang berbagi satu kamar.
' || replace(replace(body, '

Kakak saya pikir dia manajer segalanya, jadi dia membuat garis.', '

Sekarang cerita yang sama, diceritakan oleh Jun, adik lelaki Mina.
Kakak saya pikir dia manajer segalanya, jadi dia membuat garis.'), '

Di mana Mina dan Jun tinggal?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Mina dan Jun tinggal?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '52. Satu Kamar untuk Berdua'
  AND substr(body, 1, 95) = 'Mina dan adik lelakinya, Jun, adalah dua anak di Korea Selatan, dan mereka berbagi satu kamar.
' AND instr(body, '

Kakak saya pikir dia manajer segalanya, jadi dia membuat garis.') AND instr(body, '

Di mana Mina dan Jun tinggal?');
UPDATE texts SET body = 'Berikut ini cerita tentang Dokter Mensah, yang ingin beristirahat pada hari liburnya.
' || replace(replace(body, '

Saya tidak ingin mengganggu dokter itu, karena semua orang tahu bahwa hari Senin adalah hari libur khususnya.', '

Sekarang cerita yang sama, diceritakan oleh ayah bayi itu.
Saya tidak ingin mengganggu dokter itu, karena semua orang tahu bahwa hari Senin adalah hari libur khususnya.'), '

Mengapa Dokter Mensah duduk di bawah pohon?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Mengapa Dokter Mensah duduk di bawah pohon?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '53. Hari Libur Dokter'
  AND substr(body, 1, 105) = 'Dokter Mensah adalah dokter yang sangat berdedikasi di sebuah desa di Ghana, dan hari ini hari liburnya.
' AND instr(body, '

Saya tidak ingin mengganggu dokter itu, karena semua orang tahu bahwa hari Senin adalah hari libur khususnya.') AND instr(body, '

Mengapa Dokter Mensah duduk di bawah pohon?');
UPDATE texts SET body = 'Ini cerita tentang Ruth, yang sangat bosan di sebuah rapat panjang.
' || replace(replace(body, '

Saya sudah bekerja dengan baik di perusahaan itu selama bertahun-tahun, dan saya belum pernah salah kirim pesan sebelumnya.', '

Sekarang cerita yang sama, diceritakan oleh Ruth.
Saya sudah bekerja dengan baik di perusahaan itu selama bertahun-tahun, dan saya belum pernah salah kirim pesan sebelumnya.'), '

Di mana Ruth bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Ruth bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '54. Terkirim ke Atasan'
  AND substr(body, 1, 85) = 'Ruth seorang resepsionis di sebuah perusahaan di Australia yang menjual kursi taman.
' AND instr(body, '

Saya sudah bekerja dengan baik di perusahaan itu selama bertahun-tahun, dan saya belum pernah salah kirim pesan sebelumnya.') AND instr(body, '

Di mana Ruth bekerja?');
UPDATE texts SET body = 'Cerita kita berikutnya tentang Pelatih André dan tim sepak bola anak-anaknya.
' || replace(replace(body, '

Saya Amina, dan saya belum melupakan satu pun gol yang dicetak tim lawan.', '

Sekarang cerita yang sama, diceritakan oleh Amina, pemain yang paling bagus.
Saya Amina, dan saya belum melupakan satu pun gol yang dicetak tim lawan.'), '

Apa yang dilakukan André di Kamerun?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa yang dilakukan André di Kamerun?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '55. Foto Tim'
  AND substr(body, 1, 72) = 'André melatih tim sepak bola anak-anak di sebuah kota kecil di Kamerun.
' AND instr(body, '

Saya Amina, dan saya belum melupakan satu pun gol yang dicetak tim lawan.') AND instr(body, '

Apa yang dilakukan André di Kamerun?');
UPDATE texts SET body = 'Cerita ini tentang Dmitri, seorang guru yang terlantar di bandara berkabut.
' || replace(replace(body, '

Saya punya rapat yang sangat penting di kota, dan saya sudah merencanakan setiap menit.', '

Sekarang cerita yang sama, diceritakan oleh pengusaha itu.
Saya punya rapat yang sangat penting di kota, dan saya sudah merencanakan setiap menit.'), '

Mengapa tidak ada penerbangan yang bisa berangkat dari bandara?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Mengapa tidak ada penerbangan yang bisa berangkat dari bandara?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '56. Kabut di Bandara'
  AND substr(body, 1, 113) = 'Dmitri seorang guru di Georgia, dan dia mau terbang ke sebuah kota besar untuk mengunjungi saudara perempuannya.
' AND instr(body, '

Saya punya rapat yang sangat penting di kota, dan saya sudah merencanakan setiap menit.') AND instr(body, '

Mengapa tidak ada penerbangan yang bisa berangkat dari bandara?');
UPDATE texts SET body = 'Berikut ini cerita tentang Carmen, yang ingin memasak sup neneknya.
' || replace(replace(body, '

Anak perempuan saya sangat pandai soal mesin, tetapi sup bukan mesin.', '

Sekarang cerita yang sama, diceritakan oleh ibu Carmen.
Anak perempuan saya sangat pandai soal mesin, tetapi sup bukan mesin.'), '

Apa pekerjaan Carmen?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa pekerjaan Carmen?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '57. Bahan yang Kurang'
  AND substr(body, 1, 84) = 'Carmen memperbaiki bus kota di Spanyol, dan dia bisa memperbaiki hampir segala hal.
' AND instr(body, '

Anak perempuan saya sangat pandai soal mesin, tetapi sup bukan mesin.') AND instr(body, '

Apa pekerjaan Carmen?');
UPDATE texts SET body = 'Ini cerita tentang Tunde, yang harus berpidato untuk seorang teman.
' || replace(replace(body, '

Saya Emeka, dan saya tidak suka pidato, apalagi kalau pidatonya tentang saya.', '

Sekarang cerita yang sama, diceritakan oleh Emeka, teman Tunde.
Saya Emeka, dan saya tidak suka pidato, apalagi kalau pidatonya tentang saya.'), '

Di mana Tunde bekerja?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Di mana Tunde bekerja?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '58. Tiga Menit'
  AND substr(body, 1, 106) = 'Tunde bekerja di sebuah gudang besar di Nigeria, di mana dia mengangkat kardus dan memuat mobil dan truk.
' AND instr(body, '

Saya Emeka, dan saya tidak suka pidato, apalagi kalau pidatonya tentang saya.') AND instr(body, '

Di mana Tunde bekerja?');
UPDATE texts SET body = 'Ini cerita tentang Zofia, yang berumur delapan puluh tahun, dan tetangga barunya, Sami.
' || replace(replace(body, '

Saya belum banyak bisa berbahasa Inggris ketika saya datang, dan saya terlalu malu untuk meminta apa pun.', '

Sekarang cerita yang sama, diceritakan oleh Sami, tetangga baru itu.
Saya belum banyak bisa berbahasa Inggris ketika saya datang, dan saya terlalu malu untuk meminta apa pun.'), '

Berapa umur Zofia?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Berapa umur Zofia?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '59. Kata-Kata di Balik Pagar'
  AND substr(body, 1, 66) = 'Zofia berumur delapan puluh tahun, tetapi dia masih sangat sibuk.
' AND instr(body, '

Saya belum banyak bisa berbahasa Inggris ketika saya datang, dan saya terlalu malu untuk meminta apa pun.') AND instr(body, '

Berapa umur Zofia?');
UPDATE texts SET body = 'Cerita ini tentang Yara, pustakawan yang perpustakaan kecilnya mungkin akan ditutup.
' || replace(replace(body, '

Saya datang ke pertemuan itu dengan angka-angka tentang biaya dan permintaan, karena pemerintah kota meminta saya menghemat uang.', '

Sekarang cerita yang sama, diceritakan oleh lelaki dari pemerintah kota itu.
Saya datang ke pertemuan itu dengan angka-angka tentang biaya dan permintaan, karena pemerintah kota meminta saya menghemat uang.'), '

Apa pekerjaan Yara?', '

Sekarang beberapa pertanyaan tentang cerita tadi. Anda bisa menjawab, atau cukup mendengarkan.
Apa pekerjaan Yara?')
  WHERE owner_id IS NULL AND lang = 'id' AND category = 'Everyday Stories' AND title = '60. Perpustakaan Kecil'
  AND substr(body, 1, 113) = 'Yara adalah pustakawan di Yordania, dan dia sudah bekerja di perpustakaan kecil yang sama selama bertahun-tahun.
' AND instr(body, '

Saya datang ke pertemuan itu dengan angka-angka tentang biaya dan permintaan, karena pemerintah kota meminta saya menghemat uang.') AND instr(body, '

Apa pekerjaan Yara?');
