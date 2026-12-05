---
tieu_de: "Kỹ năng dựng video bằng Claude (Claude Code + HyperFrames)"
loai: khai-niem
ngay_tao: 2026-12-04
ngay_cap_nhat: 2026-12-04
nguon:
  - raw/youtube/2026-12-04-sang-huynh-edit-video-voi-claude-hyperframes.md
  - raw/web/2026-12-04-aislop-bo-hieu-ung.md
  - raw/web/2026-12-04-aislop-prompt-3-kieu-video.md
tags: [video, claude-code, hyperframes, tiktok, quy-trinh, ky-nang]
---
# Kỹ năng dựng video bằng Claude

> Quy trình 6 bước để Claude tự dựng video từ clip điện thoại và ảnh: chuẩn bị tư liệu + video mẫu → prompt (câu lệnh) 4 phần → trả lời câu hỏi của Claude → xem bản nháp hoặc storyboard (bảng phân cảnh) → góp ý cụ thể theo giây → đóng gói thành skill (kỹ năng) dùng lại. Rút từ [[2026-12-04-sang-huynh-edit-video-voi-claude-hyperframes]], áp vào [[ke-hoach-kenh-ban-hang]] của Thu.

## Nội dung chính

### Bước 0 — Cài 1 lần
- App Claude trên máy tính, gói Pro trở lên; chọn chạy trên "máy tính này", chọn **một thư mục riêng** chứa clip (nguồn: 2026-12-04-sang-huynh-edit-video-voi-claude-hyperframes.md, 00:48–02:12).
- Nhắn Claude: *"Kiểm tra máy đã có Node.js và HyperFrames chưa, chưa có thì cài giúp mình."* (nguồn: như trên, 02:47).
- CapCut: không bắt buộc với video ngắn (nguồn: như trên, 01:33).

### Bước 1 — Chuẩn bị tư liệu
| Thứ cần có | Ghi chú |
|---|---|
| Clip tự quay bằng điện thoại | Chưa cắt cũng được (nguồn: như trên, 04:01) |
| 1 video mẫu mình thích | Cùng loại sản phẩm, cùng khung dọc 9:16. "Tìm đúng mẫu là xong một nửa việc" (nguồn: như trên, 04:25; 07:29) |
| Ảnh chụp màn hình, link sản phẩm | Với video giới thiệu web/sản phẩm (nguồn: như trên, 07:51) |
| Kịch bản, file ghi âm | Với video có lời nói (nguồn: như trên, 12:47) |

Mẹo: làm ngược — tìm mẫu trước, rồi quay đúng các góc trong mẫu (nguồn: như trên, 04:18).

### Bước 2 — Prompt 4 phần + câu chốt
**Công thức**: Tư liệu ở đâu + Làm video gì + Theo mẫu nào + Yêu cầu gì + **"Nếu cần xác nhận gì thì hỏi lại mình."** (nguồn: như trên, 04:42–05:11)

### Bước 3 — Trả lời câu hỏi của Claude
Claude sẽ hỏi lại: có chữ không, nhạc gì, giọng đọc hay chỉ nhạc, chọn kịch bản nào (nguồn: như trên, 05:20; 09:28–09:45). Trả lời đúng ý mình, ngắn gọn.

### Bước 4 — Xem bản nháp / storyboard
- Video ngắn (quảng cáo, giới thiệu sản phẩm): Claude làm thẳng ra video, ~9–15 phút một bản (nguồn: như trên, 06:23; 10:03).
- Video dài, có lời nói: bảo Claude làm **storyboard trước**, duyệt 2–3 lần rồi mới dựng (nguồn: như trên, 14:36–15:37).

### Bước 5 — Góp ý cụ thể
| ❌ Đừng nói | ✅ Nên nói |
|---|---|
| "Làm cho đẹp hơn" | "Giây 3–5: đổi sang chuyển cảnh **pull back**; giây 8 thêm chữ 'Chỉ 89k'" |
| "Nhạc chưa hay" | "Dùng nhạc sôi động hơn, cắt cảnh khớp nhịp" |
| "Sửa chỗ nói vấp" | "Giây 0:42–0:45 nói lặp, cắt bỏ" (Claude không nghe được như người) |
Gọi **đúng tên hiệu ứng** (card wall, pull back, built from pills…) (nguồn: như trên, 14:18–14:35; 16:17–16:35; 18:17). Video ngắn thường 1–2 vòng; video quay mặt có thể 15–20 vòng (nguồn: như trên, 16:35).

### Bước 6 — Đóng gói thành skill
Khi ưng: *"Bạn đã học được gì khi làm video này? Hãy đóng gói thành skill tên `video-decor-nha` để lần sau mình chỉ cần gọi tên."* Lần sau gõ `/video-decor-nha` kèm clip (nguồn: như trên, 17:13–17:32).

