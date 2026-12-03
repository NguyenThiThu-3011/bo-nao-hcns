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
