---
tieu_de: "Tóm tắt trang aislop.vn: bộ 85 hiệu ứng và 8 prompt dựng video bằng Claude"
loai: tom-tat-nguon
ngay_tao: 2026-12-04
ngay_cap_nhat: 2026-12-04
nguon:
  - raw/web/2026-12-04-aislop-bo-hieu-ung.md
  - raw/web/2026-12-04-aislop-prompt-3-kieu-video.md
tags: [video, hyperframes, hieu-ung, prompt, claude-code]
---
# Tóm tắt trang aislop.vn: bộ hiệu ứng và prompt

> Hai trang web đi kèm video [[2026-12-04-sang-huynh-edit-video-voi-claude-hyperframes]], cùng tác giả Huỳnh Thanh Sang. Trang 1 là **85 hiệu ứng motion graphics (đồ họa chuyển động)** dựng sẵn bằng HyperFrames, chia 5 nhóm, mỗi hiệu ứng có clip mẫu và prompt (câu lệnh) điền ô trống. Trang 2 là **8 prompt** tác giả dùng trong video. Tác giả cho phép dùng thử và tham khảo. Đã đóng gói thành skill `dung-video-claude`, xem [[ky-nang-dung-video-voi-claude]].

## Nội dung chính

### Trang bộ hiệu ứng (nguồn: 2026-12-04-aislop-bo-hieu-ung.md)
| Nhóm | Số hiệu ứng | Dùng để |
|---|---|---|
| Mở đầu & giới thiệu sản phẩm | 17 | Khoe sản phẩm, gom nhiều thứ vào một khung cho đoạn mở đầu |
| Giải thích trên màn hình | 22 | Biến ảnh chụp, sơ đồ, lộ trình thành phần giải thích |
| Con số & so sánh | 14 | Làm nổi một con số hoặc phép so sánh — hợp đoạn hook và kết quả |
| Chương & danh sách | 8 | Mở chương, liệt kê từng bước |
| Chữ & chuyển cảnh | 24 | Chữ động, chuyển cảnh liền mạch |

- Độ khó: Dễ / Vừa / Khó. 22 hiệu ứng có dấu "Đã thử ✓" (tác giả đã chạy lại prompt thấy ổn).
- 4 tông màu chọn sẵn: Xanh lá đậm · Navy & vàng kim · Neon xanh dương · Sáng & pastel.
- **Mẹo quan trọng nhất**: mỗi prompt hiệu ứng kèm **link trang hiệu ứng** để Claude tự vào xem clip mẫu, khung hình, file mô tả `spec.md` và mã nguồn rồi dựng cho giống, "nhất là nhịp chuyển động". Không mở được link thì tải các file đó đưa cho Claude.

### Trang 8 prompt (nguồn: 2026-12-04-aislop-prompt-3-kieu-video.md)
Cài công cụ → quảng cáo sản phẩm → chỉnh lần 2 → giới thiệu website → chỉnh theo video mẫu → talking head (làm storyboard trước) → góp ý theo từng giây → đóng gói thành skill. Nội dung khớp với video; thêm con số: quảng cáo ~9 phút, website ~15 phút, talking head render bản đầu ~30 phút, góp ý 15–20 lần.

## Hiệu ứng hợp kênh decor, mẹ bé của Thu (nhận định của Claude)
| Mục đích | Hiệu ứng (mã) |
|---|---|
| Khoe 3 sản phẩm một lúc | Card wall (`card-wall`), Bento grid (`bento-grid`) |
| Nói sản phẩm làm từ gì | Built-from pills (`built-from-pills`) |
| Hiện giá, giá giảm | Neon price pill (`neon-price-pill`), Echo number (`echo-number`), Odometer (`odometer`) |
| "Mua hết bao nhiêu tiền" | Cuộn hóa đơn in nhiệt (`receipt-paper-roll`) |
| So sánh 2 món | Versus stage (`versus-stage`), Scorecard count-up (`scorecard-countup`) |
| Danh sách "5 món nên mua" | Rail list + PiP (`rail-list-pip`) |
| Chữ phụ đề nổi bật | Mixed-type sentence (`mixed-type-sentence`), Chữ phồng nảy (`bubble-type`) — hợp mẹ bé |
| Ảnh góc nhà có chiều sâu | Thị sai 3D (`photo-parallax-3d`) |
| Tin nhắn khách hỏi | Bong bóng chat iMessage (`imessage-chat-bubbles`) |
| Mở video kiểu thủ công | Cắt dán kiểu tạp chí (`paper-collage`), Giấy nhàu mở ra (`paper-unfold`) |
Tông màu hợp gu nhà Thu (be, nâu gỗ): **Sáng & pastel** (nhận định của Claude).

## Mâu thuẫn / Lưu ý
- Không mâu thuẫn với video. Trang web có thêm danh mục hiệu ứng và chi tiết prompt.
- Wiki chỉ lưu tên, mã và nhóm hiệu ứng; mô tả chi tiết, clip, prompt đầy đủ của từng hiệu ứng xem trên trang gốc (tác giả có thể cập nhật).
- Nhiều hiệu ứng mang phong cách video công nghệ (neon, code, giao diện app); với kênh decor nên đổi sang tông sáng (nhận định của Claude).

## Câu hỏi mở
- Claude trên máy Thu có tự mở được link aislop.vn không? Nếu không, cần tải `spec.md` của hiệu ứng về thư mục.

## Liên quan
- [[ky-nang-dung-video-voi-claude]] · [[2026-12-04-sang-huynh-edit-video-voi-claude-hyperframes]] · [[ke-hoach-kenh-ban-hang]]
