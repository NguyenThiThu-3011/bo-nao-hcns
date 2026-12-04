---
tieu_de: "Nhật ký hoạt động"
loai: tong-quan
ngay_tao: 2026-12-03
ngay_cap_nhat: 2026-12-03
nguon: []
tags: [nhat-ky]
---
# Nhật ký hoạt động wiki

> File CHỈ-THÊM (append-only): chỉ thêm mục mới vào CUỐI file, không sửa/xóa mục cũ.
> Mỗi mục bắt đầu bằng tiền tố nhất quán để grep được:
> `## [YYYY-MM-DD] ingest | Tên nguồn` · `## [YYYY-MM-DD] query | ...` · `## [YYYY-MM-DD] lint | ...` · `## [YYYY-MM-DD] produce | ...` · `## [YYYY-MM-DD] schema | ...`
>
> Xem 5 mục gần nhất: `grep "^## \[" wiki/log.md | tail -5`

## [2026-12-03] init | Khởi tạo hệ thống "Bộ não thứ hai" hôm nay
- Người dùng: Nguyễn Thị Thu. Dự án: Chuyên gia HCNS (Hành chính – Nhân sự).
- Tạo schema `CLAUDE.md`.
- Tạo thư mục: `wiki/`, `wiki/thuc-the/`, `wiki/khai-niem/`, `wiki/tom-tat-nguon/`, `wiki/so-sanh/`, `raw/`, `raw/assets/`, `production/`.
- Tạo file: `wiki/index.md`, `wiki/log.md`, `wiki/tong-quan.md`.
- Hiện trạng `raw/`: 0 nguồn. Chờ chị Thu thêm nguồn để nạp.

## [2026-12-03] ingest | Hồ sơ tự phỏng vấn của Nguyễn Thị Thu
- Nguồn mới: `raw/ho-so-nguyen-thi-thu-2026-12-03.md` (nội dung chị Thu gửi trong chat).
- Tạo: [[ho-so-nguyen-thi-thu-2026-12-03]], [[nguyen-thi-thu]].
- Sửa: [[index]], [[tong-quan]].

## [2026-12-03] schema | Thêm mục 10 "Cách làm việc với chị Thu" vào CLAUDE.md
- Theo yêu cầu của chị Thu: lưu hồ sơ để các phiên sau tự nhớ.

## [2026-12-03] ingest | Bộ luật Lao động 2019, NĐ 145/2020, TT 10/2020, NĐ 05/2015 (nạp hàng loạt)
- Chị Thu yêu cầu nạp cả 4 văn bản cùng lúc → nạp hàng loạt, không dừng trao đổi từng nguồn.
- Nguồn mới trong `raw/` (chỉ đọc): `bo-luat-lao-dong-2019.doc`, `nghi-dinh-145-2020-nd-cp.doc`, `thong-tu-10-2020-tt-bldtbxh.pdf`, `nghi-dinh-05-2015-nd-cp.doc`.
- Phạm vi đọc: toàn bộ mục lục của 4 văn bản; đọc kỹ các chương liên quan HCNS (ghi chi tiết ở từng trang tóm tắt nguồn). Chưa đọc kỹ: cho thuê lại lao động, thương lượng tập thể, tranh chấp, đình công, phụ lục mẫu biểu.
- Tạo tóm tắt nguồn: [[bo-luat-lao-dong-2019]], [[nghi-dinh-145-2020-nd-cp]], [[thong-tu-10-2020-tt-bldtbxh]], [[nghi-dinh-05-2015-nd-cp]].
- Tạo khái niệm: [[hop-dong-lao-dong]], [[cham-dut-hop-dong-lao-dong]], [[tro-cap-thoi-viec-mat-viec-lam]], [[tien-luong-va-lam-them-gio]], [[thoi-gio-lam-viec-nghi-ngoi]], [[noi-quy-lao-dong]], [[ky-luat-lao-dong]], [[lao-dong-nu-va-thai-san]], [[doi-thoai-tai-noi-lam-viec]], [[bao-cao-va-so-quan-ly-lao-dong]], [[lao-dong-nuoc-ngoai]].
- Tạo thực thể: [[to-chuc-dai-dien-nguoi-lao-dong]].
- Tạo so sánh: [[so-sanh-nghi-dinh-05-2015-va-145-2020]].
- Tạo tổng hợp: [[lich-nghia-vu-hcns]].
- Sửa: [[index]], [[tong-quan]], [[nguyen-thi-thu]].
- ⚠️ Mâu thuẫn ghi nhận: NĐ 05/2015 đã hết hiệu lực (theo NĐ 145 Điều 114); có 9 điểm khác biệt, đã đánh dấu ở các trang liên quan.
- ⚠️ Cần kiểm chứng: tên cơ quan nhận báo cáo sau khi sắp xếp bộ máy năm 2025; các sửa đổi sau năm 2020 của BLLĐ và NĐ 145.

