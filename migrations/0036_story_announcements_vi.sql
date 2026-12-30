-- Everyday Stories, vi: every part now says what comes: what the story is about, who tells it again, the questions.
-- Only stories that still begin their parts as published are changed; one that a school has edited stays as it is.
UPDATE texts SET body = 'Đây là câu chuyện về cô Lena và một cậu bé có chiếc xe đạp cũ màu đỏ.
' || replace(replace(body, '

Tôi có chiếc xe đạp cũ của ông tôi.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của Leo.
Tôi có chiếc xe đạp cũ của ông tôi.'), '

Cô Lena có một nhà hàng phải không?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Cô Lena có một nhà hàng phải không?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '1. Chiếc xe đạp cũ màu đỏ'
  AND substr(body, 1, 36) = 'Cô Lena có một cửa hàng xe đạp nhỏ.
' AND instr(body, '

Tôi có chiếc xe đạp cũ của ông tôi.') AND instr(body, '

Cô Lena có một nhà hàng phải không?');
UPDATE texts SET body = 'Câu chuyện này kể về anh Omar, người lái xe buýt ở một thành phố lớn.
' || replace(replace(body, '

Hôm nay là ngày đầu tiên tôi làm công việc mới.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của người đàn ông mặc bộ vest mới.
Hôm nay là ngày đầu tiên tôi làm công việc mới.'), '

Anh Omar lái ô tô hay xe buýt?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Anh Omar lái ô tô hay xe buýt?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '2. Hộp cơm trên xe buýt'
  AND substr(body, 1, 42) = 'Anh Omar lái xe buýt ở một thành phố lớn.
' AND instr(body, '

Hôm nay là ngày đầu tiên tôi làm công việc mới.') AND instr(body, '

Anh Omar lái ô tô hay xe buýt?');
UPDATE texts SET body = 'Đây là câu chuyện về chị Mei, một y tá nghe thấy tiếng đàn ban đêm.
' || replace(replace(body, '

Tôi thích đàn piano, nhưng có một đoạn trong bài của tôi rất khó.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của cô bé Nora.
Tôi thích đàn piano, nhưng có một đoạn trong bài của tôi rất khó.'), '

Chị Mei là giáo viên hay y tá?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Chị Mei là giáo viên hay y tá?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '3. Tiếng nhạc ban đêm'
  AND substr(body, 1, 54) = 'Chị Mei là y tá, và chị bắt đầu làm việc từ sáng sớm.
' AND instr(body, '

Tôi thích đàn piano, nhưng có một đoạn trong bài của tôi rất khó.') AND instr(body, '

Chị Mei là giáo viên hay y tá?');
UPDATE texts SET body = 'Câu chuyện này kể về anh Diego và con gái Luz nấu súp cho mẹ.
' || replace(replace(body, '

Mẹ tôi bị ốm, và bố tôi muốn nấu ăn cho mẹ.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của cô bé Luz.
Mẹ tôi bị ốm, và bố tôi muốn nấu ăn cho mẹ.'), '

Hôm nay mẹ khỏe hay ốm?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Hôm nay mẹ khỏe hay ốm?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '4. Nhiều muối quá'
  AND substr(body, 1, 18) = 'Hôm nay mẹ bị ốm.
' AND instr(body, '

Mẹ tôi bị ốm, và bố tôi muốn nấu ăn cho mẹ.') AND instr(body, '

Hôm nay mẹ khỏe hay ốm?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về bà Grace, chiếc điện thoại mới và cháu trai Daniel.
' || replace(replace(body, '

Tôi là sinh viên, và Chủ nhật nào tôi cũng gọi cho bà lúc bảy giờ.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của Daniel.
Tôi là sinh viên, và Chủ nhật nào tôi cũng gọi cho bà lúc bảy giờ.'), '

Daniel học ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Daniel học ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '5. Điện thoại mới của bà'
  AND substr(body, 1, 23) = 'Bà Grace sống ở Kenya.
' AND instr(body, '

Tôi là sinh viên, và Chủ nhật nào tôi cũng gọi cho bà lúc bảy giờ.') AND instr(body, '

Daniel học ở đâu?');
UPDATE texts SET body = 'Đây là câu chuyện về cậu bé Yusuf và quyển sách thư viện của cậu.
' || replace(replace(body, '

Con trai tôi, Yusuf, thích đọc sách, nhưng cháu không thích dọn dẹp.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của mẹ của Yusuf.
Con trai tôi, Yusuf, thích đọc sách, nhưng cháu không thích dọn dẹp.'), '

Yusuf mấy tuổi?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Yusuf mấy tuổi?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '6. Quyển sách dưới gầm giường'
  AND substr(body, 1, 59) = 'Yusuf chín tuổi, và cậu có một quyển sách mượn ở thư viện.
' AND instr(body, '

Con trai tôi, Yusuf, thích đọc sách, nhưng cháu không thích dọn dẹp.') AND instr(body, '

Yusuf mấy tuổi?');
UPDATE texts SET body = 'Câu chuyện này kể về chị Hana, người bán ô ở chợ.
' || replace(replace(body, '

Tôi bán đồ trang sức ở chợ, ngay cạnh chị Hana.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của chị bán trang sức ngay cạnh chị Hana.
Tôi bán đồ trang sức ở chợ, ngay cạnh chị Hana.'), '

Chị Hana bán gì ở chợ?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Chị Hana bán gì ở chợ?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '7. Ô dưới nắng'
  AND substr(body, 1, 22) = 'Chị Hana bán ô ở chợ.
' AND instr(body, '

Tôi bán đồ trang sức ở chợ, ngay cạnh chị Hana.') AND instr(body, '

Chị Hana bán gì ở chợ?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về anh Peter, người làm ca đêm ở một khách sạn nhỏ.
' || replace(replace(body, '

Tôi đang đi nghỉ, và máy bay của tôi đến rất muộn.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của ông khách ở khách sạn.
Tôi đang đi nghỉ, và máy bay của tôi đến rất muộn.'), '

