---
type: testcases
feature: expense-tracking
status: draft
updated: 2026-12-23
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.05 — Xoá giao dịch — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.05](../../frd/expense-tracking-frd.md#35-f105--xoá-giao-dịch).
> **Giao dịch mẫu** dùng ở TC-046, 047, 049, 050 — tạo qua F1.01 (nguồn: FR-05): Chi 50.000 đ "Ăn uống" ghi chú "Ghi nhầm" ngày 20/12/2026.

## 1. Luồng chính

#### TC-046 — Xoá hẳn giao dịch sau khi xác nhận

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm luồng xoá: có hỏi xác nhận, xoá hẳn và tổng tháng tính lại (BR-09) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch mẫu (xem đầu file); ghi lại tổng chi tháng 12/2026 đang hiện ở SCR-01, gọi là X |
| Truy vết | F1.05 bước 1–5 · US-08 AC-1 · FR-13 · BR-09 · MSG-20, MSG-12 · SCR-02, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Ghi nhầm" ở SCR-01 | — | Mở SCR-02 chế độ sửa, có nút "Xoá giao dịch" |
| 2 | Bấm "Xoá giao dịch" | — | Hiện hộp MSG-20 "Xoá giao dịch này? Bạn không thể khôi phục lại" với [Huỷ] [Xoá] |
| 3 | Chọn [Xoá] | — | Hiện MSG-12 "Đã xoá giao dịch"; mở SCR-01, không còn giao dịch "Ghi nhầm"; tổng chi tháng = X − 50.000 đ |

#### TC-047 — Chọn [Huỷ] ở hộp xác nhận thì giữ giao dịch

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng bấm nhầm "Xoá giao dịch" vẫn rút lại được |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch mẫu (xem đầu file) |
| Truy vết | F1.05 bước 3a · US-08 AC-2 · FR-13 · MSG-20 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Ghi nhầm" ở SCR-01, bấm "Xoá giao dịch" | — | Hiện hộp MSG-20 "Xoá giao dịch này? Bạn không thể khôi phục lại" |
| 2 | Chọn [Huỷ] | — | Hộp đóng; vẫn ở SCR-02 với giao dịch 50.000 "Ăn uống" "Ghi nhầm"; không hiện MSG-12 |

#### TC-048 — Xoá giao dịch do định kỳ ghi không xoá mẫu

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng xoá 1 khoản đã ghi không làm mất mẫu định kỳ (BR-19) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Có giao dịch do định kỳ ghi "Gói cước" 200.000 đ (tạo: như F1.04 đầu file — sau 8:00 tạo mẫu Tự động ngày bắt đầu hôm nay qua F1.10; nguồn: FR-23, FR-28) |
| Truy vết | F1.05 bước 4b · US-08 AC-3 · FR-13 · BR-19 · MSG-12 · SCR-02, SCR-07 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Gói cước" ở SCR-01, bấm "Xoá giao dịch", chọn [Xoá] | — | Hiện MSG-12 "Đã xoá giao dịch" |
| 2 | Mở SCR-07 | — | Mẫu "Gói cước" 200.000 đ vẫn có, kèm ngày đến hạn tiếp theo |

## 2. Lỗi và ngoại lệ

#### TC-049 — Không xoá khi mất mạng lúc xác nhận

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng giao dịch còn nguyên khi xoá thất bại (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Có giao dịch mẫu (xem đầu file) |
| Truy vết | F1.05 bước 4a · US-08 AC-4 · FR-13 · BR-06 · MSG-05 · SCR-02 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Ghi nhầm" ở SCR-01, bấm "Xoá giao dịch" | — | Hiện hộp MSG-20 "Xoá giao dịch này? Bạn không thể khôi phục lại" |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Chọn [Xoá] | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; vẫn ở SCR-02 với giao dịch "Ghi nhầm"; không hiện MSG-12 |

## 3. Phi chức năng

#### TC-050 — Thông báo đã xoá hiện trong 2 giây

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng biết ngay đã xoá xong |
| Loại | Phi chức năng |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có giao dịch mẫu (xem đầu file) |
| Truy vết | F1.05 bước 5 · US-08 · NFR-03 · MSG-12 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Ghi nhầm" ở SCR-01, bấm "Xoá giao dịch" | — | Hiện hộp MSG-20 "Xoá giao dịch này? Bạn không thể khôi phục lại" |
| 2 | Chọn [Xoá], đo thời gian từ lúc bấm tới khi MSG-12 hiện | — | MSG-12 "Đã xoá giao dịch" hiện trong ≤ 2 giây |
