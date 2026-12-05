---
name: lam-video-viral
description: Quy trình làm video viral (TikTok 9:16 / YouTube 16:9) bằng Claude Code trên PC - chọn ngách đang win ở nước ngoài rồi bê về thị trường Việt, viết kịch bản theo công thức đối thủ, tạo giọng đọc, tự edit + render video có nhạc, SFX, phụ đề, màu theo mood. Dùng khi người dùng nhờ làm video, viết kịch bản video, làm video bán hàng/gắn link TikTok, hoặc nói "làm video".
---

# Làm video viral (học từ kênh Thanh Hải - Learn AI, video YbTrHaAN2uE)

## 1. Chọn ngách / format
- Tìm format đang WIN ở nước ngoài: kênh mới (ít video, 9–22 video) mà đã hàng chục nghìn sub, video vài triệu view trong 1–2 tuần; có 3–4 kênh cùng win thì format đang hot thật.
- Đừng làm lại ở thị trường gốc (không cạnh tranh nổi). Bê format sang thị trường chưa ai làm (Việt Nam, Nhật, Hàn, Đức, Pháp…) – thường 1–2 tuần sau format sẽ lan sang, ai làm trước thì đi đầu.
- Với video bán hàng TikTok: tìm video cùng sản phẩm đang nhiều tim/view, xem hook, cảnh, CTA của họ (đã làm với "cây lau nhà tự vắt": hook nghi ngờ "có xịn không?", giá sốc, trả lời comment "mua đúng link", hướng dẫn sử dụng).

## 2. Viết kịch bản bằng "master prompt"
- KHÔNG chép kịch bản đối thủ. Học CÔNG THỨC: hook → mở bài → thân bài → kết bài, rồi áp vào chủ đề mới.
- Bước 1: hỏi ngôn ngữ/thị trường. Tạo 35 tiêu đề mới dựa trên công thức tiêu đề đối thủ (vd đối thủ "What if your IQ was 500" → mình "Nếu bạn có IQ 1000 thì sao?").
- Bước 2: người dùng chọn 1 tiêu đề (hoặc đưa chủ đề sẵn) → viết kịch bản.
- Độ dài: video kể chuyện YouTube giai đoạn đầu 3–8 phút (thường ~5 phút) để tiết kiệm token; chỉ kéo dài 20+ phút khi format đã chứng minh win. TikTok bán hàng: 15–30 giây.
- Hook kiểu kể chuyện ngôi thứ 2, câu ngắn, chi tiết đời thường ("Bà nội làm rơi chiếc đài cũ… bạn nhìn 3 giây rồi sửa bằng cây kẹp tóc").
- Viết số/viết tắt theo cách đọc để giọng AI không đọc sai (vd "IQ" → "ai kiu", "360°" → "ba trăm sáu mươi độ").

## 3. Giọng đọc
- Dùng tool giọng AI / nhân bản giọng (video gốc dùng genmax.io), chọn giọng Việt, để thông số mặc định, tải file audio về.
- Trên máy này (không cần cài gì): Windows có giọng `vi-VN An` (giọng NAM) qua WinRT → chạy `tts.ps1` trong thư mục skill (sửa mảng `$lines`). Nhân vật nữ thì nên nhắc người dùng thay giọng nữ (CapCut text-to-speech / genmax).
- Tạo 1 thư mục riêng cho mỗi video, bỏ audio + ảnh/clip vào đó để Claude đọc và edit.

## 4. Edit tự động – hỏi người dùng các thông số (dùng AskUserQuestion)
1. Ngôn ngữ chữ/phụ đề.
2. Tỉ lệ: TikTok/Reels/Shorts **9:16**, YouTube ngang **16:9**.
3. Độ phân giải: 720p hoặc 1080p (khuyên 1080p cho TikTok; KHÔNG làm 2K/4K – xuất rất lâu, tốn token).
4. Âm thanh: (a) nhạc tự tạo + SFX, (b) chỉ SFX, (c) không (tự edit).
5. Phụ đề chạy theo giọng: bật / tắt.
6. Bảng màu theo mood: vàng ấm (ấm áp, gia đình), xanh lá (tươi, sức khoẻ), tím/hồng (tình yêu), đen-hồng u tối (chuyện bí ẩn, dark), đỏ-vàng (Tết, sale).
Sau đó dựng bản xem trước (ảnh nhiều khung) → người dùng duyệt/sửa → render và lưu vào chính thư mục đó.

## 5. Công cụ render trên máy này (đã kiểm chứng 2026-12-05)
- Máy KHÔNG có ffmpeg, KHÔNG có python. Dùng cách: `studio-template.html` (canvas 1080x1920 + WebAudio + MediaRecorder xuất MP4 H.264/AAC) chạy trong trình duyệt tích hợp, phục vụ bởi `server.ps1` (HttpListener localhost:8765, POST /save lưu file vào thư mục).
- Chạy: copy template + audio + ảnh vào thư mục video → chạy `server.ps1 -Root <thư mục>` nền → mở http://localhost:8765/studio.html → JS `await render()`.
- Template có sẵn: camera zoom/lia (Ken Burns) + rung tay, chữ pop-up viền dày, hoa đào rơi, giọt nước, lấp lánh, badge 360°, nút CTA "LINK Ở GIỎ HÀNG", nhạc ngũ cung tự tạo, whoosh/pop/ding/splash, tự giảm nhạc khi có giọng. Sửa mảng `S` (mốc cảnh), `cams`, `VOICE_AT`, chữ trong `frame()`.
- Ảnh tĩnh chỉ cho chuyển động máy quay; muốn nhân vật cử động thật cần tool AI image-to-video (Kling, Hailuo, CapCut) rồi ghép.
- MP4 từ MediaRecorder có header thời lượng sai (fragmented) nhưng phát đủ; nếu TikTok báo lỗi thì mở CapCut xuất lại.

## 6. Đăng TikTok
- Đăng bằng Claude in Chrome (có file_upload) khi người dùng đã đăng nhập TikTok trong Chrome; trình duyệt tích hợp chưa đăng nhập và không tải file lên được.
- Luôn bật nhãn "Nội dung do AI tạo" nếu dùng nhân vật AI. Gắn sản phẩm cần tài khoản TikTok Shop Affiliate. Giờ đăng tốt: 11–12h, 20–22h.
- Luôn cho người dùng xem lại caption/sản phẩm và xin đồng ý trước khi bấm Đăng.
