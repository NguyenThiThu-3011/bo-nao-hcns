# Nguồn: Trang web "Tạo Video Bằng AI Với Claude Code: Quảng Cáo, Website, Talking Head (Miễn Phí)" — aislop.vn

- Link: http://aislop.vn/prompt/3-kieu-video-bang-claude-hyperframes/
- Tác giả: Huỳnh Thanh Sang (kênh YouTube Sang Huỳnh | Dân Code Dùng AI). Trang đi kèm video https://www.youtube.com/watch?v=zmnjXAlCPEU
- Thu gửi link ngày 2026-12-04 (tác giả ghi: "Toàn bộ hiệu ứng và prompt mình có chia sẻ ở đây, mọi người có thể tham khảo và áp dụng thử"). Claude đọc trang bằng trình duyệt cùng ngày.

## Con số thật (theo trang)
| Con số | Ý nghĩa |
|---|---|
| ~9 phút | video quảng cáo giày; chỉnh lần 2 mất khoảng 9 phút nữa |
| ~15 phút | video giới thiệu website; chỉnh theo video mẫu thêm khoảng 12 phút |
| ~30 phút | render bản đầu video talking head, tùy cấu hình máy |
| 15–20 lần | góp ý để video talking head ra bản ưng ý |

## 8 prompt tác giả dùng (dán lần lượt vào Claude Code, thay phần [ ])
1. **Cài công cụ (Node.js + HyperFrames):** Kiểm tra máy mình có Node.js và HyperFrames chưa. Chưa có thì cài giúp mình, có rồi thì thôi.
2. **Video quảng cáo sản phẩm:** Hãy dùng HyperFrames tạo video quảng cáo cho [sản phẩm], clip quay sẵn mình để trong thư mục. Tham khảo hiệu ứng của video mẫu đính kèm, nếu cần xác nhận gì thì hỏi lại mình nhé.
3. **Chỉnh quảng cáo lần 2:** Hãy thêm hiệu ứng chuyển cảnh mượt mà hơn, dùng nhạc sôi động và phối chữ vào video.
4. **Video giới thiệu website:** Dùng HyperFrames tạo video quảng cáo cho website [website], nhấn mạnh vào [điều muốn nhấn mạnh].
5. **Chỉnh website theo video mẫu:** Hãy mượn ý tưởng từ những video mẫu này, rồi áp dụng vào video của mình. Thêm sound effect cho hiệu ứng thêm chân thật.
6. **Video talking head:** Dựa trên video quay mặt, video quay màn hình và file ghi âm trong thư mục, hãy dựng video talking head. Dùng các hiệu ứng [tên hiệu ứng] trên aislop.vn. Kịch bản: [dán kịch bản]. Làm storyboard cho mình duyệt trước khi dựng. Nếu cần xác nhận gì thì cứ hỏi mình nhé.
7. **Góp ý theo từng giây:** Mình đã xem hết bản này. Sửa giúp mình theo từng mốc thời gian sau: [góp ý theo từng giây]. Sửa xong thì render lại bản mới giúp mình nhé.
8. **Đóng gói thành skill:** Bạn đã học được gì khi dựng video này? Đóng gói lại thành một skill tên [tên skill], để lần sau mình chỉ cần gọi /[tên skill] kèm video hoặc hình ảnh.

## Công cụ (theo trang)
- App Claude trên máy tính (tab Code), tài khoản Pro trở lên. Bản web tính credit riêng nên dễ hết giữa chừng.
- HyperFrames (bộ skill giúp Claude dựng video từ code), cần có Node.js.
- CapCut trên máy tính: không bắt buộc, nên dùng cho video dài.
- Video mẫu tải từ Pinterest, cùng loại sản phẩm và cùng khung dọc hay ngang.
- Tên hiệu ứng lấy trên aislop.vn.

## 4 điều cần nhớ (theo trang)
1. Chỉ cần Claude và HyperFrames, không phải mua thêm bộ skill nào.
2. Đưa tư liệu thật (hình ảnh, video, website) và gọi đúng tên hiệu ứng, đừng chỉ bảo "làm cho đẹp".
3. Góp ý thật cụ thể: khung hình nào, giây nào, hiệu ứng nào chưa ưng.
4. Ưng cách dựng nào thì bảo Claude đóng gói ngay thành skill để dùng lại.