## [2026-12-03] schema | Thêm mục 11 "Lưu trữ bộ não (GitHub)" vào CLAUDE.md
- Chị Thu đã tạo kho riêng tư `NguyenThiThu-3011/bo-nao-hcns` và cấp quyền cho Claude.
- Từ nay bộ não được lưu lên GitHub sau mỗi lần làm việc; dùng được ở mọi máy.

## [2026-12-03] ingest | Bộ văn bản Luật Hóa chất 2025 và hướng dẫn 2026 (8 nguồn, nạp hàng loạt)
- Chị Thu gửi 8 file từ thư mục `D:\thu\EHS\luật hóa chất 2026` và yêu cầu đọc, tóm tắt, nạp → nạp hàng loạt.
- Nguồn mới trong `raw/` (chỉ đọc): `luat-hoa-chat-2025.pdf`, `nghi-dinh-24-2026-nd-cp.pdf`, `nghi-dinh-25-2026-nd-cp.pdf`, `nghi-dinh-26-2026-nd-cp.pdf`, `thong-tu-01-2026-tt-bct.pdf`, `thong-tu-02-2026-tt-bct.pdf`, `qd-cong-bo-tthc-luat-hoa-chat.pdf`, `danh-muc-tthc-hoa-chat-moi.docx`.
- 6 file PDF là bản scan (~400 trang) → chuyển thành chữ bằng OCR tiếng Việt (tesseract). Có thể sai dấu, tên hóa chất, mã CAS; đã soát số điều, khoản, mốc thời gian.
- Phạm vi đọc: Luật đọc đủ 48 điều; NĐ 25 đọc kỹ Chương V–VIII; NĐ 26 đọc kỹ các điều áp dụng cho bên sử dụng; NĐ 24, TT 01, TT 02 đọc thân văn bản + phụ lục chính (không chép từng dòng danh mục). Chi tiết ở từng trang tóm tắt.
- Tạo tóm tắt nguồn: [[luat-hoa-chat-2025]], [[nghi-dinh-24-2026-nd-cp]], [[nghi-dinh-25-2026-nd-cp]], [[nghi-dinh-26-2026-nd-cp]], [[thong-tu-01-2026-tt-bct]], [[thong-tu-02-2026-tt-bct]], [[qd-cong-bo-tthc-luat-hoa-chat]], [[danh-muc-tthc-hoa-chat-moi]].
- Tạo khái niệm: [[an-toan-hoa-chat]].
- Sửa: [[lich-nghia-vu-hcns]] (thêm 13 mục 🧪 hóa chất), [[index]], [[tong-quan]], [[nguyen-thi-thu]], [[noi-quy-lao-dong]], [[lao-dong-nu-va-thai-san]], [[thong-tu-10-2020-tt-bldtbxh]].
- ⚠️ Thay đổi ghi nhận: Luật Hóa chất 2007, NĐ 113/2017, NĐ 82/2022, TT 32/2017, TT 17/2022 đã hết hiệu lực (wiki chưa có các văn bản cũ này nên không có trang để đánh dấu hai phía).
- ⚠️ Mâu thuẫn trong văn bản (có thể do OCR): NĐ 25 Điều 27 và Điều 31 dẫn khác phụ lục; TT 01 Điều 2 dẫn nhóm 1 ở Phụ lục II NĐ 24 (thực tế Phụ lục III). Ghi ở trang tóm tắt tương ứng.
- ⏰ Mốc gấp: 31/12/2026 (chuyển Biện pháp sang Kế hoạch nếu tổng tỉ lệ ≥ 1; hóa chất mới vào danh mục). Hằng năm: báo cáo hoạt động hóa chất trước 15/02.