Anh Peter làm ca đêm ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Anh Peter làm ca đêm ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '8. Phòng mười hai'
  AND substr(body, 1, 58) = 'Anh Peter làm ca đêm ở quầy lễ tân của một khách sạn nhỏ.
' AND instr(body, '

Tôi đang đi nghỉ, và máy bay của tôi đến rất muộn.') AND instr(body, '

Anh Peter làm ca đêm ở đâu?');
UPDATE texts SET body = 'Đây là câu chuyện về chị Anika và cái cây màu xanh lá cạnh bàn làm việc.
' || replace(replace(body, '

Bàn làm việc của tôi ở cạnh bàn của chị Anika.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của một anh đồng nghiệp của chị Anika.
Bàn làm việc của tôi ở cạnh bàn của chị Anika.'), '

Chị Anika làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Chị Anika làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '9. Cái cây màu xanh lá'
  AND substr(body, 1, 61) = 'Chị Anika làm việc với những con số cả ngày ở một văn phòng.
' AND instr(body, '

Bàn làm việc của tôi ở cạnh bàn của chị Anika.') AND instr(body, '

Chị Anika làm việc ở đâu?');
UPDATE texts SET body = 'Câu chuyện này kể về anh Tariq, một người to khỏe phải đi nha sĩ.
' || replace(replace(body, '

Hôm nay tôi đi nha sĩ với bố.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của cô bé ngồi cạnh anh Tariq.
Hôm nay tôi đi nha sĩ với bố.'), '

Anh Tariq làm nghề gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Anh Tariq làm nghề gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '10. Người dũng cảm'
  AND substr(body, 1, 48) = 'Anh Tariq làm nghề xây nhà, và anh rất to khỏe.
' AND instr(body, '

Hôm nay tôi đi nha sĩ với bố.') AND instr(body, '

Anh Tariq làm nghề gì?');
UPDATE texts SET body = 'Đây là câu chuyện về chị Elena, một thợ làm bánh gặp vấn đề lớn.
' || replace(replace(body, '

Ban đêm con tôi không ngủ nhiều.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của chị Pappas, hàng xóm của chị Elena.
Ban đêm con tôi không ngủ nhiều.'), '

Chị Elena làm nghề gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Chị Elena làm nghề gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '11. Bánh mì lúc sáu giờ'
  AND substr(body, 1, 47) = 'Chị Elena là thợ làm bánh ở một thành phố nhỏ.
' AND instr(body, '

Ban đêm con tôi không ngủ nhiều.') AND instr(body, '

Chị Elena làm nghề gì?');
UPDATE texts SET body = 'Câu chuyện này kể về ông Nils, một thủy thủ già rất thích câu cá.
' || replace(replace(body, '

Ông tôi thích mua đồ điện tử.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của Liv, cháu gái ông Nils.
Ông tôi thích mua đồ điện tử.'), '

Ông Nils rất thích làm gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Ông Nils rất thích làm gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '12. Con cá to'
  AND substr(body, 1, 69) = 'Ông Nils là một thủy thủ già, và bây giờ ông có rất nhiều thời gian.
' AND instr(body, '

Ông tôi thích mua đồ điện tử.') AND instr(body, '

Ông Nils rất thích làm gì?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về cô Amara và ngày đầu tiên đi làm ở nhà hàng mới.
' || replace(replace(body, '

Tuần nào tôi cũng ăn trưa ở đây, và lúc nào tôi cũng gọi cùng một món rau trộn.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của người đàn ông ở bàn số năm.
Tuần nào tôi cũng ăn trưa ở đây, và lúc nào tôi cũng gọi cùng một món rau trộn.'), '

Cô Amara làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Cô Amara làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '13. Bàn số năm'
  AND substr(body, 1, 58) = 'Hôm nay là ngày đầu tiên cô Amara làm ở một nhà hàng mới.
' AND instr(body, '

Tuần nào tôi cũng ăn trưa ở đây, và lúc nào tôi cũng gọi cùng một món rau trộn.') AND instr(body, '

Cô Amara làm việc ở đâu?');
UPDATE texts SET body = 'Đây là câu chuyện về anh Luca, người đi giao một gói hàng ở vùng đồi.
' || replace(replace(body, '

Ngày nào tôi cũng đạp xe lên xuống con đường này.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của cô bé đi xe đạp.
Ngày nào tôi cũng đạp xe lên xuống con đường này.'), '

Anh Luca làm nghề gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Anh Luca làm nghề gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '14. Tấm bản đồ giấy'
  AND substr(body, 1, 70) = 'Anh Luca lái một chiếc xe tải nhỏ, và anh đi giao hàng cho mọi người.
' AND instr(body, '

Ngày nào tôi cũng đạp xe lên xuống con đường này.') AND instr(body, '

Anh Luca làm nghề gì?');
UPDATE texts SET body = 'Câu chuyện này kể về cô sinh viên Ines và cái túi rất nặng của cô.
' || replace(replace(body, '

Tôi rất thích tập thể dục.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của Marco.
Tôi rất thích tập thể dục.'), '

Ines đang chuyển đến đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Ines đang chuyển đến đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '15. Cái túi nặng'
  AND substr(body, 1, 57) = 'Ines là sinh viên, và cô đang chuyển đến một căn hộ mới.
' AND instr(body, '

Tôi rất thích tập thể dục.') AND instr(body, '

Ines đang chuyển đến đâu?');
UPDATE texts SET body = 'Đây là câu chuyện về anh Kofi và chỗ ngồi của anh trên tàu.
' || replace(replace(body, '

Tôi đang về nhà thăm gia đình.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của người phụ nữ ngồi ở ghế đó.
Tôi đang về nhà thăm gia đình.'), '

Hôm nay anh Kofi phải có mặt ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Hôm nay anh Kofi phải có mặt ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '16. Một ghế, hai vé'
  AND substr(body, 1, 61) = 'Anh Kofi bán điện thoại, và hôm nay anh có một cuộc họp lớn.
' AND instr(body, '

Tôi đang về nhà thăm gia đình.') AND instr(body, '

