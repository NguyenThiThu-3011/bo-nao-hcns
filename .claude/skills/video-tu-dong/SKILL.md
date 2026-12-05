---
name: video-tu-dong
description: Tạo video tự động bằng Claude chỉ với 2 lệnh (học từ video "Hướng Dẫn Tạo Video Tự Động Bằng Claude AI" - Van The Web). Lệnh "chude <chủ đề> <thời lượng>" viết kịch bản vào thư mục DU_AN<n>; lệnh "video DU_AN<n>" tạo giọng đọc (nếu chưa có) rồi dựng video 16:9 1920x1080 kiểu phim tài liệu/kiến thức với hình minh hoạ chuyển động, số liệu, biểu đồ, phụ đề, nhạc nền, xuất video/video.mp4. Dùng khi người dùng gõ /chude, /video, "tạo video tự động", "làm video kiến thức / khoa học / kể chuyện", hoặc gọi /video-tu-dong. (Video bán hàng TikTok 9:16 thì dùng skill lam-video-viral.)
---

# Video tự động 2 lệnh (Claude viết kịch bản → giọng → dựng video)

Quy trình gốc trong video: giải nén bộ prompt → mở Claude (tab Code), chọn thư mục làm việc, chọn model Opus →
`/chude <chủ đề> <thời lượng>` → tạo giọng đọc từ kịch bản (video dùng app Voice11go) → bỏ file giọng vào thư mục dự án →
`/video DU_AN1` → nhận `DU_AN1/video/video.mp4`.

Các file của skill (thư mục này): `engine.html` (bộ dựng canvas), `server.ps1` (server localhost), `tts.ps1` (giọng Windows vi-VN).
Máy này không có ffmpeg/python → dựng bằng trình duyệt tích hợp (canvas + WebAudio + MediaRecorder, đã kiểm chứng 2026-12-05).

## Lệnh 1: `chude <chủ đề> <thời lượng>`
1. Thư mục dự án: tạo `DU_AN<n>` mới (n = số kế tiếp) trong thư mục làm việc hiện tại.
2. Viết `DU_AN<n>/kich_ban.txt` — CHỈ lời đọc, mỗi câu một dòng, không tiêu đề/ghi chú/emoji.
   - Độ dài: ~150 từ (âm tiết) / phút với giọng Windows (3 phút ≈ 27–35 câu, ~450 từ).
   - Cấu trúc phim tài liệu: hook nghịch lý/sốc (1–3 câu) → giới thiệu → 3–5 khối thông tin tăng dần độ "wow", mỗi khối có số liệu cụ thể + so sánh đời thường (xe tải, con tem, đỉnh Everest…) → câu chuyện/sự kiện có thật làm cao trào → kết bằng 1 câu đọng lại.
   - Câu ngắn, giọng kể ngôi thứ 2 ("hãy thử lặn xuống…"). Số liệu phải đúng sự thật.
   - Viết số và đơn vị BẰNG CHỮ để giọng AI đọc đúng ("chín mét", "năm mươi ki lô mét một giờ", "năm hai nghìn không trăm mười bảy"); hình minh hoạ sẽ hiện số dạng chữ số.
3. Báo người dùng đường dẫn kịch bản + 2 cách tạo giọng (bên dưới), rồi chờ hoặc làm tiếp lệnh 2 nếu họ muốn luôn.

## Giọng đọc
- Cách A (mặc định, miễn phí): `tts.ps1 -Dir <DU_AN>` → `giong/cau001.wav…` + `giong/timeline.json` (khớp từng câu chính xác). Giọng `Microsoft An` (nam). Thêm `-Rate 1.1` để đọc nhanh hơn.
- Cách B (giọng hay hơn): người dùng tự tạo bằng tool giọng AI (Voice11go, ElevenLabs, CapCut…) từ `kich_ban.txt`, lưu thành `DU_AN<n>/giong.mp3` (hoặc .wav). Engine tự chia thời gian phụ đề theo độ dài câu. Nếu có cả hai thì `giong/timeline.json` được ưu tiên → xoá thư mục `giong` khi muốn dùng giọng riêng.
- KHÔNG tự tải/cài app giọng đọc lạ (.exe có mật khẩu giải nén…) cho người dùng.