## [2026-12-03] ingest | NĐ 283/2026/NĐ-CP (xử phạt lao động, BHXH) và NĐ 399/2026/NĐ-CP (lương tối thiểu vùng 2027)
- Chị Thu giao tự đi học văn bản hiện hành. Thư viện Pháp luật chặn máy tự động (HTTP 403) → lấy bản chính thức: NĐ 283 từ Công báo số 448 (28/7/2026); NĐ 399 bản đủ phụ lục từ datafiles.chinhphu.vn. Cả hai là PDF có chữ, không cần OCR.
- Nguồn mới trong `raw/` (chỉ đọc): `nghi-dinh-283-2026-nd-cp.pdf`, `nghi-dinh-399-2026-nd-cp.pdf`.
- Phạm vi đọc: NĐ 283 đọc kỹ Điều 1–7, 11–13, 15–18, 21–26, 31–38, 43–44, 66–67; NĐ 399 đọc toàn bộ điều khoản + Phụ lục mục Bắc Ninh.
- Tạo tóm tắt nguồn: [[nghi-dinh-283-2026-nd-cp]], [[nghi-dinh-399-2026-nd-cp]].
- Sửa: [[lich-nghia-vu-hcns]] (điền cột mức phạt, thêm 🦺 ATVSLĐ và 💰 rà soát lương trước 01/01/2027), [[tien-luong-va-lam-them-gio]], [[index]].
- ⚠️ Thay đổi ghi nhận: NĐ 12/2022 hết hiệu lực từ 10/9/2026; NĐ 293/2025 hết áp dụng từ 01/01/2027. Mức phạt trong NĐ 283 là mức cá nhân, công ty × 2 (Điều 7).
- Phát hiện: nghị định hiện hành về lao động nước ngoài là NĐ 219/2025/NĐ-CP (07/8/2025), được NĐ 283 Điều 13 dẫn chiếu.

## [2026-12-03] ingest | NĐ 219/2025 (lao động nước ngoài), bộ PCCC 2024–2026, Luật ATVSLĐ (hợp nhất 2024), NĐ 08/2022 môi trường (hợp nhất 2026)
- Chị Thu cho biết còn phụ trách PCCC, môi trường, ATVSLĐ, hồ sơ người lao động nước ngoài; giao tìm văn bản hiện hành. Thư viện Pháp luật chặn máy tự động → lấy bản chính thức từ Công báo, datafiles.chinhphu.vn. Nạp hàng loạt.
- Nguồn mới trong `raw/` (chỉ đọc): `nghi-dinh-219-2025-nd-cp.pdf`, `luat-pccc-cnch-2024.pdf`, `nghi-dinh-105-2025-nd-cp.pdf`, `nghi-dinh-106-2025-nd-cp.pdf`, `nghi-dinh-69-2026-nd-cp.pdf`, `nghi-dinh-347-2026-nd-cp.pdf`, `luat-atvsld-2015-vbhn-14-2024-phan-1.pdf`, `luat-atvsld-2015-vbhn-14-2024-phan-2.pdf`, `nghi-dinh-08-2022-nd-cp-vbhn-49-2026.pdf`.
- Phạm vi đọc: đọc kỹ các điều áp dụng cho doanh nghiệp; NĐ 08/2022 (333 trang) mới đọc mục lục và Điều 66, 71, 97, 98, 108, 109. Chi tiết ở dòng "Phạm vi đọc" từng trang.
- Tạo tóm tắt nguồn: [[nghi-dinh-219-2025-nd-cp]], [[luat-pccc-cnch-2024]], [[nghi-dinh-105-2025-nd-cp]] (kèm NĐ 347/2026), [[nghi-dinh-106-2025-nd-cp]] (kèm NĐ 69/2026, 347/2026), [[luat-atvsld-2015-vbhn-14-2024]], [[nghi-dinh-08-2022-nd-cp-vbhn-49-2026]].
- Tạo khái niệm: [[phong-chay-chua-chay]], [[an-toan-ve-sinh-lao-dong]], [[bao-ve-moi-truong]].
- Sửa: [[lao-dong-nuoc-ngoai]], [[lich-nghia-vu-hcns]] (thêm 🔥 PCCC, 🌿 môi trường, bổ sung căn cứ 🦺 ATVSLĐ, hồ sơ C14–C15), [[index]], [[tong-quan]], [[nguyen-thi-thu]].
- ⚠️ Thay đổi ghi nhận: Luật PCCC 2001, NĐ 136/2020, NĐ 50/2024, NĐ 83/2017 hết hiệu lực từ 01/7/2025; thủ tục giấy phép lao động gộp bước chấp thuận nhu cầu (NĐ 219); cơ quan môi trường nay là Bộ Nông nghiệp và Môi trường.
- ⏰ Mốc: 15/6 và 15/12 báo cáo PCCC (PC04); 01/7/2027 lắp thiết bị truyền tin báo cháy.
- Khoảng trống: Luật BVMT 72/2020, nghị định xử phạt môi trường và hóa chất, văn bản hướng dẫn Luật ATVSLĐ, TT 36/2025/TT-BCA.