Hôm nay anh Kofi phải có mặt ở đâu?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về chị Rosa và bài tập toán của con gái chị.
' || replace(replace(body, '

Mẹ tôi muốn giúp tôi, nhưng mẹ cứ bực mình.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của Lupe, con gái chị Rosa.
Mẹ tôi muốn giúp tôi, nhưng mẹ cứ bực mình.'), '

Chị Rosa làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Chị Rosa làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '17. Toán ở bàn bếp'
  AND substr(body, 1, 55) = 'Chị Rosa làm việc ở một nhà máy làm bàn phím máy tính.
' AND instr(body, '

Mẹ tôi muốn giúp tôi, nhưng mẹ cứ bực mình.') AND instr(body, '

Chị Rosa làm việc ở đâu?');
UPDATE texts SET body = 'Câu chuyện này kể về anh Ivan, người có quá nhiều cà chua.
' || replace(replace(body, '

Tôi quý anh hàng xóm Ivan, nhưng tôi không thể ăn thêm cà chua nữa.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của một chị hàng xóm của anh Ivan.
Tôi quý anh hàng xóm Ivan, nhưng tôi không thể ăn thêm cà chua nữa.'), '

Anh Ivan có gì sau nhà?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Anh Ivan có gì sau nhà?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '18. Nhiều cà chua quá'
  AND substr(body, 1, 38) = 'Anh Ivan có một khu vườn nhỏ sau nhà.
' AND instr(body, '

Tôi quý anh hàng xóm Ivan, nhưng tôi không thể ăn thêm cà chua nữa.') AND instr(body, '

Anh Ivan có gì sau nhà?');
UPDATE texts SET body = 'Đây là câu chuyện về anh Farid, chị Mona và cái cửa sổ ở văn phòng.
' || replace(replace(body, '

Tôi làm việc gần anh Farid và chị Mona, và tôi có một vấn đề.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của một người làm cùng văn phòng với họ.
Tôi làm việc gần anh Farid và chị Mona, và tôi có một vấn đề.'), '

Anh Farid và chị Mona làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Anh Farid và chị Mona làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '19. Mở hay đóng'
  AND substr(body, 1, 53) = 'Anh Farid và chị Mona làm việc ở cùng một văn phòng.
' AND instr(body, '

Tôi làm việc gần anh Farid và chị Mona, và tôi có một vấn đề.') AND instr(body, '

Anh Farid và chị Mona làm việc ở đâu?');
UPDATE texts SET body = 'Câu chuyện này kể về ông Arthur, người không tìm thấy kính của mình.
' || replace(replace(body, '

Ngày nào chồng tôi cũng làm mất kính.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của bà June, vợ ông Arthur.
Ngày nào chồng tôi cũng làm mất kính.'), '

Ông Arthur bao nhiêu tuổi?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Ông Arthur bao nhiêu tuổi?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '20. Cái kính của ông Arthur'
  AND substr(body, 1, 63) = 'Ông Arthur bảy mươi lăm tuổi, và bây giờ ông không đi làm nữa.
' AND instr(body, '

Ngày nào chồng tôi cũng làm mất kính.') AND instr(body, '

Ông Arthur bao nhiêu tuổi?');
UPDATE texts SET body = 'Đây là câu chuyện về chị Nadia, một cái bánh sinh nhật và người bạn ở chỗ làm.
' || replace(replace(body, '

Bạn tôi, Nadia, nhớ sinh nhật của mọi người trong văn phòng.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của chị Maya, bạn của chị Nadia.
Bạn tôi, Nadia, nhớ sinh nhật của mọi người trong văn phòng.'), '

Chị Nadia đã làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Chị Nadia đã làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '21. Sớm một ngày'
  AND substr(body, 1, 64) = 'Chị Nadia từng làm việc cho một nha sĩ ở một văn phòng bận rộn.
' AND instr(body, '

Bạn tôi, Nadia, nhớ sinh nhật của mọi người trong văn phòng.') AND instr(body, '

Chị Nadia đã làm việc ở đâu?');
UPDATE texts SET body = 'Câu chuyện này kể về thầy Samuel, một giáo viên mới, và buổi sáng đầu tiên của thầy ở trường.
' || replace(replace(body, '

Chúng tôi muốn trêu thầy giáo mới.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của Mary, một nữ sinh trong lớp.
Chúng tôi muốn trêu thầy giáo mới.'), '

Thầy Samuel là ai?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Thầy Samuel là ai?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '22. Thầy giáo mới'
  AND substr(body, 1, 76) = 'Thầy Samuel là giáo viên khoa học mới ở một trường học nhỏ trong thành phố.
' AND instr(body, '

Chúng tôi muốn trêu thầy giáo mới.') AND instr(body, '

Thầy Samuel là ai?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về chị Marta, người tìm thấy một lá thư cũ dưới gầm giường.
' || replace(replace(body, '

Chị gái tôi hồi trước tối nào cũng viết truyện.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của người em của chị Marta.
Chị gái tôi hồi trước tối nào cũng viết truyện.'), '

Chị Marta đã làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Chị Marta đã làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '23. Lá thư gửi chính mình'
  AND substr(body, 1, 59) = 'Chị Marta đã làm việc ở văn phòng của một công ty xe buýt.
' AND instr(body, '

Chị gái tôi hồi trước tối nào cũng viết truyện.') AND instr(body, '

Chị Marta đã làm việc ở đâu?');
UPDATE texts SET body = 'Đây là câu chuyện về anh Ali, một tài xế taxi, và chuyến đi đến một bữa tiệc.
' || replace(replace(body, '

Con trai tôi không bao giờ đến muộn, nên tôi lo.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của mẹ của anh Ali.
Con trai tôi không bao giờ đến muộn, nên tôi lo.'), '

Ai sẽ có mặt ở bữa tiệc?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Ai sẽ có mặt ở bữa tiệc?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '24. Cái lốp xẹp'
  AND substr(body, 1, 70) = 'Anh Ali lái taxi trong thành phố, nhưng hôm nay là ngày nghỉ của anh.
' AND instr(body, '

Con trai tôi không bao giờ đến muộn, nên tôi lo.') AND instr(body, '

