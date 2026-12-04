---
tieu_de: "Làm video AI bán hàng không lộ mặt"
loai: khai-niem
ngay_tao: 2026-12-04
ngay_cap_nhat: 2026-12-04
nguon:
  - raw/youtube/2026-12-04-xuan-chien-ai-video-ai-do-gia-dung.md
  - raw/tiktok/2026-12-04-phuonghongai-review-san-pham-bang-ai.md
tags: [tiktok, affiliate, video-ai, ban-hang]
---
# Làm video AI bán hàng không lộ mặt

> Cách làm video tiếp thị liên kết (affiliate: gắn link sản phẩm, hưởng hoa hồng) hoàn toàn bằng AI, không cần quay mặt. Hợp với kênh **thuthattha.review** của chị Thu ([[ke-hoach-kenh-ban-hang]]).

## Quy trình 5 bước
1. **Lấy ảnh sản phẩm thật** từ trang bán (càng nhiều góc càng tốt) (nguồn: video Xuân Chiến AI, 0:38; 5:31).
2. **ChatGPT/Claude viết kịch bản** từ ảnh: 30 giây, cấu trúc AIDA (gây chú ý – tạo hứng thú – khơi mong muốn – kêu gọi mua), 4–5 cảnh; mỗi cảnh có câu lệnh tạo ảnh + câu lệnh tạo video + lời thoại (nguồn: như trên, 1:08–4:04).
3. **Tạo ảnh trước** (khung dọc 9:16), nạp ảnh sản phẩm mẫu để AI giữ đúng hàng; giữ **đồng nhất nhân vật, bối cảnh, sản phẩm** (nguồn: như trên, 5:07–6:31).
4. **Biến ảnh thành video**, mỗi cảnh ~6 giây (nguồn: như trên, 6:55).
5. **Ghép bằng CapCut** đúng thứ tự, xuất Full HD; cảnh cuối **chốt: "xem ở giỏ hàng"** (nguồn: như trên, 9:07–10:06).

## Mẫu câu lệnh cho chị Thu (soạn theo quy trình trên)
> "Đây là ảnh [tên sản phẩm decor]. Phân tích sản phẩm và viết kịch bản video TikTok 30 giây theo AIDA, 4 cảnh, mỗi cảnh 6–8 giây. Bối cảnh: phòng khách hiện đại ấm, tông be – nâu gỗ, cây xanh, ánh đèn vàng. Không có người lộ mặt, chỉ thấy tay. Mỗi cảnh ghi: câu lệnh tạo ảnh (9:16), câu lệnh tạo video, lời thoại. Sản phẩm phải giống hệt ảnh mẫu. Cảnh cuối mời xem ở giỏ hàng. Không nói sai công dụng."
(nhận định của Claude: ghép quy trình video + gu nhà của Thu trong [[nguyen-thi-thu]])

## Cách 2 — Người mẫu AI cầm sản phẩm nói lời review (Google Flow)
Nguồn: [[2026-12-04-phuonghongai-review-san-pham-bang-ai]]. Khác cách trên: **Google Flow tạo video có lời thoại luôn**, không cần ghép giọng.
1. Sao chép thông tin sản phẩm → ChatGPT/Claude viết kịch bản 20 giây, hook 3 giây (nguồn: 2026-12-04-phuonghongai-review-san-pham-bang-ai.md, 0:14–0:30).
2. Google Flow, chế độ Hình ảnh (Nano Banana 2): ảnh sản phẩm thật + "cô gái Việt Nam… cầm sản phẩm này, giữ nguyên thiết kế và chữ trên bao bì" (nguồn: như trên, 0:34–0:53).
3. Chia kịch bản thành 3 prompt video 8 giây: giữ sản phẩm trước ngực, không quay cận, kèm lời thoại giọng nữ miền Bắc (nguồn: như trên, 0:54–1:03).
4. Google Flow, chế độ Video, ảnh làm "Thành phần", 9:16, 8s → 3 clip, ghép ~24 giây (nguồn: như trên, 1:04–1:44).
**Đã đóng gói thành skill `review-san-pham-ai`** (`.claude/skills/review-san-pham-ai/SKILL.md` trong kho): gõ `/review-san-pham-ai` kèm thông tin, ảnh sản phẩm.

## Lưu ý
- Chỉ nói đúng thông số có trên trang sản phẩm; không dựng cảnh "vào tận xưởng" nếu không có thật — giữ chữ "thật thà" của kênh (nhận định của Claude).
- Thu nhập "5–10 triệu/tháng" trong video là lời quảng cáo khóa học, chưa kiểm chứng (nguồn: video, 11:18).
- Cần kiểm tra quy định gắn nhãn nội dung AI của TikTok (chưa có nguồn trong wiki).

## Liên quan
- [[2026-12-04-xuan-chien-ai-video-ai-do-gia-dung]] · [[ke-hoach-kenh-ban-hang]] · [[du-an-kinh-doanh]]
- [[2026-12-04-phuonghongai-review-san-pham-bang-ai]] — cách 2: người mẫu AI nói lời review bằng Google Flow
- [[ky-nang-dung-video-voi-claude]] — cách bổ sung: Claude Code + HyperFrames dựng video từ clip tự quay