## Bộ hiệu ứng và prompt (aislop.vn)
Tác giả chia sẻ **85 hiệu ứng dựng sẵn** (5 nhóm) và **8 prompt** theo từng bước (nguồn: 2026-12-04-aislop-bo-hieu-ung.md; 2026-12-04-aislop-prompt-3-kieu-video.md). Mẹo: prompt gọi hiệu ứng kèm link `https://aislop.vn/bo-hieu-ung/[mã]/` để Claude tự xem clip mẫu và `spec.md` rồi dựng cho giống nhịp. Danh mục, hiệu ứng hợp kênh Thu: [[2026-12-04-aislop-bo-hieu-ung-va-prompt]].

**Đã đóng gói thành skill `dung-video-claude`** (quy trình 6 bước + 8 prompt + 85 hiệu ứng + prompt chỉnh cho decor, mẹ bé). Lần sau Thu chỉ cần nói "dựng video …" hoặc gõ `/dung-video-claude`.

## Áp dụng cho kênh của Thu (nhận định của Claude)
Kênh của Thu: decor nhà và mẹ bé, **không lộ mặt** ([[ke-hoach-kenh-ban-hang]]). Hợp nhất là **dạng 1 (quảng cáo sản phẩm)**; dạng 3 (quay mặt) không cần.

**Prompt mẫu 1 — video sản phẩm decor:**
> Dùng HyperFrames tạo video TikTok dọc 9:16, dài 15–20 giây, giới thiệu chiếc đèn ngủ gỗ ở góc phòng ngủ. Clip mình quay để trong thư mục `den-ngu/`. Tham khảo hiệu ứng và nhịp của video mẫu `mau.mp4`. Câu đầu trên màn hình: "Góc phòng ngủ 200k mà sang". Có chữ, nhạc nhẹ nhàng, ấm. Nếu cần xác nhận gì thì hỏi lại mình.

**Prompt mẫu 2 — video mẹ bé:**
> Dùng HyperFrames tạo video dọc 9:16 khoảng 20 giây "Soạn đồ đi sinh: 5 món nên mua". Ảnh và clip trong thư mục `do-di-sinh/`, mỗi món 1 cảnh, chữ tên món + giá. Theo phong cách video mẫu `mau.mp4`. Nếu cần xác nhận gì thì hỏi lại mình.

**Nhịp làm:** quay dồn cuối tuần 7 sản phẩm × vài clip → mỗi sản phẩm 1 prompt → đóng gói skill sau video thứ 2–3 → các video sau chỉ gọi skill.

**So với [[lam-video-ai-ban-hang-khong-lo-mat]]:** cách đó AI *tạo* cảnh từ ảnh sản phẩm (không cần có hàng); cách này Claude *dựng* từ clip Thu tự quay (hàng thật, góc nhà thật). Có hàng trong tay → dùng cách này cho chân thật; chưa có hàng → dùng cách kia (nhận định của Claude).

## Mâu thuẫn / Lưu ý
- ⚠️ Video gốc khuyên bật **"bỏ qua quyền"**. Chỉ bật khi làm trong thư mục riêng chứa clip; **không** bật khi mở thư mục bộ não hay tài liệu công ty (nhận định của Claude).
- Video mẫu chỉ để Claude **học phong cách**; không ghép cảnh của người khác vào video mình — Facebook không trả tiền cho nội dung không nguyên bản ([[ke-hoach-kenh-ban-hang]], mục 7).
- Nhạc: dùng nhạc trong thư viện thương mại của TikTok/CapCut cho video bán hàng; mình không chắc nhạc Claude tự tìm có được dùng thương mại (nhận định của Claude).
- Gắn nhãn nội dung có dùng AI khi TikTok yêu cầu ([[ke-hoach-kenh-ban-hang]], mục 5).
- Hiện bộ não đã phân công "Claude dựng video bằng ffmpeg" ([[ke-hoach-kenh-ban-hang]], mục 8). HyperFrames là cách thêm motion graphics đẹp hơn; hai cách không mâu thuẫn.

## Câu hỏi mở
- Máy của Thu render một video 20 giây mất bao lâu? → thử 1 video.
- Có cần cài HyperFrames trên máy này không? Thu quyết.

## Liên quan
- [[skill-lam-video-viral]] · [[skill-video-tu-dong]] — 2 skill đã cài sẵn
- [[2026-12-04-sang-huynh-edit-video-voi-claude-hyperframes]] · [[2026-12-04-aislop-bo-hieu-ung-va-prompt]] · [[lam-video-ai-ban-hang-khong-lo-mat]] (cách khác: AI tạo ảnh, video từ ảnh sản phẩm, không cần quay) · [[ke-hoach-kenh-ban-hang]] · [[du-an-kinh-doanh]] · [[nguyen-thi-thu]]