Ai sẽ có mặt ở bữa tiệc?');
UPDATE texts SET body = 'Câu chuyện này kể về chị Priya, người muốn học bơi.
' || replace(replace(body, '

Tôi mười hai tuổi, và tôi dạy bơi cùng dì của tôi.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của cô huấn luyện viên mười hai tuổi của chị Priya.
Tôi mười hai tuổi, và tôi dạy bơi cùng dì của tôi.'), '

Chị Priya đã làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Chị Priya đã làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '25. Xuống nước'
  AND substr(body, 1, 69) = 'Chị Priya quản lý một cửa hàng quần áo nhỏ ở một thành phố đông đúc.
' AND instr(body, '

Tôi mười hai tuổi, và tôi dạy bơi cùng dì của tôi.') AND instr(body, '

Chị Priya đã làm việc ở đâu?');
UPDATE texts SET body = 'Đây là câu chuyện về anh Jonas và cái máy giặt bị hỏng của anh.
' || replace(replace(body, '

Anh trai tôi thường có ý hay, nhưng cuối tuần trước thì không.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của em gái của anh Jonas.
Anh trai tôi thường có ý hay, nhưng cuối tuần trước thì không.'), '

Cái gì ngừng chạy vào một ngày thứ Bảy?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Cái gì ngừng chạy vào một ngày thứ Bảy?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '26. Cái máy giặt'
  AND substr(body, 1, 83) = 'Một ngày thứ Bảy, máy giặt của anh Jonas ngừng chạy khi còn đầy quần áo bên trong.
' AND instr(body, '

Anh trai tôi thường có ý hay, nhưng cuối tuần trước thì không.') AND instr(body, '

Cái gì ngừng chạy vào một ngày thứ Bảy?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về anh Chen, một bảo vệ ca đêm nghe thấy tiếng động lạ.
' || replace(replace(body, '

Tôi dậy sớm và thấy ngoài sân có một cái giường trống.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của bác nông dân nhà bên cạnh.
Tôi dậy sớm và thấy ngoài sân có một cái giường trống.'), '

Anh Chen đã làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Anh Chen đã làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '27. Tiếng động ban đêm'
  AND substr(body, 1, 60) = 'Anh Chen đã làm bảo vệ ca đêm ở một cửa hàng thực phẩm lớn.
' AND instr(body, '

Tôi dậy sớm và thấy ngoài sân có một cái giường trống.') AND instr(body, '

Anh Chen đã làm việc ở đâu?');
UPDATE texts SET body = 'Câu chuyện này kể về chị Fatima, các con của chị và một cái hộp trước cửa.
' || replace(replace(body, '

Bà hàng xóm về muộn, và chúng tôi mang cái hộp sang cho bà.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của một cậu con trai của chị Fatima.
Bà hàng xóm về muộn, và chúng tôi mang cái hộp sang cho bà.'), '

Chị Fatima sống với ai?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Chị Fatima sống với ai?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '28. Cái hộp biết nói'
  AND substr(body, 1, 62) = 'Chị Fatima sống với hai cậu con trai và cô con gái út còn bé.
' AND instr(body, '

Bà hàng xóm về muộn, và chúng tôi mang cái hộp sang cho bà.') AND instr(body, '

Chị Fatima sống với ai?');
UPDATE texts SET body = 'Đây là câu chuyện về ông Walter, người muốn tham gia cuộc chạy của thành phố.
' || replace(replace(body, '

Chồng tôi không bao giờ nghe lời tôi hay lời bác sĩ.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của vợ ông Walter.
Chồng tôi không bao giờ nghe lời tôi hay lời bác sĩ.'), '

Ông Walter là ai?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Ông Walter là ai?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '29. Về chót'
  AND substr(body, 1, 70) = 'Ông Walter là một người đưa thư đã nghỉ hưu, và ông sáu mươi ba tuổi.
' AND instr(body, '

Chồng tôi không bao giờ nghe lời tôi hay lời bác sĩ.') AND instr(body, '

Ông Walter là ai?');
UPDATE texts SET body = 'Câu chuyện này kể về chị Sofia và cái ghế cũ màu xanh lá của bố chị.
' || replace(replace(body, '

Tôi là một người chuyên mua bán đồ cũ.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của người phụ nữ đã mua cái ghế.
Tôi là một người chuyên mua bán đồ cũ.'), '

Chị Sofia làm nghề gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Chị Sofia làm nghề gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '30. Cái ghế màu xanh lá'
  AND substr(body, 1, 69) = 'Chị Sofia làm nghề cắt tóc ở một tiệm nhỏ trên một con phố đông đúc.
' AND instr(body, '

Tôi là một người chuyên mua bán đồ cũ.') AND instr(body, '

Chị Sofia làm nghề gì?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về Kwame, một người nông dân đang chờ mưa.
' || replace(replace(body, '

Cháu trai tôi rất mê cái đài của nó.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của bà của Kwame.
Cháu trai tôi rất mê cái đài của nó.'), '

Hôm thứ Hai, đài nói gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Hôm thứ Hai, đài nói gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '31. Ngày mai trời mưa'
  AND substr(body, 1, 54) = 'Kwame có một trang trại nhỏ và một bao hạt giống lớn.
' AND instr(body, '

Cháu trai tôi rất mê cái đài của nó.') AND instr(body, '

Hôm thứ Hai, đài nói gì?');
UPDATE texts SET body = 'Đây là câu chuyện về cô Dina và một người đàn ông rất mệt đến nhà thuốc.
' || replace(replace(body, '

Tôi sẽ không quên tuần trước.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của người đàn ông bị ho.
Tôi sẽ không quên tuần trước.'), '

Ai làm việc ở nhà thuốc?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Ai làm việc ở nhà thuốc?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '32. Đọc nhãn thuốc'
  AND substr(body, 1, 35) = 'Dina làm việc ở một nhà thuốc nhỏ.
' AND instr(body, '

Tôi sẽ không quên tuần trước.') AND instr(body, '