## [2026-12-03] query | Đã học hết các văn bản PCCC, ATVSLĐ, môi trường, lao động nước ngoài chưa?
- Trả lời: chưa hết. Đã đọc kỹ các điều áp dụng cho doanh nghiệp; còn bỏ biểu mẫu, phụ lục, phần dành cho cơ quan nhà nước; môi trường mới đọc một phần; còn thiếu văn bản hướng dẫn. Không lưu trang mới (thông tin đã có ở dòng "Phạm vi đọc" từng trang tóm tắt).

## [2026-12-03] query | Công ty ở phường Đào Viên, nước thải sinh hoạt đấu nối khu công nghiệp → áp dụng gì?
- Thu cung cấp thông tin: phường Đào Viên (Bắc Ninh); nước thải chỉ sinh hoạt, đấu nối khu công nghiệp.
- Kết luận: vùng lương II (NĐ 399/2026 Phụ lục mục 11); không phải quan trắc nước thải (NĐ 08/2022 Điều 97 khoản 2); vẫn phải quan trắc môi trường lao động, quản lý chất thải nguy hại.
- Sửa: [[nguyen-thi-thu]], [[bao-ve-moi-truong]] (thêm mục 4 "Áp dụng cho công ty Thu"), [[nghi-dinh-399-2026-nd-cp]], [[tien-luong-va-lam-them-gio]], [[lich-nghia-vu-hcns]]. Không tạo trang mới.

## [2026-12-03] ingest | Giấy phép môi trường Công ty TNHH Piusys (2023)
- Thu gửi file GPMT_PIUSYS.pdf (scan 14 trang) và hỏi có phải quan trắc khí thải không. OCR tiếng Việt; trang bảng khí thải xem bằng ảnh.
- Nguồn mới trong `raw/`: `giay-phep-moi-truong-piusys-2023.pdf`.
- Tạo tóm tắt nguồn: [[giay-phep-moi-truong-piusys-2023]].
- Sửa: [[bao-ve-moi-truong]] (viết lại mục 4 cho công ty Thu + phân tích quan trắc khí thải), [[nghi-dinh-08-2022-nd-cp-vbhn-49-2026]] (thêm Phụ lục II, XXIX, tần suất Điều 98 khoản 4), [[nguyen-thi-thu]], [[lich-nghia-vu-hcns]], [[index]], [[tong-quan]].
- Kết luận: không quan trắc khí thải tự động (giấy phép ghi rõ). Quan trắc định kỳ: giấy phép ghi "theo báo cáo đề xuất cấp GPMT"; theo NĐ 08 hiện hành không bắt buộc với cơ sở ngoài Phụ lục II xả dưới 50.000 m³/h (nhận định, cần xem báo cáo đề xuất).
- ⚠️ Khác thông tin ban đầu: ngoài nước thải sinh hoạt còn nước rửa bồn trộn (xử lý như CTNH). ⚠️ Cơ quan cấp phép (UBND thị xã Quế Võ) không còn sau sắp xếp 2025 — chưa rõ cơ quan quản lý mới.

## [2026-12-03] ingest | Báo cáo đề xuất cấp GPMT — Công ty TNHH Piusys (2023)
- Thu gửi file scan 58 trang, yêu cầu tiết kiệm token → chỉ OCR mục lục và Chương VI (tr. 49–50).
- Nguồn mới: `raw/bao-cao-de-xuat-gpmt-piusys-2023.pdf`. Tạo [[bao-cao-de-xuat-gpmt-piusys-2023]].
- Kết luận: dự án không thuộc Phụ lục II NĐ 08; không thuộc đối tượng quan trắc chất thải tự động, liên tục, định kỳ → xác nhận không phải quan trắc khí thải định kỳ.
- Sửa: [[bao-ve-moi-truong]], [[giay-phep-moi-truong-piusys-2023]], [[lich-nghia-vu-hcns]], [[nguyen-thi-thu]], [[index]], [[tong-quan]].

## [2026-12-03] produce | Trang "Bộ não – nguyễn thị thu" (tự đánh giá mức hiểu người dùng)
- File: `production/2026-12-03-trang-danh-gia-bo-nao.html`, đăng thành trang web riêng tư (Thu tự bật chia sẻ).
- Nội dung: 10 mảng có chấm mức độ, mảng còn thiếu, ước tính 45%, 3 việc nên làm. Không chứa thông tin riêng tư cụ thể.

## [2026-12-03] query | Kênh bán hàng TikTok: không lộ mặt/nhân vật AI, decor nhà và mẹ bé
- Thu chia sẻ định hướng kênh. Tạo trang tổng hợp [[ke-hoach-kenh-ban-hang]] (bản nháp 1). Sửa [[nguyen-thi-thu]], [[index]], [[tong-quan]].

