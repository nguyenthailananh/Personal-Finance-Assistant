---
type: testcases
feature: expense-tracking
status: draft
updated: 2026-12-23
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.04 — Sửa giao dịch — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.04](../../frd/expense-tracking-frd.md#34-f104--sửa-giao-dịch).
> Kiểm tra form dùng chung với F1.01: MSG-01 (TC-005), MSG-04 (TC-007), đổi loại bỏ chọn danh mục (TC-009). File này chỉ viết phần riêng của sửa.
> **Giao dịch mẫu** dùng ở TC-039, 041, 042, 043, 045 — tạo qua F1.01 (nguồn: FR-05): Chi 50.000 đ "Ăn uống" ghi chú "Cà phê sáng" ngày 20/12/2026.
> **Giao dịch do định kỳ ghi** dùng ở TC-040 (và F1.05 TC-048) — sau 8:00, tạo mẫu ghi chú "Gói cước", 200.000 đ, danh mục "Hoá đơn & tiện ích", chế độ Tự động, ngày bắt đầu hôm nay qua F1.10; app ghi ngay giao dịch của hôm nay (F1.11 bước A1b; nguồn: FR-23, FR-28).

## 1. Luồng chính

#### TC-039 — Lưu thay đổi số tiền và hiện MSG-11

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm luồng sửa cơ bản — người dùng sửa được khoản ghi sai |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch mẫu (xem đầu file) |
| Truy vết | F1.04 bước 1–7 · US-07 AC-1 · FR-12 · MSG-11 · SCR-01, SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Cà phê sáng" ở SCR-01 | — | Mở SCR-02 ở chế độ sửa, điền sẵn 50.000, "Ăn uống" |
| 2 | Sửa số tiền | `65.000` | Ô số tiền hiện 65.000 |
| 3 | Bấm "Lưu" | — | Hiện MSG-11 "Đã cập nhật giao dịch"; mở SCR-01, giao dịch "Cà phê sáng" hiện 65.000 đ |

#### TC-040 — Sửa giao dịch do định kỳ ghi không làm đổi mẫu

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng sửa 1 khoản đã ghi không làm sai các kỳ sau của mẫu (BR-19) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Có giao dịch do định kỳ ghi "Gói cước" 200.000 đ (xem đầu file) |
| Truy vết | F1.04 bước 6a · US-07 AC-2 · FR-12 · BR-19 · MSG-11 · SCR-01, SCR-02, SCR-07, SCR-08 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Gói cước" ở SCR-01, sửa số tiền, bấm "Lưu" | `250.000` | Hiện MSG-11 "Đã cập nhật giao dịch" |
| 2 | Mở SCR-07, bấm vào mẫu "Gói cước" | — | SCR-08 hiện số tiền mẫu vẫn là 200.000 |

## 2. Lỗi và ngoại lệ

#### TC-041 — Báo lỗi và không cập nhật khi sửa số tiền ra ngoài khoảng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng khi sửa, giao dịch đã ghi không bị ghi đè bằng số tiền sai |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch mẫu (xem đầu file) |
| Truy vết | F1.04 bước 5a · US-07 AC-3 · FR-12, FR-03 · MSG-02 · SCR-02 · SRS dòng lỗi 2 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Cà phê sáng" ở SCR-01, sửa số tiền | `500` | Ô số tiền hiện 500 |
| 2 | Bấm "Lưu" | — | Hiện MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" tại ô số tiền; vẫn ở SCR-02; không hiện MSG-11 |

#### TC-042 — Báo chưa chọn danh mục khi đổi loại mà không chọn lại

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng sửa loại Chi → Thu không giữ lại danh mục Chi cũ (BR-02, BR-08) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch mẫu (xem đầu file) |
| Truy vết | F1.04 bước 3a, 5a · US-07 AC-3 · FR-12, FR-15, FR-16 · BR-08 · MSG-03 · SCR-02 · SRS dòng lỗi 3 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Cà phê sáng" ở SCR-01 | — | SCR-02 chế độ sửa, ô danh mục hiện "Ăn uống" |
| 2 | Đổi loại | `Thu` | Ô danh mục trống |
| 3 | Bấm "Lưu" | — | Hiện MSG-03 "Vui lòng chọn danh mục"; không hiện MSG-11 |

#### TC-043 — Không cập nhật khi mất mạng lúc lưu thay đổi

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng thay đổi người dùng vừa sửa không mất khi mạng chập chờn (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Có giao dịch mẫu (xem đầu file) |
| Truy vết | F1.04 bước 5b · US-07 AC-3 · FR-12, FR-06 · BR-06 · MSG-05 · SCR-02 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Cà phê sáng" ở SCR-01, sửa số tiền | `65.000` | Ô số tiền hiện 65.000 |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Bấm "Lưu" | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; form vẫn giữ 65.000; không hiện MSG-11 |

## 3. Giá trị biên

#### TC-044 — Sửa được giao dịch khi hôm nay đã tạo đủ 200 giao dịch

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng giới hạn 200 / ngày chỉ chặn tạo mới, không chặn sửa |
| Loại | Biên |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay tài khoản đã tạo 200 giao dịch nhập tay, trong đó có giao dịch Chi 50.000 đ "Ăn uống" ghi chú "Cà phê sáng" (tạo: thêm 200 giao dịch qua F1.01; nguồn: FR-08, BR-17) |
| Truy vết | F1.04 bước 5 · US-07 AC-4 · FR-12, FR-08 · BR-17 · MSG-11 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Cà phê sáng" ở SCR-01, sửa số tiền | `65.000` | Ô số tiền hiện 65.000 |
| 2 | Bấm "Lưu" | — | Hiện MSG-11 "Đã cập nhật giao dịch"; không hiện MSG-08 |

## 4. Phi chức năng

#### TC-045 — Thông báo cập nhật hiện trong 2 giây

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng biết ngay đã sửa xong |
| Loại | Phi chức năng |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có giao dịch mẫu (xem đầu file) |
| Truy vết | F1.04 bước 7 · US-07 · NFR-03 · MSG-11 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Cà phê sáng" ở SCR-01, sửa số tiền | `65.000` | Ô số tiền hiện 65.000 |
| 2 | Bấm "Lưu", đo thời gian từ lúc bấm tới khi MSG-11 hiện | — | MSG-11 "Đã cập nhật giao dịch" hiện trong ≤ 2 giây |