Ai làm việc ở nhà thuốc?');
UPDATE texts SET body = 'Câu chuyện này kể về Leila, công việc đầu tiên và tháng lương đầu tiên của cô.
' || replace(replace(body, '

Con gái tôi đã có công việc đầu tiên.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của bố của Leila.
Con gái tôi đã có công việc đầu tiên.'), '

Tháng trước Leila bắt đầu làm gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tháng trước Leila bắt đầu làm gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '33. Tháng lương đầu tiên'
  AND substr(body, 1, 67) = 'Tháng trước, Leila bắt đầu công việc đầu tiên ở một văn phòng lớn.
' AND instr(body, '

Con gái tôi đã có công việc đầu tiên.') AND instr(body, '

Tháng trước Leila bắt đầu làm gì?');
UPDATE texts SET body = 'Đây là câu chuyện về cậu bé Pablo và chiếc răng lung lay của cậu.
' || replace(replace(body, '

Hôm nay em trai tôi mất một cái răng, hay đúng hơn là suýt mất.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của chị gái của Pablo.
Hôm nay em trai tôi mất một cái răng, hay đúng hơn là suýt mất.'), '

Pablo mấy tuổi?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Pablo mấy tuổi?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '34. Chiếc răng mất tích'
  AND substr(body, 1, 52) = 'Pablo sáu tuổi, và cậu bé có một cái răng lung lay.
' AND instr(body, '

Hôm nay em trai tôi mất một cái răng, hay đúng hơn là suýt mất.') AND instr(body, '

Pablo mấy tuổi?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về anh Hassan, người giúp một gia đình chuyển đến nhà mới.
' || replace(replace(body, '

Tuần trước chúng tôi chuyển đến một căn hộ mới, và tôi sẽ không bao giờ quên.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của người mẹ trong gia đình.
Tuần trước chúng tôi chuyển đến một căn hộ mới, và tôi sẽ không bao giờ quên.'), '

Hassan làm nghề gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Hassan làm nghề gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '35. Thùng số chín'
  AND substr(body, 1, 41) = 'Hassan làm nghề chuyển nhà cho người ta.
' AND instr(body, '

Tuần trước chúng tôi chuyển đến một căn hộ mới, và tôi sẽ không bao giờ quên.') AND instr(body, '

Hassan làm nghề gì?');
UPDATE texts SET body = 'Câu chuyện này kể về cô Olga và một ông cụ mà sáng nào cô cũng thấy.
' || replace(replace(body, '

Tôi đã sống ở con phố này ba mươi năm.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của ông cụ có con chó nhỏ.
Tôi đã sống ở con phố này ba mươi năm.'), '

Ai chụp ảnh con phố?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Ai chụp ảnh con phố?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '36. Vẫn con phố đó'
  AND substr(body, 1, 54) = 'Olga đi nhiều nơi và chụp ảnh cho công việc của mình.
' AND instr(body, '

Tôi đã sống ở con phố này ba mươi năm.') AND instr(body, '

Ai chụp ảnh con phố?');
UPDATE texts SET body = 'Đây là câu chuyện về anh Raj và món ăn anh mang đến văn phòng.
' || replace(replace(body, '

Raj là người nói dối dở nhất văn phòng chúng tôi.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của một đồng nghiệp của anh Raj.
Raj là người nói dối dở nhất văn phòng chúng tôi.'), '

Hôm thứ Sáu, mọi người mang gì đến văn phòng?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Hôm thứ Sáu, mọi người mang gì đến văn phòng?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '37. Bữa trưa ở văn phòng'
  AND substr(body, 1, 60) = 'Hôm thứ Sáu, mọi người ở văn phòng đều mang đồ ăn trưa đến.
' AND instr(body, '

Raj là người nói dối dở nhất văn phòng chúng tôi.') AND instr(body, '

Hôm thứ Sáu, mọi người mang gì đến văn phòng?');
UPDATE texts SET body = 'Câu chuyện này kể về Emil, một chiếc áo khoác cũ và một tấm vé tàu cũ.
' || replace(replace(body, '

Hồi trẻ, ông muốn làm diễn viên.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của ông của Emil.
Hồi trẻ, ông muốn làm diễn viên.'), '

Emil tìm thấy gì trong hộp?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Emil tìm thấy gì trong hộp?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '38. Chiếc áo khoác của ông'
  AND substr(body, 1, 63) = 'Emil tìm thấy chiếc áo khoác nâu cũ của ông trong một cái hộp.
' AND instr(body, '

Hồi trẻ, ông muốn làm diễn viên.') AND instr(body, '

Emil tìm thấy gì trong hộp?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về Lucia, ông cụ Silva và một con vẹt màu xanh lá.
' || replace(replace(body, '

Tôi nuôi Coco được mười lăm năm rồi.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của ông Silva.
Tôi nuôi Coco được mười lăm năm rồi.'), '

Ai có một con vẹt?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Ai có một con vẹt?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '39. Con chim đã nói gì'
  AND substr(body, 1, 57) = 'Lucia có một công việc mới là chăm sóc ông Silva đã già.
' AND instr(body, '

Tôi nuôi Coco được mười lăm năm rồi.') AND instr(body, '

Ai có một con vẹt?');
UPDATE texts SET body = 'Đây là câu chuyện về chị Astrid, một bác sĩ thú y, vào một buổi sáng mùa đông đầy tuyết.
' || replace(replace(body, '

Tôi sẽ kể cho bạn nghe về buổi sáng dài nhất trong năm của tôi.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của bác nông dân có con bò bị ốm.
Tôi sẽ kể cho bạn nghe về buổi sáng dài nhất trong năm của tôi.'), '

Astrid làm nghề gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Astrid làm nghề gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '40. Tuyết trên đường'
  AND substr(body, 1, 43) = 'Astrid là bác sĩ thú y ở một thị trấn nhỏ.
' AND instr(body, '

Tôi sẽ kể cho bạn nghe về buổi sáng dài nhất trong năm của tôi.') AND instr(body, '

Astrid làm nghề gì?');
UPDATE texts SET body = 'Câu chuyện này kể về anh Rafael, người giao đồ ăn có chiếc điện thoại cứ tắt mãi.
' || replace(replace(body, '

