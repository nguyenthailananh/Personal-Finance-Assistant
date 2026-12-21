---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.02 — Xem danh sách giao dịch — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.02](../../frd/expense-tracking-frd.md#32-f102--xem-danh-sách-giao-dịch).
> Bước 4 (dải "Có n khoản chờ xác nhận") kiểm ở F1.11 — đợt 2.

## 1. Luồng chính

#### TC-022 — Hiện giao dịch mới nhất ở đầu, nhóm theo ngày, kèm tổng tháng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm màn hình chính: thứ tự, nhóm ngày, tổng thu / chi và cách hiện số tiền — người dùng nắm tình hình chi tiêu qua màn này |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026; tháng 12/2026 có đúng 3 giao dịch: Chi 50.000 đ "Ăn uống" ngày 20/12/2026, Chi 1.200.000 đ "Mua sắm" ngày 21/12/2026, Thu 15.000.000 đ "Lương" ngày 05/12/2026 (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.02 bước 1–3 · US-04 AC-1 · FR-09 · NFR-10 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở tab Giao dịch (SCR-01) | — | Thứ tự nhóm ngày: 21/12/2026 (Mua sắm 1.200.000 đ), 20/12/2026 (Ăn uống 50.000 đ), 05/12/2026 (Lương 15.000.000 đ); đầu danh sách: tổng thu 15.000.000 đ, tổng chi 1.250.000 đ |

#### TC-023 — Bấm vào một giao dịch mở thẳng form sửa

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm lối vào sửa / xoá giao dịch từ danh sách |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch Chi 50.000 đ "Ăn uống" ghi chú "Cà phê sáng" trong tháng đang xem (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.02 bước 5 · US-04 AC-2 · FR-12 · SCR-01, SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Cà phê sáng" ở SCR-01 | — | Mở SCR-02 ở chế độ sửa, điền sẵn 50.000, "Ăn uống", "Cà phê sáng"; có nút "Xoá" |

#### TC-024 — Hiện MSG-29 khi tài khoản chưa có giao dịch nào

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm màn trống lần đầu dùng — hướng người dùng ghi khoản đầu tiên |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Tài khoản chưa có giao dịch nào (tạo: xoá hết giao dịch qua F1.05; nguồn: FR-13) |
| Truy vết | F1.02 bước 3a · US-04 AC-3 · FR-09 · MSG-29 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở tab Giao dịch (SCR-01) | — | Hiện MSG-29 "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên"; tổng thu 0 đ, tổng chi 0 đ |

#### TC-025 — Tháng đang xem trống thì không hiện thông báo khi tài khoản có giao dịch ở tháng khác

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng MSG-29 chỉ dành cho tài khoản chưa từng ghi gì, không hiện nhầm khi chỉ tháng này trống (Q-21) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026; tài khoản chỉ có 1 giao dịch Chi 50.000 đ "Ăn uống" ngày 15/11/2026 (tạo: xoá hết giao dịch qua F1.05, thêm 1 giao dịch qua F1.01; nguồn: FR-13, FR-05) |
| Truy vết | F1.02 bước 3b · US-04 AC-5 · FR-09 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở tab Giao dịch (SCR-01), đang xem tháng 12/2026 | — | Danh sách trống; tổng thu 0 đ, tổng chi 0 đ; không hiện MSG-29 hay thông báo nào |

## 2. Lỗi và ngoại lệ

#### TC-026 — Báo mất mạng và không hiện dữ liệu cũ khi mở danh sách

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng không nhìn số liệu cũ mà tưởng là mới (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Có giao dịch Chi 50.000 đ "Ăn uống" trong tháng đang xem (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.02 bước 2a · US-04 AC-4 · FR-09 · BR-06 · MSG-05 · SCR-01 · SRS dòng lỗi 22 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 2 | Mở tab Giao dịch (SCR-01) | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại" kèm nút "Thử lại"; không hiện giao dịch 50.000 đ hay tổng tháng |

#### TC-027 — Bấm "Thử lại" khi có mạng lại thì danh sách hiện

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng tự thoát được tình trạng mất mạng mà không phải mở lại app |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Có giao dịch Chi 50.000 đ "Ăn uống" trong tháng đang xem (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.02 bước 2a2 · US-04 AC-4 · FR-09 · BR-06 · MSG-05 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Tắt mạng thiết bị, mở tab Giao dịch | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại" kèm nút "Thử lại" |
| 2 | Bật lại mạng | — | Thiết bị có mạng |
| 3 | Bấm "Thử lại" | — | Danh sách hiện giao dịch 50.000 đ "Ăn uống" và tổng thu / tổng chi của tháng |

## 3. Phi chức năng

#### TC-028 — Danh sách giao dịch hiện trong 2 giây

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm tốc độ màn hình được mở nhiều nhất |
| Loại | Phi chức năng |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có giao dịch trong tháng đang xem (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.02 bước 3 · US-04 · NFR-02 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở tab Giao dịch, đo thời gian từ lúc bấm tới khi danh sách hiện | — | Danh sách và tổng tháng hiện trong ≤ 2 giây |
