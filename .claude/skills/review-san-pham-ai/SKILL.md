---
name: review-san-pham-ai
description: Làm video TikTok tiếp thị liên kết kiểu "người mẫu AI cầm sản phẩm thật và nói lời review" (ChatGPT/Claude viết kịch bản + Google Flow tạo ảnh và video 8 giây). Dùng khi chị Thu gửi link/thông tin/ảnh sản phẩm và nói "làm video review AI", "review sản phẩm bằng AI", "/review-san-pham-ai", hoặc muốn làm video cho sản phẩm chưa có hàng để quay.
---

# Skill: Video review sản phẩm bằng AI (người mẫu AI + Google Flow)

Học từ video TikTok @phuonghongai, Thu gửi 04/12/2026. Chi tiết nguồn: `wiki/tom-tat-nguon/2026-12-04-phuonghongai-review-san-pham-bang-ai.md`.

## Chia việc
| Bước | Ai làm | Công cụ |
|---|---|---|
| 1. Lấy thông tin + ảnh sản phẩm thật | Thu (hoặc dán link, Claude đọc nếu mở được) | Trang bán hàng |
| 2. Kịch bản 20 giây có hook 3 giây | **Claude** | — |
| 3. Tạo ảnh người mẫu cầm sản phẩm | Thu | Google Flow → Hình ảnh |
| 4. Chia 3 prompt video 8 giây có lời thoại | **Claude** | — |
| 5. Tạo 3 clip, ghép lại | Thu tạo clip; Claude ghép được bằng ffmpeg nếu Thu gửi clip | Google Flow → Video; CapCut |
| 6. Câu hook bài đăng, mô tả, hashtag | **Claude** | — |

## Cách làm khi được gọi
1. **Nhận đầu vào**: thông tin sản phẩm (tên, thành phần, kích thước, công dụng, chính sách đổi trả) + ảnh sản phẩm thật. Thiếu thì làm bằng phần có, ghi rõ ý nào cần Thu kiểm. Không bịa thông số, giá.
2. **Viết kịch bản ~20 giây** (khoảng 55–65 chữ lời nói):
   - **Hook (0–3s)**: 1 câu gây tò mò hoặc cảnh báo. Mẫu: "Đừng mua [loại sản phẩm] nếu chưa biết loại này, vì dùng rồi rất khó quay lại loại cũ!"
   - **Nội dung (3–20s)**: 3–4 lợi ích **có trên trang sản phẩm**, 1 tình huống dùng, kết bằng lời mời xem giỏ hàng.
   - Mỗi khẳng định đánh dấu nguồn: (trang sản phẩm) hoặc ⚠️ (cần Thu kiểm).
3. **Đưa Thu câu lệnh tạo ảnh** cho Google Flow (chế độ **Hình ảnh**, mô hình Nano Banana hoặc mô hình ảnh mới nhất, khung **dọc 9:16**, x2), kèm ảnh sản phẩm thật:
   > Một cô gái Việt Nam khoảng [25–30] tuổi, [mặc đồ ở nhà màu be], đứng trong [phòng khách hiện đại ấm, tông be – nâu gỗ, cây xanh, ánh đèn vàng], hai tay cầm sản phẩm này trước ngực, giữ nguyên thiết kế và chữ trên bao bì, ánh sáng tự nhiên, phong cách ảnh chụp điện thoại chân thực.
   Bối cảnh mặc định theo gu nhà Thu (`wiki/ke-hoach-kenh-ban-hang.md`, mục 9). Mẹ bé: cô gái bầu hoặc mẹ trẻ trong phòng em bé tông hồng – kem.
4. **Chia kịch bản thành 3 prompt video, mỗi đoạn 8 giây** (mỗi đoạn ~20 chữ lời thoại, nói vừa kịp 8 giây). Mỗi prompt gồm:
   - Mô tả cảnh: cùng nhân vật, cùng bối cảnh như ảnh mẫu; **giữ nguyên sản phẩm trước ngực như ảnh mẫu**; **góc trung cảnh, không quay cận sản phẩm** (tránh AI làm méo chữ trên bao bì); động tác nhẹ (nhìn sản phẩm rồi nhìn camera, mỉm cười, chỉ tay vào sản phẩm).
   - `Lời thoại (giọng nữ miền Bắc nhẹ nhàng): "..."`
   - Đoạn 1 = hook + mở; đoạn 2 = lợi ích; đoạn 3 = tình huống dùng + "xem ở giỏ hàng".
   - Hướng dẫn Thu: Google Flow → **Video**, dùng ảnh đã chọn làm **Thành phần** (ingredient), **9:16**, **8s**, x2; chạy từng prompt, chọn clip ưng nhất.
5. **Ghép**: 3 clip → ~24 giây. Nếu Thu gửi clip, Claude ghép bằng ffmpeg, thêm chữ hook khung đầu, phụ đề, nhạc nền tự soạn (xem `production/2026-12-04-video-canh-la-gia-binh-hoa-v3-ma-nguon/`); hoặc Thu ghép CapCut.
6. **Bài đăng**: 3 câu hook để chọn, mô tả có "(Link tiếp thị liên kết)", 6–10 hashtag.
7. **Lưu**: kịch bản, prompt, bài đăng vào `production/YYYY-MM-DD-video-review-ai-[san-pham].md`; thêm dòng `produce` vào `wiki/log.md`; commit, push.

## Quy tắc bắt buộc
- **Chỉ nói đúng thông tin trên trang sản phẩm.** AI hay tự thêm "4 lớp", "1 đổi 3", "không chứa chất X": bỏ nếu trang không ghi.
- Đồ mẹ bé: **không nói công dụng sức khỏe**.
- Nhắc Thu **bật nhãn "nội dung do AI tạo"** khi đăng TikTok.
- Kênh tên "thật thà review": ưu tiên video tự quay khi có hàng; video người mẫu AI dùng cho sản phẩm **chưa có hàng**, và không để nhân vật nói "mình dùng rồi" nếu Thu chưa dùng (đổi thành "sản phẩm này…").
- Không dùng mặt người thật, người nổi tiếng làm người mẫu.
- Tên mô hình, nút bấm trong Google Flow có thể đổi; nếu Thu báo khác, cập nhật skill này.

## Ví dụ đầu ra (rút gọn)
**Hook:** "Đừng mua cây giả nếu chưa thấy loại này, vì đặt lên là cả góc nhà sáng bừng!"
**Prompt video 1 (8s):** Một cô gái Việt khoảng 28 tuổi, mặc đồ ở nhà màu be, đứng cạnh tủ gỗ trong phòng khách tông be – nâu gỗ, ánh đèn vàng, hai tay cầm bình hoa cắm cành lá giả trước ngực như ảnh mẫu, giữ nguyên sản phẩm. Góc trung cảnh, không cận sản phẩm, camera đứng yên. Cô nhìn bình hoa rồi nhìn camera, mỉm cười. Lời thoại (giọng nữ miền Bắc nhẹ nhàng): "Đừng mua cây giả nếu chưa thấy loại này, vì đặt lên là cả góc nhà sáng bừng!"