Tuần trước, anh trai tôi là Rafael muốn mua điện thoại mới.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của em gái của anh Rafael.
Tuần trước, anh trai tôi là Rafael muốn mua điện thoại mới.'), '

Tại sao điện thoại của Rafael phải chạy được cả ngày?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tại sao điện thoại của Rafael phải chạy được cả ngày?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '41. Sửa hay mua mới'
  AND substr(body, 1, 83) = 'Rafael đi giao đồ ăn khắp thành phố, nên điện thoại là thứ quan trọng nhất anh có.
' AND instr(body, '

Tuần trước, anh trai tôi là Rafael muốn mua điện thoại mới.') AND instr(body, '

Tại sao điện thoại của Rafael phải chạy được cả ngày?');
UPDATE texts SET body = 'Đây là câu chuyện về cô Thu, người muốn mua một chiếc máy may nhanh.
' || replace(replace(body, '

Tôi là dì của Thu, và tôi muốn kể cho bạn nghe tối hôm đó tôi cảm thấy thế nào.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của dì của Thu.
Tôi là dì của Thu, và tôi muốn kể cho bạn nghe tối hôm đó tôi cảm thấy thế nào.'), '

Tại sao ngón tay của Thu đau?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tại sao ngón tay của Thu đau?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '42. Chiếc máy may'
  AND substr(body, 1, 67) = 'Thu làm việc ở một sạp nhỏ trong chợ, nơi cô sửa quần áo bằng tay.
' AND instr(body, '

Tôi là dì của Thu, và tôi muốn kể cho bạn nghe tối hôm đó tôi cảm thấy thế nào.') AND instr(body, '

Tại sao ngón tay của Thu đau?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về Noor, một cô gái không ăn được hạt, và một lời mời ăn tối.
' || replace(replace(body, '

Sam, con trai tôi, rất tốt bụng, nhưng nó hay quên.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của mẹ của Sam.
Sam, con trai tôi, rất tốt bụng, nhưng nó hay quên.'), '

Noor bị dị ứng với gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Noor bị dị ứng với gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '43. Xin đừng cho hạt'
  AND substr(body, 1, 57) = 'Noor đang học đại học, và cô bị dị ứng với các loại hạt.
' AND instr(body, '

Sam, con trai tôi, rất tốt bụng, nhưng nó hay quên.') AND instr(body, '

Noor bị dị ứng với gì?');
UPDATE texts SET body = 'Câu chuyện tiếp theo kể về anh Bilal, người bỗng nhiên đi bộ đến chỗ làm.
' || replace(replace(body, '

Khi bác sĩ bảo tôi đi bộ, tôi không nói với ai trong nhà.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của anh Bilal, bố của Hamza.
Khi bác sĩ bảo tôi đi bộ, tôi không nói với ai trong nhà.'), '

Nhiều năm nay Bilal đi làm bằng gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Nhiều năm nay Bilal đi làm bằng gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '44. Tại sao bố đi bộ'
  AND substr(body, 1, 59) = 'Bilal là kế toán, và đã nhiều năm nay anh lái ô tô đi làm.
' AND instr(body, '

Khi bác sĩ bảo tôi đi bộ, tôi không nói với ai trong nhà.') AND instr(body, '

Nhiều năm nay Bilal đi làm bằng gì?');
UPDATE texts SET body = 'Câu chuyện này kể về Irina và Koji, hai người dùng chung một chiếc bàn nhưng chưa bao giờ gặp nhau.
' || replace(replace(body, '

Tôi là Koji, và tôi sẽ kể chuyện này theo góc nhìn của tôi.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của anh Koji.
Tôi là Koji, và tôi sẽ kể chuyện này theo góc nhìn của tôi.'), '

Tại sao Irina viết mẩu giấy đầu tiên?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tại sao Irina viết mẩu giấy đầu tiên?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '45. Chiếc bàn dùng chung'
  AND substr(body, 1, 81) = 'Irina và Koji dùng chung một chiếc bàn ở văn phòng, dù họ chưa bao giờ gặp nhau.
' AND instr(body, '

Tôi là Koji, và tôi sẽ kể chuyện này theo góc nhìn của tôi.') AND instr(body, '

Tại sao Irina viết mẩu giấy đầu tiên?');
UPDATE texts SET body = 'Đây là câu chuyện về anh Mateo, người tìm được một cây đàn piano miễn phí cho con gái.
' || replace(replace(body, '

Bố tôi nói cây đàn đó là thứ miễn phí đắt nhất trong đời bố.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của con gái anh Mateo.
Bố tôi nói cây đàn đó là thứ miễn phí đắt nhất trong đời bố.'), '

Tại sao con gái Mateo có được cây đàn?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tại sao con gái Mateo có được cây đàn?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '46. Cây đàn piano miễn phí'
  AND substr(body, 1, 70) = 'Mateo là thợ máy, và con gái anh đã mong có một cây đàn piano từ lâu.
' AND instr(body, '

Bố tôi nói cây đàn đó là thứ miễn phí đắt nhất trong đời bố.') AND instr(body, '

Tại sao con gái Mateo có được cây đàn?');
UPDATE texts SET body = 'Câu chuyện này kể về bà Aisha, người đi học lại ở tuổi năm mươi.
' || replace(replace(body, '

Tôi đã hơn ba mươi năm không học khi tôi bước vào lớp học đó.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của chính bà Aisha.
Tôi đã hơn ba mươi năm không học khi tôi bước vào lớp học đó.'), '

Tại sao bà Aisha chưa bao giờ thi tốt nghiệp?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tại sao bà Aisha chưa bao giờ thi tốt nghiệp?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '47. Lớp học buổi tối'
  AND substr(body, 1, 76) = 'Bà Aisha năm mươi tuổi, bà đã có cháu trai, và bà đã quyết định đi học lại.
' AND instr(body, '

Tôi đã hơn ba mươi năm không học khi tôi bước vào lớp học đó.') AND instr(body, '