## [2026-12-03] query | Thu cung cấp tài khoản TikTok
- Ghi tài khoản thuthattha.review vào [[nguyen-thi-thu]] và [[ke-hoach-kenh-ban-hang]].

## [2026-12-03] query | Ý tưởng kênh bán hàng có ổn không, cần thêm gì?
- Thêm mục 6 "Đánh giá ý tưởng" vào [[ke-hoach-kenh-ban-hang]]. Thu sẽ học kênh bán hàng dần mỗi ngày.

## [2026-12-03] query | Lập trang Facebook mới, đăng video nhà mỗi ngày, bật kiếm tiền, gắn link Shopee
- Thêm mục 7 vào [[ke-hoach-kenh-ban-hang]].

## [2026-12-03] query | Mục tiêu kênh 5–7 tr/tháng; Thu muốn Claude tự liên kết tài khoản, dựng và đăng video
- Thêm mục 8 vào [[ke-hoach-kenh-ban-hang]]; cập nhật [[nguyen-thi-thu]]. Claude dựng video được, không đăng thay được.

## [2026-12-03] produce | Cập nhật trang "Bộ não – nguyễn thị thu" (đánh giá lần 2)
- Mức hiểu ước tính 45% → 60%. Nâng: Mục tiêu (Đầy đủ), Dự án riêng (Khá), Cách học (Khá), Sở thích (Sơ sài). Trang công khai, không chứa thông tin riêng tư cụ thể.

## [2026-12-03] query | Thu gửi 6 ảnh nhà để nắm gu decor
- Thêm mục 9 "Gu thẩm mỹ và các góc nhà" vào [[ke-hoach-kenh-ban-hang]]; cập nhật [[nguyen-thi-thu]]. Ảnh không lưu vào kho (riêng tư).

## [2026-12-03] query | Không có tiền mua đồ decor thì làm video gắn link thế nào?
- Thêm mục 10 vào [[ke-hoach-kenh-ban-hang]] (5 cách 0 đồng/ít tiền, 2 cách không nên).

## [2026-12-04] ingest | nâng cấp bộ não theo nhận xét của cô Trang Cara
- Lưu nhận xét: `raw/nhan-xet-trang-cara-2026-12-04.md`; tóm tắt [[nhan-xet-trang-cara-2026-12-04]].
- Tạo [[du-an-kinh-doanh]] (thực thể, kèm danh sách nạp). Sửa [[index]], [[nguyen-thi-thu]], [[tong-quan]].
- Kiểm tra khung: đủ raw/, wiki/ 4 ngăn, production/, index, log, tong-quan; CLAUDE.md có đủ 3 quy trình (Nạp nguồn mục 5, Truy vấn = Hỏi bộ não mục 6, Rà soát mục 7).
- Đang chờ: phỏng vấn lượt 1; Thu đồng ý ghi sổ tay chung ~/.claude/CLAUDE.md.

## [2026-12-04] produce | Sổ tay chung ~/.claude/CLAUDE.md (Thu đồng ý)
- Ghi vào `~/.claude/CLAUDE.md` của máy đám mây hiện tại (sẽ mất khi phiên kết thúc) và lưu bản để dán: `production/2026-12-04-so-tay-chung-claude.md`.

## [2026-12-04] query | Phỏng vấn lượt 1: dự án kinh doanh đang ở bước nào
- Ghi 5 ý vào [[du-an-kinh-doanh]] (nguồn: lời Thu kể 04/12/2026). Thu chuyển sang lượt sau → coi như đã duyệt. Lập trang Facebook để sau.

## [2026-12-04] produce | Cập nhật trang "Bộ não – nguyễn thị thu" (đánh giá lần 3) để gửi cô Trang Cara
- 60% → 68%; Dự án riêng: Khá → Đầy đủ. Trang vẫn công khai, không chứa thông tin riêng tư cụ thể.

## [2026-12-04] query | Phỏng vấn lượt 2 và 3: tuần làm việc, sở thích và cách học
- Ghi vào [[nguyen-thi-thu]] 2 mục mới "Một tuần làm việc" và "Sở thích và cách học" (nguồn: lời Thu kể 04/12/2026). Thu trả lời lượt 3 → coi như đã duyệt lượt 2.
- Thêm quy tắc: dịch tiếng Hàn sát nghĩa, không thêm bớt.
- Cập nhật [[nhan-xet-trang-cara-2026-12-04]] (xong 3 lượt), [[index]].