## Lệnh 2: `video DU_AN<n>`
1. Kiểm tra `kich_ban.txt`; chưa có giọng → chạy `tts.ps1`.
2. Lấy danh sách câu (từ `giong/timeline.json`, hoặc tách kich_ban theo dấu . ! ? và xuống dòng), đánh số từ 0.
3. Viết `DU_AN<n>/canh.js` (mẫu: DU_AN1 cá voi sát thủ ở cuối file). Mỗi cảnh 1–3 câu (~5–10 giây), chọn kiểu khớp nội dung, đổi kiểu liên tục cho sinh động:
   | type | dùng khi | tham số |
   |---|---|---|
   | `tieu_de` | mở đầu | icon, text, phu |
   | `bieu_tuong` | ý chung, địa điểm, sự kiện | tieu_de, icon hoặc icons[], text, phu |
   | `so_lieu` | 1 con số ấn tượng (đếm chạy) | tieu_de, icon, so, don_vi, nhan |
   | `so_sanh` | so sánh nhiều thứ (thanh ngang) | tieu_de, don_vi, noi_bat, muc[{ten,gia_tri,icon}] |
   | `thap` | chuỗi thức ăn / thứ bậc | tieu_de, tang[] (trên→dưới), noi_bat |
   | `thuoc_do` | độ sâu/độ cao/nhiệt độ chạy dần | tieu_de, icon, tu, den, don_vi, nhan_so, moc[{gia_tri,nhan}], toi_dan, text |
   | `danh_sach` | 2–8 ý song song (thẻ) | tieu_de, muc[{icon,text}] |
   | `trich_dan` | câu chốt, chữ hiện từng từ | text (bọc *từ* để tô màu) |
   | `doi_dau` | A vs B | tieu_de, trai/phai {icon,ten,thong_so[]} |
   | `ket` | kết + nút đăng ký | icon, text, phu |
   `from` = chỉ số câu bắt đầu cảnh. Icon = emoji (Segoe UI Emoji). Chữ trên hình ngắn (≤ 8 từ cho text, ≤ 15 từ cho phu).
   Theme theo chủ đề: biển/sâu thẳm `#020b18→#06304d` bubble; vũ trụ `#02010a→#140a33` star; lịch sử/sa mạc `#1a0f05→#3d2410` dust; lửa/núi lửa `#140302→#3a0d05` ember. `mood`: bi_an | hung_trang | tuoi_sang.
4. Dựng & kiểm tra:
   - Copy `engine.html` → `DU_AN<n>/index.html`; chạy nền `server.ps1 -Root <DU_AN>` (cổng 8765).
   - Mở http://localhost:8765/index.html trong trình duyệt tích hợp, hiện pane (`show_pane preview`), `await window.ready`, gọi `contact()` → ảnh lưới tất cả cảnh; xem kỹ vài cảnh bằng `preview(t)` (đặt viewport 1280x720). Sửa chữ tràn/đè phụ đề rồi tải lại.
   - Reset viewport về desktop, tải lại trang, chạy `render()` KHÔNG await (vd `render().then(r=>window.OUT=r)`), giữ pane hiển thị; dựng theo thời gian thực (video 3 phút ≈ 3 phút). Xong thì `window.OUT` = "video/video.mp4 saved …".
   - Dừng server (gọi http://localhost:8765/quit hoặc dừng tác vụ nền). Báo đường dẫn `DU_AN<n>/video/video.mp4`.
5. Ghi chú:
   - MP4 của MediaRecorder là dạng phân mảnh, không ghi tổng thời lượng (trình phát chỉ thấy ~9 giây, không tua được). `render()` đã tự vá bằng `fixMp4()` (ghi thời lượng vào mvhd/tkhd/mdhd + chèn mehd). File cũ chưa vá: mở index.html, `fixMp4(await (await fetch('video/video.mp4')).arrayBuffer(), TOTAL+1.3)` rồi POST lên `/save?name=video/video.mp4`.
   - Kiểm tra thành phẩm: mở http://localhost:8765/video/video.mp4 (server hỗ trợ Range nên tua được), xem `duration`, tua tới giữa video và chụp màn hình.
   - Nếu YouTube/TikTok vẫn báo lỗi file thì mở CapCut xuất lại. Muốn 9:16 thì dùng skill `lam-video-viral`.
   - Đã chạy thử 2026-12-05: "Sự đáng sợ của cá voi sát thủ" → 27 câu, 21 cảnh, video 2:23, 67 MB, 1920x1080 H.264/AAC.