Tại sao bà Aisha chưa bao giờ thi tốt nghiệp?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về hai người hàng xóm, chị Ana và anh Viktor, và một cây mận.
' || replace(replace(body, '

Tôi sống ngay bên cạnh, và tôi đã quan sát Ana và Viktor qua nhiều mùa hè.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của một người hàng xóm khác.
Tôi sống ngay bên cạnh, và tôi đã quan sát Ana và Viktor qua nhiều mùa hè.'), '

Cây mận mọc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Cây mận mọc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '48. Cây ăn quả'
  AND substr(body, 1, 86) = 'Chị Ana và anh Viktor là hàng xóm, và giữa hai khu vườn của họ có một bức tường thấp.
' AND instr(body, '

Tôi sống ngay bên cạnh, và tôi đã quan sát Ana và Viktor qua nhiều mùa hè.') AND instr(body, '

Cây mận mọc ở đâu?');
UPDATE texts SET body = 'Đây là câu chuyện về Joy, một cô thu ngân cẩn thận nhưng lại mắc lỗi.
' || replace(replace(body, '

Tôi đi công tác rất nhiều, và tôi ít khi đếm lại tiền thừa.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của anh khách hàng.
Tôi đi công tác rất nhiều, và tôi ít khi đếm lại tiền thừa.'), '

Joy làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Joy làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '49. Thối thừa tiền'
  AND substr(body, 1, 68) = 'Joy là thu ngân ở một cửa hàng nhỏ gần sân bay, và cô rất cẩn thận.
' AND instr(body, '

Tôi đi công tác rất nhiều, và tôi ít khi đếm lại tiền thừa.') AND instr(body, '

Joy làm việc ở đâu?');
UPDATE texts SET body = 'Câu chuyện này kể về anh Minh, người muốn cả nhà sống một tuần không màn hình.
' || replace(replace(body, '

Đến giờ gia đình tôi vẫn còn nhắc về cái tuần bố đặt ra luật đó.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của con gái anh Minh.
Đến giờ gia đình tôi vẫn còn nhắc về cái tuần bố đặt ra luật đó.'), '

Tại sao anh Minh đặt ra luật mới?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tại sao anh Minh đặt ra luật mới?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '50. Một tuần không màn hình'
  AND substr(body, 1, 77) = 'Anh Minh nghĩ rằng gia đình mình dành quá nhiều thời gian nhìn vào màn hình.
' AND instr(body, '

Đến giờ gia đình tôi vẫn còn nhắc về cái tuần bố đặt ra luật đó.') AND instr(body, '

Tại sao anh Minh đặt ra luật mới?');
UPDATE texts SET body = 'Đây là câu chuyện về anh Karim, người có cô em họ Samira đến ở nhờ hai ngày.
' || replace(replace(body, '

Tôi chỉ muốn ở hai ngày thôi, vì tôi không muốn làm phiền.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của Samira, em họ của anh Karim.
Tôi chỉ muốn ở hai ngày thôi, vì tôi không muốn làm phiền.'), '

Tại sao Samira gọi cho Karim?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tại sao Samira gọi cho Karim?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '51. Cô em họ ở lại'
  AND substr(body, 1, 71) = 'Karim làm thợ làm bánh ca đêm ở Pháp, nên anh thường ngủ vào ban ngày.
' AND instr(body, '

Tôi chỉ muốn ở hai ngày thôi, vì tôi không muốn làm phiền.') AND instr(body, '

Tại sao Samira gọi cho Karim?');
UPDATE texts SET body = 'Câu chuyện này kể về Mina và Jun, hai chị em ở chung một phòng.
' || replace(replace(body, '

Chị tôi nghĩ chị là quản lý của mọi thứ, nên chị kẻ một cái vạch.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của Jun, em trai của Mina.
Chị tôi nghĩ chị là quản lý của mọi thứ, nên chị kẻ một cái vạch.'), '

Mina và Jun sống ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Mina và Jun sống ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '52. Một phòng cho hai người'
  AND substr(body, 1, 80) = 'Mina và em trai Jun là hai đứa trẻ ở Hàn Quốc, và hai chị em ở chung một phòng.
' AND instr(body, '

Chị tôi nghĩ chị là quản lý của mọi thứ, nên chị kẻ một cái vạch.') AND instr(body, '

Mina và Jun sống ở đâu?');
UPDATE texts SET body = 'Mời bạn nghe câu chuyện về bác sĩ Mensah, người muốn nghỉ ngơi trong ngày nghỉ.
' || replace(replace(body, '

Tôi không muốn làm phiền bác sĩ, vì ai cũng biết thứ Hai là ngày nghỉ đặc biệt của chị ấy.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của bố của em bé.
Tôi không muốn làm phiền bác sĩ, vì ai cũng biết thứ Hai là ngày nghỉ đặc biệt của chị ấy.'), '

Tại sao bác sĩ Mensah ngồi dưới cây?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tại sao bác sĩ Mensah ngồi dưới cây?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '53. Ngày nghỉ của bác sĩ'
  AND substr(body, 1, 93) = 'Chị Mensah là một bác sĩ tận tâm ở một ngôi làng tại Ghana, và hôm nay là ngày nghỉ của chị.
' AND instr(body, '

Tôi không muốn làm phiền bác sĩ, vì ai cũng biết thứ Hai là ngày nghỉ đặc biệt của chị ấy.') AND instr(body, '

Tại sao bác sĩ Mensah ngồi dưới cây?');
UPDATE texts SET body = 'Đây là câu chuyện về cô Ruth, người thấy rất chán trong một cuộc họp dài.
' || replace(replace(body, '

Tôi đã làm việc tốt ở công ty này nhiều năm, và tôi chưa bao giờ gửi nhầm tin nhắn.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của chính cô Ruth.
Tôi đã làm việc tốt ở công ty này nhiều năm, và tôi chưa bao giờ gửi nhầm tin nhắn.'), '

Ruth làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Ruth làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '54. Gửi nhầm cho sếp'
  AND substr(body, 1, 54) = 'Ruth là lễ tân của một công ty bán ghế sân vườn ở Úc.