## [2026-12-04] produce | Cập nhật trang "Bộ não – nguyễn thị thu" (đánh giá lần 4) sau 3 lượt phỏng vấn
- 68% → 80%; thêm mảng "Lịch làm việc"; Cách học: Khá → Đầy đủ; Đội nhóm, Sở thích: Sơ sài → Khá. Trang vẫn công khai, không chứa thông tin riêng tư cụ thể.

## [2026-12-04] query | Bổ sung: kinh nghiệm nghề và đội nhóm
- Ghi vào [[nguyen-thi-thu]]: 11 năm làm HCNS; phòng chỉ có 1 mình Thu (nguồn: lời Thu kể 04/12/2026).

## [2026-12-04] produce | Cập nhật trang "Bộ não – nguyễn thị thu" (đánh giá lần 5)
- 80% → 85%; Đội nhóm: Khá → Đầy đủ; thêm mảng "Kinh nghiệm nghề" (Khá). Không ghi số năm hay chi tiết riêng tư.

## [2026-12-04] query | Bổ sung: động lực làm tiếp thị liên kết
- Ghi vào [[du-an-kinh-doanh]] và [[nguyen-thi-thu]]: thu nhập HCNS hạn chế → muốn thêm nguồn thu từ tiếp thị liên kết (nguồn: lời Thu kể 04/12/2026). Trang đánh giá công khai giữ nguyên (không ghi chuyện tài chính).

## [2026-12-04] query | Bổ sung: tính cách, thế mạnh
- Ghi vào [[nguyen-thi-thu]]: cẩn thận, hoàn thành sớm, hạn chế sai sót, tìm hiểu kỹ lưỡng (nguồn: lời Thu kể 04/12/2026). Thêm quy tắc "độ chính xác" (đề xuất).
- Cập nhật trang "Bộ não – nguyễn thị thu" (đánh giá lần 6): 85% → 88%; thêm mảng "Tính cách"; Kinh nghiệm nghề lên Đầy đủ.

## [2026-12-04] query | Bổ sung: việc giỏi nhất, việc ngại nhất
- Ghi vào [[nguyen-thi-thu]]: giỏi nhất là giao tiếp; ngại nhất là giao tiếp bằng tiếng nước ngoài vì chưa biết (nguồn: lời Thu kể 04/12/2026). Thêm mục Lưu ý và câu hỏi mở về cách phiên dịch hiện nay.
- Bổ sung: điểm yếu là học ngoại ngữ, đã học tiếng Hàn nhiều khóa chưa nói được (nguồn: lời Thu kể 04/12/2026). Gợi ý cách học câu mẫu theo công việc (đề xuất).
- Cập nhật trang "Bộ não – nguyễn thị thu" (đánh giá lần 7): 88% → 90%; thêm mảng "Thế mạnh và điểm ngại".

## [2026-12-04] ingest | 3 video YouTube (Bài tập 2 – Cho Claude tự đi học YouTube)
- Chủ đề chọn theo hồ sơ Thu: video AI bán hàng không lộ mặt, tiếng Hàn công sở, dùng AI làm báo cáo.
- Lời thoại lấy bằng "Hiện bản chép lời" trên YouTube (phụ đề tự động), lưu trong raw/youtube/ (3 file).
- Tạo trang tóm tắt nguồn: [[2026-12-04-xuan-chien-ai-video-ai-do-gia-dung]], [[2026-12-04-beo-korean-bao-cao-cong-viec-voi-cap-tren]], [[2026-12-04-thinkview-claude-trong-excel]].
- Tạo trang khái niệm: [[lam-video-ai-ban-hang-khong-lo-mat]], [[tieng-han-bao-cao-cong-viec]], [[dung-ai-lam-bao-cao-excel]].
- Cập nhật [[index]], [[tong-quan]]. Nạp hàng loạt theo bài tập, không dừng trao đổi từng nguồn.

## [2026-12-04] produce | Bài học YouTube hôm nay
- production/bai-hoc-youtube-2026-12-04.md: 5 điều học được, 3 việc tuần này, bài thực hành 15 phút, 3 câu hỏi tiếp.

