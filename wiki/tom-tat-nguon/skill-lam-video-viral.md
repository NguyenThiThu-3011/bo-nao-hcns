---
tieu_de: "Skill (kỹ năng) Làm video viral – quy trình làm video bán hàng TikTok bằng Claude"
loai: tom-tat-nguon
ngay_tao: 2026-12-05
ngay_cap_nhat: 2026-12-05
nguon:
  - .claude/skills/lam-video-viral/SKILL.md
tags: [kenh-ban-hang, video, tiktok, skill]
---
# Skill "Làm video viral"

> Gói hướng dẫn Thu gửi ngày 05/12/2026. Skill (kỹ năng: gói hướng dẫn soạn sẵn để Claude làm một việc theo cách cố định) mô tả quy trình làm video TikTok 9:16 / YouTube 16:9: chọn ngách, viết kịch bản theo công thức, tạo giọng đọc, tự dựng và xuất video, đăng TikTok. Học từ kênh Thanh Hải – Learn AI (nguồn: SKILL.md, dòng đầu).

## Nội dung chính
| Bước | Ý chính | Nguồn |
|---|---|---|
| 1. Chọn ngách | Tìm format (kiểu video) đang thắng ở nước ngoài rồi đưa về Việt Nam. Với video bán hàng: xem video cùng sản phẩm đang nhiều tim, học hook (câu mở đầu giữ chân người xem), cảnh, CTA (lời kêu gọi mua) | SKILL.md, mục 1 |
| 2. Kịch bản | **Không chép** kịch bản đối thủ, chỉ học công thức: hook → mở → thân → kết. TikTok bán hàng **15–30 giây**. Viết số, chữ viết tắt theo cách đọc để giọng AI đọc đúng ("360°" → "ba trăm sáu mươi độ") | SKILL.md, mục 2 |
| 3. Giọng đọc | Windows có sẵn giọng Việt (giọng nam) qua `tts.ps1`; giọng nữ dùng CapCut hoặc công cụ khác | SKILL.md, mục 3 |
| 4. Hỏi thông số | Tỉ lệ 9:16, độ phân giải 1080p, nhạc + SFX (hiệu ứng âm thanh), phụ đề, bảng màu theo cảm xúc (vàng ấm = gia đình) | SKILL.md, mục 4 |
| 5. Dựng video | Trên máy Windows: `studio-template.html` (vẽ khung hình, nhạc, xuất MP4) + `server.ps1` (máy chủ nhỏ chỉ chạy trong máy, cổng 8765). Ảnh tĩnh chỉ có hiệu ứng máy quay; muốn nhân vật cử động cần công cụ ảnh-thành-video | SKILL.md, mục 5 |
| 6. Đăng TikTok | Dùng Claude in Chrome khi Thu đã đăng nhập. **Bật nhãn "Nội dung do AI tạo"** nếu có nhân vật AI. Giờ đăng tốt: 11–12h, 20–22h. **Luôn cho Thu duyệt caption, sản phẩm trước khi bấm Đăng** | SKILL.md, mục 6 |

## Áp dụng cho kênh của Thu (nhận định của Claude)
- Hợp với video **không lộ mặt** quay góc nhà + giọng đọc + chữ pop-up, gắn link giỏ hàng: đúng [[ke-hoach-kenh-ban-hang]].
- Bảng màu "vàng ấm, gia đình" khớp gu nhà Thu (be – nâu gỗ, đèn vàng).
- Giờ đăng 20–22h trùng khung giờ rảnh của Thu ([[nguyen-thi-thu]]).

## Lưu ý
- Công cụ dựng trong skill chạy trên **Windows** (PowerShell). Phiên đám mây (Linux) không chạy được `tts.ps1`, `server.ps1`; ở đó Claude dựng bằng ffmpeg (công cụ xử lý video) thay thế (nhận định của Claude).
- Đã soát mã: máy chủ chỉ nghe ở `localhost` (trong máy), chỉ lưu file vào đúng thư mục video; không gửi dữ liệu ra ngoài (nhận định của Claude, soát ngày 05/12/2026).
- Đăng TikTok tự động cần Thu đăng nhập trên Chrome của chính Thu; Claude không giữ mật khẩu.

## Liên quan
- [[ke-hoach-kenh-ban-hang]] · [[du-an-kinh-doanh]] · [[nguyen-thi-thu]] · [[skill-video-tu-dong]] · [[ky-nang-dung-video-voi-claude]] · [[lam-video-ai-ban-hang-khong-lo-mat]]