' AND instr(body, '

Tôi đã làm việc tốt ở công ty này nhiều năm, và tôi chưa bao giờ gửi nhầm tin nhắn.') AND instr(body, '

Ruth làm việc ở đâu?');
UPDATE texts SET body = 'Câu chuyện tiếp theo kể về thầy André và đội bóng đá thiếu nhi của thầy.
' || replace(replace(body, '

Tôi là Amina, và tôi không quên một bàn nào đội kia đã ghi.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của Amina, cầu thủ giỏi nhất đội.
Tôi là Amina, và tôi không quên một bàn nào đội kia đã ghi.'), '

Thầy André làm gì ở Cameroon?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Thầy André làm gì ở Cameroon?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '55. Tấm ảnh của đội'
  AND substr(body, 1, 94) = 'Thầy André làm huấn luyện viên cho một đội bóng đá thiếu nhi ở một thị trấn nhỏ tại Cameroon.
' AND instr(body, '

Tôi là Amina, và tôi không quên một bàn nào đội kia đã ghi.') AND instr(body, '

Thầy André làm gì ở Cameroon?');
UPDATE texts SET body = 'Câu chuyện này kể về anh Dmitri, một giáo viên bị kẹt ở sân bay đầy sương mù.
' || replace(replace(body, '

Tôi có một cuộc họp rất quan trọng ở thành phố, và tôi đã lên kế hoạch cho từng phút.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của ông doanh nhân.
Tôi có một cuộc họp rất quan trọng ở thành phố, và tôi đã lên kế hoạch cho từng phút.'), '

Tại sao không chuyến bay nào rời được sân bay?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tại sao không chuyến bay nào rời được sân bay?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '56. Sương mù ở sân bay'
  AND substr(body, 1, 92) = 'Dmitri là giáo viên ở Gruzia, và anh đang đi máy bay đến một thành phố lớn để thăm chị gái.
' AND instr(body, '

Tôi có một cuộc họp rất quan trọng ở thành phố, và tôi đã lên kế hoạch cho từng phút.') AND instr(body, '

Tại sao không chuyến bay nào rời được sân bay?');
UPDATE texts SET body = 'Đây là câu chuyện về chị Carmen, người muốn nấu món súp của bà mình.
' || replace(replace(body, '

Con gái tôi rất giỏi về máy móc, nhưng súp không phải là máy.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của mẹ của chị Carmen.
Con gái tôi rất giỏi về máy móc, nhưng súp không phải là máy.'), '

Carmen làm nghề gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Carmen làm nghề gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '57. Thứ còn thiếu'
  AND substr(body, 1, 71) = 'Carmen sửa xe buýt ở Tây Ban Nha, và chị gần như cái gì cũng sửa được.
' AND instr(body, '

Con gái tôi rất giỏi về máy móc, nhưng súp không phải là máy.') AND instr(body, '

Carmen làm nghề gì?');
UPDATE texts SET body = 'Câu chuyện này kể về anh Tunde, người phải phát biểu trong tiệc chia tay bạn.
' || replace(replace(body, '

Tôi là Emeka, và tôi không thích các bài phát biểu, nhất là khi nói về tôi.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của anh Emeka, bạn của anh Tunde.
Tôi là Emeka, và tôi không thích các bài phát biểu, nhất là khi nói về tôi.'), '

Tunde làm việc ở đâu?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Tunde làm việc ở đâu?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '58. Ba phút'
  AND substr(body, 1, 100) = 'Tunde làm việc ở một nhà kho lớn tại Nigeria, nơi anh khiêng thùng và chất hàng lên ô tô và xe tải.
' AND instr(body, '

Tôi là Emeka, và tôi không thích các bài phát biểu, nhất là khi nói về tôi.') AND instr(body, '

Tunde làm việc ở đâu?');
UPDATE texts SET body = 'Đây là câu chuyện về bà Zofia tám mươi tuổi và Sami, người hàng xóm mới.
' || replace(replace(body, '

Khi mới đến, tôi không nói được nhiều tiếng Anh, và tôi ngại quá nên không dám hỏi xin gì.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của anh Sami, người hàng xóm mới.
Khi mới đến, tôi không nói được nhiều tiếng Anh, và tôi ngại quá nên không dám hỏi xin gì.'), '

Bà Zofia bao nhiêu tuổi?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Bà Zofia bao nhiêu tuổi?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '59. Học chữ qua hàng rào'
  AND substr(body, 1, 53) = 'Bà Zofia đã tám mươi tuổi, nhưng bà vẫn rất bận rộn.
' AND instr(body, '

Khi mới đến, tôi không nói được nhiều tiếng Anh, và tôi ngại quá nên không dám hỏi xin gì.') AND instr(body, '

Bà Zofia bao nhiêu tuổi?');
UPDATE texts SET body = 'Câu chuyện này kể về chị Yara, thủ thư của một thư viện nhỏ có thể phải đóng cửa.
' || replace(replace(body, '

Tôi đến cuộc họp với những con số về chi phí và nhu cầu, vì thành phố bảo tôi phải tiết kiệm tiền.', '

Bây giờ vẫn là câu chuyện đó, qua lời kể của người đại diện của thành phố.
Tôi đến cuộc họp với những con số về chi phí và nhu cầu, vì thành phố bảo tôi phải tiết kiệm tiền.'), '

Yara làm nghề gì?', '

Sau đây là vài câu hỏi về câu chuyện. Bạn có thể trả lời, hoặc chỉ nghe thôi.
Yara làm nghề gì?')
  WHERE owner_id IS NULL AND lang = 'vi' AND category = 'Everyday Stories' AND title = '60. Thư viện nhỏ'
  AND substr(body, 1, 84) = 'Yara là thủ thư ở Jordan, và chị đã làm việc ở cùng một thư viện nhỏ nhiều năm nay.
' AND instr(body, '

Tôi đến cuộc họp với những con số về chi phí và nhu cầu, vì thành phố bảo tôi phải tiết kiệm tiền.') AND instr(body, '

Yara làm nghề gì?');