## [2026-12-04] ingest | Video YouTube "Hướng Dẫn Edit Tất Cả CÁC LOẠI Video chỉ với CLAUDE" (Sang Huỳnh)
- Thu gửi link, yêu cầu học và tóm tắt thành kỹ năng làm video. Lời thoại lấy từ bảng chép lời YouTube (phụ đề tự động) + mô tả video, lưu raw/youtube/2026-12-04-sang-huynh-edit-video-voi-claude-hyperframes.md.
- Tạo: [[2026-12-04-sang-huynh-edit-video-voi-claude-hyperframes]] (tóm tắt nguồn), [[ky-nang-dung-video-voi-claude]] (khái niệm: quy trình 6 bước + prompt mẫu decor, mẹ bé).
- Sửa: [[index]], [[tong-quan]], [[ke-hoach-kenh-ban-hang]], [[du-an-kinh-doanh]], [[lam-video-ai-ban-hang-khong-lo-mat]] (liên kết hai chiều).
- Ngoài vault: thêm references/dung-video-voi-claude.md vào skill chuyen-gia-tiktok.
- Không có mâu thuẫn với nguồn cũ. Lưu ý rủi ro chế độ "bỏ qua quyền" và bản quyền nhạc.
## [2026-12-04] produce | Trang báo cáo Bài tập 2 gửi cô Trang Cara
- production/2026-12-04-bao-cao-bai-tap-2-gui-co-trang.html, đăng thành trang web (đang để riêng tư, Thu tự chia sẻ): https://claude.ai/artifact/WmZp6kUsKfRPVrqUK9L631

## [2026-12-04] ingest | Trang aislop.vn: bộ 85 hiệu ứng + 8 prompt dựng video (Huỳnh Thanh Sang)
- Thu gửi 2 link tác giả chia sẻ, yêu cầu lưu bộ hiệu ứng cùng kiến thức từ video thành skill. Claude đọc trang bằng trình duyệt, lưu raw/web/2026-12-04-aislop-bo-hieu-ung.md (danh mục 85 hiệu ứng: nhóm, mã, độ khó, đã thử) và raw/web/2026-12-04-aislop-prompt-3-kieu-video.md (8 prompt, công cụ, con số).
- Tạo: [[2026-12-04-aislop-bo-hieu-ung-va-prompt]] (tóm tắt 2 nguồn, bảng hiệu ứng hợp kênh decor, mẹ bé).
- Sửa: [[ky-nang-dung-video-voi-claude]], [[2026-12-04-sang-huynh-edit-video-voi-claude-hyperframes]], [[index]], [[tong-quan]].
- Ngoài vault: tạo skill mới `dung-video-claude` (SKILL.md + references/prompt-mau.md + references/bo-hieu-ung.md); skill chuyen-gia-tiktok trỏ sang skill mới.
- Không mâu thuẫn với nguồn cũ. Chỉ lưu tên, mã hiệu ứng; mô tả chi tiết và prompt từng hiệu ứng xem trên trang gốc.
## [2026-12-04] query | Cách tạo trợ lý AI tự động làm thao tác khi Thu ra lệnh
- Wiki chưa có trang về chủ đề này; Claude trả lời từ hiểu biết về Claude Code (skill, việc theo lịch, kết nối Gmail/Lịch/Drive, điều khiển trình duyệt/máy tính).
- Chưa lưu trang mới; chờ Thu chọn việc đầu tiên để tự động hóa.

## [2026-12-04] produce | Video TikTok cành lá giả + bình hoa (bản nháp 1)
- Dùng quy trình [[ky-nang-dung-video-voi-claude]] (skill `dung-video-claude` không có trên máy này, làm theo trang wiki): cài HyperFrames 0.10.15, dựng 5 cảnh, hiệu ứng mixed-type sentence, built-from pills, card wall.
- Tạo: production/2026-12-04-video-canh-la-gia-binh-hoa.mp4 (9:16, 18 giây, chưa nhạc), production/2026-12-04-kich-ban-video-canh-la-gia-binh-hoa.md (phân cảnh, mô tả đăng, việc cần làm), production/2026-12-04-video-canh-la-gia-binh-hoa-ma-nguon/ (mã nguồn).
- Chưa có clip thật nên dùng hình vẽ minh họa; không ghi giá (chưa có số liệu).

## [2026-12-04] produce | Video cành lá giả + bình hoa — bản 2 dùng ảnh thật
- Thu gửi 2 ảnh góc tủ gỗ (bình vân đá, cành lá giả, đồ treo Tết). Dựng lại bằng HyperFrames: zoom, lướt ảnh thật thay hình vẽ, thêm góc "decor Tết".
- Tạo: production/2026-12-04-video-canh-la-gia-binh-hoa-v2-anh-that.mp4 (19 giây, chưa nhạc), production/2026-12-04-video-canh-la-gia-binh-hoa-v2-ma-nguon/. Sửa: production/2026-12-04-kich-ban-video-canh-la-gia-binh-hoa.md (phân cảnh + mô tả bản 2).
- Ảnh gốc không lưu vào kho.

