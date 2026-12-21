---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.01 — Thêm giao dịch — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.01](../../frd/expense-tracking-frd.md#31-f101--thêm-giao-dịch).

## 1. Luồng chính

#### TC-001 — Mở form thêm với loại Chi và ngày hôm nay

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm giá trị mặc định của form; mặc định sai làm người dùng ghi nhầm loại hoặc ngày ở khoản chi phổ biến nhất |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026 |
| Truy vết | F1.01 bước 1–2 · US-01 AC-1 · FR-01, FR-02 · SCR-01, SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01 | — | Mở SCR-02 ở chế độ thêm: loại = Chi, ngày = 21/12/2026; số tiền, danh mục, ghi chú, ảnh đều trống |

#### TC-002 — Lưu khoản chi khi nhập đủ thông tin hợp lệ

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm luồng ghi giao dịch cơ bản nhất; hỏng chỗ này người dùng không ghi được khoản nào |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 1–9 · US-01 AC-2 · FR-05 · BR-04 · MSG-10 · SCR-01, SCR-02, SCR-03 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01 | — | Mở SCR-02: loại = Chi, ngày = hôm nay |
| 2 | Nhập số tiền và ghi chú | `50.000` · `"Cà phê sáng"` | Ô hiện giá trị vừa nhập |
| 3 | Mở ô danh mục, chọn danh mục ở SCR-03 | `"Ăn uống"` | Quay về SCR-02, ô danh mục hiện "Ăn uống" |
| 4 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công" cùng 2 nút [Về danh sách] [Thêm khoản khác] |

#### TC-003 — Giao dịch vừa lưu nằm trong nhóm ngày và tổng chi tháng tăng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng khoản vừa ghi phản ánh ngay vào danh sách và tổng tháng — người dùng dựa vào số này để biết đã tiêu bao nhiêu |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026 |
| Truy vết | F1.01 bước 10 · US-01 AC-2 · FR-05, FR-09 · MSG-10 · SCR-01, SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-01, ghi lại tổng chi tháng 12/2026 đang hiện | — | Thấy tổng chi, gọi là X |
| 2 | Bấm "+", nhập số tiền, chọn danh mục | `50.000` · `"Ăn uống"` | Form đủ dữ liệu |
| 3 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công" |
| 4 | Bấm [Về danh sách] | — | Mở SCR-01; giao dịch 50.000 đ "Ăn uống" nằm trong nhóm ngày 21/12/2026; tổng chi tháng = X + 50.000 đ |

#### TC-004 — [Thêm khoản khác] mở lại form trống

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ghi nhiều khoản liên tiếp không mang dữ liệu khoản trước sang khoản sau |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 9a · US-01 AC-2 · FR-05 · MSG-10 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, ghi chú, chọn danh mục | `50.000` · `"Cà phê sáng"` · `"Ăn uống"` | Form đủ dữ liệu |
| 2 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công" |
| 3 | Bấm [Thêm khoản khác] | — | Mở SCR-02 ở chế độ thêm: loại = Chi, ngày = hôm nay; số tiền, danh mục, ghi chú trống |

## 2. Lỗi và ngoại lệ

#### TC-005 — Báo lỗi khi để trống số tiền

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app không lưu giao dịch không có số tiền và chỉ đúng ô cần sửa |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 6a · US-01 AC-3 · FR-03 · MSG-01 · SCR-02 · SRS dòng lỗi 1 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, chọn danh mục, để trống số tiền | `"Ăn uống"` | Ô số tiền trống, ô danh mục hiện "Ăn uống" |
| 2 | Bấm "Lưu" | — | Hiện MSG-01 "Vui lòng nhập số tiền" tại ô số tiền; form vẫn giữ "Ăn uống"; không hiện MSG-10 |

#### TC-006 — Báo lỗi khi số tiền dưới 1.000 đ hoặc có phần lẻ

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app chặn số tiền ngoài khoảng cho phép và số tiền không nguyên — sai số tiền làm sai mọi báo cáo |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 6b · US-01 AC-3 · FR-03 · MSG-02 · SCR-02 · SRS dòng lỗi 2 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, chọn danh mục | `500` · `"Ăn uống"` | Form có dữ liệu |
| 2 | Bấm "Lưu" | — | Hiện MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" tại ô số tiền; form giữ nguyên; không hiện MSG-10 |
| 3 | Sửa số tiền, bấm "Lưu" | `1.500,5` | Hiện MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" tại ô số tiền; không hiện MSG-10 |

#### TC-007 — Báo lỗi khi chọn ngày ở tương lai

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng không ghi được khoản chưa phát sinh (BR-05) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026 |
| Truy vết | F1.01 bước 6c · US-01 AC-4 · FR-04 · BR-05 · MSG-04 · SCR-02 · SRS dòng lỗi 4 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, chọn danh mục | `50.000` · `"Ăn uống"` | Form đủ dữ liệu |
| 2 | Chọn ngày | `22/12/2026` | Ô ngày hiện 22/12/2026 |
| 3 | Bấm "Lưu" | — | Hiện MSG-04 "Không thể chọn ngày trong tương lai"; không hiện MSG-10 |

#### TC-008 — Báo lỗi khi chưa chọn danh mục

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng mọi giao dịch đều có danh mục — thiếu danh mục làm báo cáo theo danh mục sai (BR-02) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 6d · US-02 AC-3 · FR-15 · BR-02 · MSG-03 · SCR-02 · SRS dòng lỗi 3 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, không chọn danh mục | `50.000` | Ô danh mục trống |
| 2 | Bấm "Lưu" | — | Hiện MSG-03 "Vui lòng chọn danh mục"; form vẫn giữ 50.000; không hiện MSG-10 |

#### TC-009 — Bỏ chọn danh mục khi đổi loại Chi sang Thu

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng không lưu được khoản Thu mang danh mục Chi (BR-08) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 3a · US-02 AC-4 · FR-16 · BR-08 · SCR-02 · SRS dòng lỗi 19 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, mở ô danh mục, chọn danh mục ở SCR-03 | `"Ăn uống"` | Ô danh mục hiện "Ăn uống" |
| 2 | Đổi loại | `Thu` | Ô danh mục trống |

#### TC-010 — Chỉ tạo 1 giao dịch khi bấm "Lưu" nhiều lần liên tiếp

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng bấm vội không sinh giao dịch trùng làm tổng chi bị nhân đôi (BR-07) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026 |
| Truy vết | F1.01 bước 5a · US-01 AC-6 · FR-07 · BR-07 · MSG-10 · SCR-02 · SRS dòng lỗi 10 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, ghi chú, chọn danh mục | `50.000` · `"Thử bấm nhiều lần"` · `"Ăn uống"` | Form đủ dữ liệu |
| 2 | Bấm "Lưu" 3 lần liên tiếp thật nhanh | — | Hiện MSG-10 "Đã lưu giao dịch thành công" một lần |
| 3 | Bấm [Về danh sách] | — | Nhóm ngày 21/12/2026 có đúng 1 giao dịch ghi chú "Thử bấm nhiều lần" |

#### TC-011 — Chặn giao dịch nhập tay thứ 201 trong ngày

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm giới hạn 200 giao dịch / ngày chặn đúng khi đã đủ (BR-17) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay tài khoản đã tạo 200 giao dịch nhập tay (tạo: thêm 200 giao dịch qua F1.01; nguồn: FR-08, BR-17) |
| Truy vết | F1.01 bước 7a · US-01 AC-7 · FR-08 · BR-17 · MSG-08 · SCR-02 · SRS dòng lỗi 8 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, chọn danh mục | `50.000` · `"Ăn uống"` | Form đủ dữ liệu |
| 2 | Bấm "Lưu" | — | Hiện MSG-08 "Bạn đã đạt giới hạn 200 giao dịch"; form giữ nguyên; không hiện MSG-10 |

#### TC-012 — Không lưu giao dịch khi mất mạng lúc bấm "Lưu"

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app không mất dữ liệu người dùng vừa nhập khi mạng chập chờn (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 7b · US-01 AC-5 · FR-06 · BR-06 · MSG-05 · SCR-02 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền | `50.000` | Ô số tiền hiện 50.000 |
| 2 | Mở ô danh mục, chọn danh mục ở SCR-03 | `"Ăn uống"` | Ô danh mục hiện "Ăn uống" |
| 3 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 4 | Bấm "Lưu" | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; form vẫn giữ 50.000 và "Ăn uống"; không hiện MSG-10 |

#### TC-013 — Không giữ bản nháp khi thoát app giữa chừng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app không lưu dở dang khoản người dùng chưa bấm "Lưu" |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | — |
| Truy vết | F1.01 bước \*a · US-01 AC-8 · FR-01 · SCR-01, SCR-02 · SRS dòng lỗi 11 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền và ghi chú | `50.000` · `"Nháp"` | Form có dữ liệu |
| 2 | Thoát hẳn app rồi mở lại | — | App mở SCR-01 |
| 3 | Bấm "+" | — | SCR-02 trống: loại = Chi, ngày = hôm nay; số tiền và ghi chú trống |

## 3. Giá trị biên

#### TC-014 — Lưu được khi số tiền đúng ngưỡng 1.000 đ và 10.000.000.000 đ

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng 2 đầu khoảng số tiền được nhận, không bị chặn nhầm |
| Loại | Biên |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 6b · US-01 AC-3 · FR-03 · MSG-10 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, chọn danh mục | `1.000` · `"Ăn uống"` | Form đủ dữ liệu |
| 2 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công" |
| 3 | Bấm [Thêm khoản khác], nhập số tiền, chọn danh mục | `10.000.000.000` · `"Mua sắm"` | Form đủ dữ liệu |
| 4 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công" |

#### TC-015 — Báo lỗi khi số tiền vượt ngưỡng 1 đơn vị

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ngay sát ngoài 2 đầu khoảng bị chặn |
| Loại | Biên |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 6b · US-01 AC-3 · FR-03 · MSG-02 · SCR-02 · SRS dòng lỗi 2 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, chọn danh mục | `999` · `"Ăn uống"` | Form có dữ liệu |
| 2 | Bấm "Lưu" | — | Hiện MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" tại ô số tiền; không hiện MSG-10 |
| 3 | Sửa số tiền, bấm "Lưu" | `10.000.000.001` | Hiện MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" tại ô số tiền; không hiện MSG-10 |

#### TC-016 — Lưu được giao dịch nhập tay thứ 200 trong ngày

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng giới hạn 200 chặn đúng ngưỡng, không chặn sớm 1 giao dịch |
| Loại | Biên |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay tài khoản đã tạo 199 giao dịch nhập tay (tạo: thêm 199 giao dịch qua F1.01; nguồn: FR-08, BR-17) |
| Truy vết | F1.01 bước 7 · US-01 AC-7 · FR-08 · BR-17 · MSG-10 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền | `50.000` | Ô số tiền hiện 50.000 |
| 2 | Mở ô danh mục, chọn danh mục ở SCR-03 | `"Ăn uống"` | Ô danh mục hiện "Ăn uống" |
| 3 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công"; không hiện MSG-08 |

#### TC-017 — Giao dịch do định kỳ ghi không bị tính vào giới hạn 200

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm cách đếm giới hạn: chỉ đếm giao dịch nhập tay — đếm cả giao dịch định kỳ sẽ chặn nhầm người dùng (BR-17) |
| Loại | Biên |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay đã tạo 199 giao dịch nhập tay và có 1 giao dịch do định kỳ ghi hôm nay (tạo: thêm 199 giao dịch qua F1.01; sau 8:00 tạo mẫu chế độ Tự động, ngày bắt đầu hôm nay qua F1.10 để app ghi ngay — F1.11 bước A1b; nguồn: FR-08, FR-23, FR-28, BR-17) |
| Truy vết | F1.01 bước 7 · US-01 AC-7 · FR-08 · BR-17 · MSG-10 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, chọn danh mục | `50.000` · `"Ăn uống"` | Form đủ dữ liệu |
| 2 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công"; không hiện MSG-08 |

#### TC-018 — Lưu được ghi chú đúng 200 ký tự

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ghi chú dài tối đa vẫn lưu được |
| Loại | Biên |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 3 · US-01 AC-1 · FR-02 · MSG-10 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, ghi chú, chọn danh mục | `50.000` · `"A" × 200` (200 ký tự, FR-02) · `"Ăn uống"` | Ô ghi chú hiện đủ 200 ký tự |
| 2 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công" |

#### TC-019 — Ghi chú 201 ký tự

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app không nhận ghi chú vượt giới hạn 200 ký tự |
| Loại | Biên |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 3 · US-01 AC-1 · FR-02 · SCR-02 |
| Sẵn sàng | Chưa — thiếu cách app xử lý ghi chú quá 200 ký tự |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập ghi chú | `"A" × 201` (201 ký tự, FR-02) | Cần BA cấp: app chặn không cho gõ ký tự thứ 201, hay cho gõ rồi báo lỗi khi lưu (câu thông báo nào) |

## 4. Phi chức năng

#### TC-020 — Thông báo lưu thành công hiện trong 2 giây

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng biết ngay đã lưu, không bấm "Lưu" lại vì tưởng chưa lưu |
| Loại | Phi chức năng |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 9 · NFR-03 · MSG-10 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, chọn danh mục | `50.000` · `"Ăn uống"` | Form đủ dữ liệu hợp lệ |
| 2 | Bấm "Lưu", đo thời gian từ lúc bấm tới khi MSG-10 hiện | — | MSG-10 "Đã lưu giao dịch thành công" hiện trong ≤ 2 giây |

#### TC-021 — Giao dịch đã báo lưu thành công vẫn còn sau khi app tắt đột ngột

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng khi app đã báo "Đã lưu" thì dữ liệu không mất dù app hay máy tắt ngay sau đó |
| Loại | Phi chức năng |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | — |
| Truy vết | F1.01 bước 8–9 · NFR-08 · MSG-10 · SCR-01, SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, ghi chú, chọn danh mục | `50.000` · `"Kiểm tắt đột ngột"` · `"Ăn uống"` | Form đủ dữ liệu |
| 2 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công" |
| 3 | Buộc dừng app ngay, khởi động lại máy, mở app | — | SCR-01 có giao dịch 50.000 đ ghi chú "Kiểm tắt đột ngột" |
