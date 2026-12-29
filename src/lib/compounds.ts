// Vietnamese words of two or more syllables, written with spaces ("học sinh" = student). The reader
// shows each as one word, so a tap gives the meaning of the whole, not of one syllable.
// Only words that mean something else (or nothing) when split belong here.
// Starter list: not yet checked by a native speaker. It grows with the Vietnamese texts.
import type { Learn } from './languages.ts';

const VI = `
học sinh, sinh viên, giáo viên, trường học, lớp học, bài học, đại học, bệnh viện, bác sĩ, y tá, công ty, văn phòng,
nhân viên, giám đốc, công việc, công nhân, nông dân, kỹ sư, ngân hàng, khách sạn, nhà hàng, siêu thị, cửa hàng,
bưu điện, sân bay, nhà ga, thư viện, bảo tàng, công viên, thành phố, đất nước, quốc gia, thế giới, thủ đô, nông thôn,
gia đình, bố mẹ, cha mẹ, anh em, chị em, vợ chồng, ông bà, con trai, con gái, bạn bè, hàng xóm, trẻ em, phụ nữ,
đàn ông, đàn bà, người ta, chúng ta, chúng tôi, chúng nó, mọi người, tất cả, xe máy, xe đạp, ô tô, xe buýt, xe lửa,
máy bay, máy tính, điện thoại, ti vi, tủ lạnh, quần áo, cà phê, nước mắm, hoa quả, trái cây, rau muống, bánh mì,
bữa sáng, bữa trưa, bữa tối, buổi sáng, buổi trưa, buổi chiều, buổi tối, hôm nay, hôm qua, ngày mai, bây giờ,
thời gian, thời tiết, mùa xuân, mùa hè, mùa thu, mùa đông, cuối tuần, chủ nhật, thứ hai, thứ ba, thứ tư, thứ năm,
thứ sáu, thứ bảy, sinh nhật, đồng hồ, thức dậy, đi ngủ, nghỉ ngơi, làm việc, học tập, nấu ăn, mua sắm, du lịch,
thể thao, bóng đá, âm nhạc, bài hát, câu chuyện, quyển sách, tiếng anh, tiếng việt, ngôn ngữ, văn hóa, lịch sử,
xin chào, cảm ơn, xin lỗi, tạm biệt, vui vẻ, hạnh phúc, xinh đẹp, thông minh, chăm chỉ, nổi tiếng, quan trọng,
khó khăn, dễ dàng, mệt mỏi, khỏe mạnh, sức khỏe, yên tĩnh, đông đúc, bắt đầu, kết thúc, giúp đỡ, gặp gỡ, nói chuyện,
suy nghĩ, hy vọng, thỉnh thoảng, thường xuyên, luôn luôn, bao giờ, bao nhiêu, tại sao, vì sao, như thế nào, ở đâu,
bởi vì, cho nên, nhưng mà, tuy nhiên, ví dụ, việt nam, hà nội, sài gòn, đà nẵng,
căn hộ, cửa sổ, màn hình, danh sách, cuộc họp, bài tập, câu hỏi, công thức, kế hoạch, vấn đề, đồng nghiệp, quản lý,
em bé, cậu bé, cô gái, cháu trai, cháu gái, xe tải, cà chua, xanh dương, xanh lá, điện tử, miễn phí, hồi hộp, buồn cười,
cuối cùng, đầu tiên, bên cạnh, phía sau, phần lớn, có thể, có lẽ, vì vậy, sau đó, cùng nhau, gần như, đồng ý,
quyết định, kiểm tra, trả lời, thay đổi, chia sẻ, mỉm cười, cảm thấy, nhận ra, xảy ra, đi bộ
`;
const NONE: ReadonlySet<string> = new Set();
const COMPOUNDS: Partial<Record<Learn, ReadonlySet<string>>> = { vi: new Set(VI.split(',').map((w) => w.trim())) };

/** Multi-part words of a language that are always shown as one. */
export const compoundsOf = (lang: Learn) => COMPOUNDS[lang] ?? NONE;
