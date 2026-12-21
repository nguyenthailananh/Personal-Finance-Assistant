---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.09 — Danh mục mặc định — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.09](../../frd/expense-tracking-frd.md#39-f109--danh-mục-mặc-định).
> Mẫu định kỳ dùng danh mục đã ẩn vẫn ghi / nhắc: F1.11 (TC-139, TC-141). Đề xuất AI là danh mục đã ẩn: F2.01 (TC-066).

## 1. Luồng chính

#### TC-086 — Tài khoản mới có sẵn 10 danh mục Chi và 5 danh mục Thu

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm bộ danh mục mặc định — người dùng mới phải ghi được giao dịch ngay mà không cần tạo danh mục (DEC-09) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Cần BA cấp: tài khoản vừa tạo, chưa đổi danh mục nào (cách tạo tài khoản chờ Q-01) |
| Truy vết | F1.09 luồng A · US-02 AC-1 · FR-21 · DEC-09 · SCR-06 |
| Sẵn sàng | Chưa — chưa có cách tạo tài khoản mới (Q-01) |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06 | — | Chi có đúng 10 danh mục: Ăn uống, Di chuyển, Mua sắm, Hoá đơn & tiện ích, Nhà ở, Sức khoẻ, Giáo dục, Giải trí, Gia đình & quà tặng, Khác. Thu có đúng 5: Lương, Thưởng, Kinh doanh, Được tặng, Khác |

#### TC-087 — Đổi tên và biểu tượng danh mục mặc định thì hiện ở giao dịch đang dùng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng đặt lại tên danh mục mặc định theo cách mình quen và tên mới áp ở mọi nơi |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch Chi 50.000 đ danh mục "Di chuyển" (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.09 luồng B · US-11 AC-1 · FR-22 · BR-15 · SCR-06, SCR-04, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 bấm vào "Di chuyển" | — | Mở SCR-04 chỉ cho đổi tên và biểu tượng; không có xoá, không đổi loại |
| 2 | Đổi tên, chọn biểu tượng khác, bấm "Lưu" | `"Xăng xe"` · biểu tượng khác biểu tượng đang dùng | Quay về SCR-06; danh mục hiện "Xăng xe" với biểu tượng mới |
| 3 | Mở SCR-01 | — | Giao dịch 50.000 đ hiện danh mục "Xăng xe" với biểu tượng mới |

#### TC-088 — Danh mục mặc định đã ẩn không hiện khi chọn danh mục cho giao dịch mới

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm mục đích của ẩn: danh sách chọn chỉ còn danh mục người dùng thật sự dùng (BR-15) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | "Giải trí" đang hiện |
| Truy vết | F1.09 luồng C · US-11 AC-2 · FR-22 · BR-15 · SCR-06, SCR-03 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 ẩn "Giải trí" | — | SCR-06 hiện "Giải trí" ở trạng thái đã ẩn |
| 2 | Bấm "+" ở SCR-01, mở ô danh mục | — | SCR-03 không có "Giải trí" |

#### TC-089 — Danh mục đã ẩn vẫn hiện ở giao dịch và mẫu định kỳ đã có

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ẩn danh mục không làm giao dịch cũ mất danh mục |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch Chi 150.000 đ danh mục "Giải trí" và mẫu định kỳ ghi chú "Netflix" 260.000 đ danh mục "Giải trí", ngày bắt đầu 05/01/2027 (tạo: qua F1.01 và F1.10; nguồn: FR-05, FR-23) |
| Truy vết | F1.09 bước C3 · US-11 AC-2 · FR-22 · SCR-06, SCR-01, SCR-07, SCR-08 · SRS dòng lỗi 21 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 ẩn "Giải trí" | — | "Giải trí" ở trạng thái đã ẩn |
| 2 | Mở SCR-01 | — | Giao dịch 150.000 đ vẫn hiện danh mục "Giải trí" |
| 3 | Mở SCR-07, bấm vào mẫu "Netflix" | — | SCR-08 vẫn hiện danh mục "Giải trí" |

#### TC-090 — Hiện lại danh mục đã ẩn thì danh mục có lại trong danh sách chọn

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ẩn là thao tác rút lại được |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | "Giải trí" đang ẩn (tạo: ẩn qua F1.09 luồng C; nguồn: FR-22) |
| Truy vết | F1.09 luồng C · US-11 AC-2 · FR-22 · SCR-06, SCR-03 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 hiện lại "Giải trí" | — | "Giải trí" ở trạng thái đang hiện |
| 2 | Bấm "+" ở SCR-01, mở ô danh mục | — | SCR-03 có "Giải trí" |

## 2. Lỗi và ngoại lệ

#### TC-091 — Không có lựa chọn xoá danh mục mặc định

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng bộ danh mục mặc định không bị xoá mất (BR-15) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.09 bước \*a · US-11 AC-3 · FR-22 · BR-15 · SCR-06, SCR-04 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 tìm lựa chọn xoá cho "Ăn uống" | — | Không có lựa chọn xoá; chỉ có đổi tên, đổi biểu tượng, ẩn / hiện |
| 2 | Bấm vào "Ăn uống" | — | SCR-04 chỉ có ô tên và biểu tượng; không có nút xoá |

#### TC-092 — Báo lỗi khi đổi tên danh mục mặc định trùng hoặc quá dài

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng tên mới của danh mục mặc định theo cùng quy tắc với danh mục tự tạo |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.09 bước B4a · US-11 AC-4 · FR-22, FR-18 · MSG-07 · SCR-04 · SRS dòng lỗi 7 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 bấm vào "Di chuyển", đổi tên, bấm "Lưu" | `"Ăn uống"` (trùng danh mục Chi khác) | Hiện MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" tại ô tên; vẫn ở SCR-04 |
| 2 | Sửa tên, bấm "Lưu" | `"A" × 31` (31 ký tự, FR-18) | Hiện MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" tại ô tên; vẫn ở SCR-04 |

#### TC-093 — Không đổi tên danh mục mặc định khi mất mạng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng danh mục giữ nguyên khi lưu thất bại (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | — |
| Truy vết | F1.09 bước B4b · US-11 AC-5 · FR-22 · BR-06 · MSG-05 · SCR-04 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 bấm vào "Di chuyển", đổi tên | `"Xăng xe"` | Ô tên hiện "Xăng xe" |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Bấm "Lưu" | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; vẫn ở SCR-04 |

#### TC-094 — Không ẩn danh mục mặc định khi mất mạng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng trạng thái hiển thị giữ nguyên khi lưu thất bại (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | "Giải trí" đang hiện |
| Truy vết | F1.09 bước C2a · US-11 AC-5 · FR-22 · BR-06 · MSG-05 · SCR-06 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06, tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 2 | Ẩn "Giải trí" | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; "Giải trí" vẫn ở trạng thái đang hiện |