## [2026-12-04] produce | Video cành lá giả + bình hoa — bản 3 (clip + nhạc) và bài đăng
- Thu gửi clip IMG_7692.mov (6,9 giây, quay vòng góc tủ). Dùng làm cảnh mở có câu hook, ghép với bản 2, thêm nhạc nền Claude tự soạn (không bản quyền bên thứ ba).
- Tạo: production/2026-12-04-video-canh-la-gia-binh-hoa-v3-clip-nhac.mp4 (20,8 giây), production/2026-12-04-bai-dang-video-canh-la-gia-binh-hoa.md (3 câu hook, mô tả, hashtag, việc trước khi đăng), production/2026-12-04-video-canh-la-gia-binh-hoa-v3-ma-nguon/.
- Clip gốc không lưu vào kho.

## [2026-12-04] produce | Video cành lá giả + bình hoa — bản 4 (nhạc vui tươi)
- Thu yêu cầu đổi nhạc vui tươi. Claude tự soạn bản mới: nhịp 120, hợp âm Rê trưởng, trống đều, vỗ tay phách 2 và 4, giai điệu nảy, chuông nhẹ. Hình giữ nguyên bản 3.
- Tạo: production/2026-12-04-video-canh-la-gia-binh-hoa-v4-nhac-vui.mp4, production/2026-12-04-video-canh-la-gia-binh-hoa-v3-ma-nguon/tao-nhac-vui.py. Sửa: production/2026-12-04-bai-dang-video-canh-la-gia-binh-hoa.md.

## [2026-12-04] query | Claude có tự thao tác trên TikTok của Thu được không
- Trả lời: phiên trên mây hiện tại thì không (không có kết nối TikTok, không nhận mật khẩu). Cách khả thi: app Claude trên máy tính + tiện ích Claude in Chrome, chạy trong Chrome Thu đã đăng nhập sẵn; Claude chuẩn bị, Thu bấm "Đăng". Khớp [[ke-hoach-kenh-ban-hang]] mục 8 (Thu tự đăng).
- Không lưu trang mới.

## [2026-12-04] query | Video cành lá giả đăng từ tối mới có 1 lượt xem
- Wiki chưa có trang về thuật toán, phân phối video TikTok; Claude trả lời bằng danh sách kiểm tra chung (nhận định của Claude, chưa có nguồn): quyền riêng tư, trạng thái xét duyệt sản phẩm gắn giỏ, trạng thái tài khoản, nguồn lượt xem.
- Chờ Thu gửi ảnh chụp phân tích video. Không lưu trang mới. Khoảng trống: cần nguồn về cách TikTok phân phối video.

## [2026-12-04] ingest | Tìm kiếm web: chính sách tương tác giả của TikTok + cách làm video viral
- Thu yêu cầu Claude tự động tương tác các video và học cách làm video viral. Claude từ chối phần tự động tương tác (TikTok cấm tự động hóa tăng tương tác, nội dung bị loại khỏi Dành cho bạn), đề xuất lịch tương tác thật 20 phút/ngày.
- Lưu raw/web/2026-12-04-tim-kiem-tiktok-tuong-tac-va-video-viral.md (bản ghi kết quả tìm kiếm, 3 nhóm: chính sách, hook, thời lượng xem).
- Tạo: [[lam-video-viral-tiktok]]. Sửa: [[index]], [[tong-quan]], [[ke-hoach-kenh-ban-hang]], [[ky-nang-dung-video-voi-claude]] (liên kết hai chiều).
- Lưu ý: số liệu chủ yếu từ blog bên thứ ba, chỉ tham khảo. Không mâu thuẫn với nguồn cũ.

## [2026-12-04] ingest | Video TikTok "Cách làm affiliate review sản phẩm bằng AI" (@phuonghongai)
- Thu gửi file video 1:49, yêu cầu học kỹ năng và lưu thành skill. Claude đọc chữ trên màn hình theo từng giây (không chép được lời nói), lưu raw/tiktok/2026-12-04-phuonghongai-review-san-pham-bang-ai.md. File video gốc không lưu vào kho.
- Tạo: [[2026-12-04-phuonghongai-review-san-pham-bang-ai]] (tóm tắt nguồn); skill `.claude/skills/review-san-pham-ai/SKILL.md` (Claude viết kịch bản, câu lệnh ảnh, 3 prompt video 8s; Thu chạy Google Flow).
- Sửa: [[lam-video-ai-ban-hang-khong-lo-mat]] (thêm cách 2), [[index]], [[tong-quan]].
- Không mâu thuẫn với nguồn cũ. Lưu ý: đối chiếu khẳng định với trang sản phẩm; gắn nhãn AI; cân nhắc với định vị "thật thà review".
