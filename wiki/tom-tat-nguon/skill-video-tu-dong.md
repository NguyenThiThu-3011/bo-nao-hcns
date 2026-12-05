---
tieu_de: "Skill (kỹ năng) Video tự động 2 lệnh – video kiến thức 16:9"
loai: tom-tat-nguon
ngay_tao: 2026-12-05
ngay_cap_nhat: 2026-12-05
nguon:
  - .claude/skills/video-tu-dong/SKILL.md
tags: [video, youtube, skill]
---
# Skill "Video tự động 2 lệnh"

> Skill (kỹ năng: gói hướng dẫn soạn sẵn cho Claude) Thu gửi ngày 05/12/2026. Học từ video "Hướng Dẫn Tạo Video Tự Động Bằng Claude AI" của kênh Van The Web. Làm video **ngang 16:9, kiểu phim tài liệu / kiến thức** chỉ với 2 lệnh (nguồn: SKILL.md, phần mô tả).

## Nội dung chính
| Bước | Ý chính | Nguồn |
|---|---|---|
| Lệnh 1: `chude <chủ đề> <thời lượng>` | Tạo thư mục `DU_AN<n>`, viết `kich_ban.txt`: chỉ lời đọc, mỗi câu một dòng. Khoảng 150 từ/phút. Cấu trúc: hook (câu mở gây tò mò) → giới thiệu → 3–5 khối thông tin có số liệu thật + so sánh đời thường → cao trào → câu chốt. Số viết bằng chữ để giọng AI đọc đúng | SKILL.md, "Lệnh 1" |
| Giọng đọc | Cách A miễn phí: giọng Windows (nam) qua `tts.ps1`. Cách B hay hơn: Thu tự tạo giọng bằng CapCut, ElevenLabs… lưu `giong.mp3`. **Không cài app giọng đọc lạ** | SKILL.md, "Giọng đọc" |
| Lệnh 2: `video DU_AN<n>` | Viết `canh.js` chia cảnh 5–10 giây, 10 kiểu cảnh: tiêu đề, biểu tượng, số liệu đếm chạy, so sánh thanh ngang, tháp, thước đo, danh sách, trích dẫn, đối đầu A–B, kết. Dựng bằng `engine.html` trong trình duyệt, xuất `video/video.mp4` 1920x1080 | SKILL.md, "Lệnh 2" |
| Kiểm tra | Xem ảnh lưới các cảnh trước khi xuất; video 3 phút dựng mất khoảng 3 phút. File MP4 đã tự vá thời lượng; lỗi thì xuất lại bằng CapCut | SKILL.md, mục 4–5 |
| Thử thật | "Sự đáng sợ của cá voi sát thủ": 27 câu, 21 cảnh, video 2:23 | SKILL.md, mục 5 |

## Áp dụng cho Thu (nhận định của Claude)
- Video **TikTok bán hàng 9:16** → dùng [[skill-lam-video-viral]]. Skill này hợp cho **video YouTube kiến thức**, ví dụ chủ đề HCNS: "5 quyền lợi thai sản ít người biết", "Lương tối thiểu 2027 tăng bao nhiêu" (lấy số liệu từ bộ não, ghi nguồn).
- Chạy trên **Windows** (PowerShell, giọng Windows). Phiên đám mây (Linux) dùng ffmpeg thay thế.

## Lưu ý
- Đã soát mã 05/12/2026: máy chủ chỉ chạy trong máy (`localhost`), chặn ghi file ra ngoài thư mục dự án; không gửi dữ liệu ra ngoài (nhận định của Claude).

## Liên quan
- [[skill-lam-video-viral]] · [[ky-nang-dung-video-voi-claude]] · [[ke-hoach-kenh-ban-hang]]
