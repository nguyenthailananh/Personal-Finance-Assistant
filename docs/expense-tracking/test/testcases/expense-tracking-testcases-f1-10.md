---
type: testcases
feature: expense-tracking
status: draft
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
  - docs/expense-tracking/diagrams/expense-tracking-states.md
---

# F1.10 — Giao dịch định kỳ (tạo / sửa / xoá mẫu) — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.10](../../frd/expense-tracking-frd.md#310-f110--giao-dịch-định-kỳ-tạo--sửa--xoá-mẫu).
> Trừ khi TC ghi khác: **hôm nay là 21/12/2026 (Thứ Hai)**. TC cần đặt ngày giờ dựa vào môi trường test ở Q-23.
> **Mẫu "Tiền nhà"** dùng ở nhiều TC — tạo qua F1.10 (nguồn: FR-23): Chi, 5.000.000 đ, danh mục "Nhà ở", ghi chú "Tiền nhà", mỗi 1 tháng, ngày bắt đầu 05/01/2027, chế độ ghi trong từng TC.
> **Lần "Tiền điện" đang chờ** — sau 8:00 hôm nay tạo mẫu qua F1.10: Chi, 800.000 đ, danh mục "Hoá đơn & tiện ích", ghi chú "Tiền điện", mỗi 1 tháng, ngày bắt đầu 21/12/2026, chế độ Nhắc xác nhận; lần 21/12/2026 vào "Chờ xác nhận" ngay lúc lưu (F1.11 bước B1b; nguồn: FR-23, FR-29).

## 1. Luồng chính

#### TC-095 — Tạo mẫu định kỳ với chế độ mặc định

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm luồng khai báo khoản lặp lại một lần để không phải nhập lại mỗi kỳ |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Tài khoản có dưới 20 mẫu định kỳ |
| Truy vết | F1.10 bước A1–A7 · US-12 AC-1 · FR-23 · BR-10 · MSG-13 · SCR-07, SCR-08 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07 | — | Mở SCR-08 |
| 2 | Nhập loại, số tiền, danh mục, ghi chú, chu kỳ, ngày bắt đầu; giữ chế độ Nhắc xác nhận | `Chi` · `5.000.000` · `"Nhà ở"` · `"Tiền nhà"` · mỗi 1 tháng · `05/01/2027` | Form đủ dữ liệu |
| 3 | Bấm "Lưu" | — | Hiện MSG-13 "Đã tạo giao dịch định kỳ"; mở SCR-07, có mẫu "Tiền nhà" |

#### TC-096 — Form tạo mẫu mở với giá trị mặc định và không có ảnh, ngày kết thúc

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm mặc định an toàn "Nhắc xác nhận" và các lựa chọn chu kỳ đã chốt (DEC-05, BR-10) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026; tài khoản có dưới 20 mẫu định kỳ |
| Truy vết | F1.10 bước A2 · US-12 AC-1 · FR-23 · BR-10 · DEC-05 · SCR-07, SCR-08 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07 | — | SCR-08: loại = Chi, ngày bắt đầu = 21/12/2026, chế độ = Nhắc xác nhận; chu kỳ chỉ có mỗi 1 ngày / tuần / tháng / năm; không có ô ảnh, không có ô ngày kết thúc |

#### TC-097 — Ngày bắt đầu ở tương lai thì lưu được và lần đầu là ngày bắt đầu

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng mẫu không bị chặn bởi quy tắc "không chọn ngày tương lai" của giao dịch thường |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026 |
| Truy vết | F1.10 bước A5–A6 · US-12 AC-2 · FR-23 · MSG-13 · SCR-08, SCR-07 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập mẫu "Tiền nhà" | `5.000.000` · `"Nhà ở"` · mỗi 1 tháng · ngày bắt đầu `05/01/2027` | Form đủ dữ liệu |
| 2 | Bấm "Lưu" | — | Hiện MSG-13 "Đã tạo giao dịch định kỳ", không hiện MSG-04; SCR-07 hiện mẫu "Tiền nhà" với ngày đến hạn tiếp theo 05/01/2027 |

#### TC-098 — Ngày bắt đầu ở quá khứ thì lần đầu là kỳ kế tiếp, không ghi bù

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app không tự sinh các khoản của những kỳ đã qua — ghi bù làm sai số liệu các tháng trước |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026 |
| Truy vết | F1.10 bước A6 · US-12 AC-2 · FR-23 · MSG-13 · SCR-08, SCR-07, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập mẫu, chọn chế độ Tự động, bấm "Lưu" | `5.000.000` · `"Nhà ở"` · `"Tiền nhà"` · mỗi 1 tháng · ngày bắt đầu `05/11/2026` · Tự động | Hiện MSG-13 "Đã tạo giao dịch định kỳ" |
| 2 | Xem mẫu "Tiền nhà" ở SCR-07 | — | Ngày đến hạn tiếp theo 05/01/2027 |
| 3 | Mở SCR-01, xem tháng 11/2026 và 12/2026 | — | Không có giao dịch "Tiền nhà" nào |

#### TC-099 — Chu kỳ tuần lặp đúng thứ của ngày bắt đầu

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm cách tính lần đến hạn theo tuần |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026 |
| Truy vết | F1.10 bước A6 · US-12 AC-5 · FR-23 · BR-10 · SCR-08, SCR-07 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập mẫu, bấm "Lưu" | `50.000` · `"Ăn uống"` · `"Ăn trưa thứ Tư"` · mỗi 1 tuần · ngày bắt đầu Thứ Tư `16/12/2026` | Hiện MSG-13 "Đã tạo giao dịch định kỳ" |
| 2 | Xem mẫu ở SCR-07 | — | Ngày đến hạn tiếp theo Thứ Tư 23/12/2026 |

#### TC-100 — Chu kỳ tháng lặp đúng ngày của ngày bắt đầu

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm cách tính lần đến hạn theo tháng |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026 |
| Truy vết | F1.10 bước A6 · US-12 AC-5 · FR-23 · BR-10 · SCR-08, SCR-07 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập mẫu, bấm "Lưu" | `200.000` · `"Hoá đơn & tiện ích"` · `"Gói cước"` · mỗi 1 tháng · ngày bắt đầu `16/12/2026` | Hiện MSG-13 "Đã tạo giao dịch định kỳ" |
| 2 | Xem mẫu ở SCR-07 | — | Ngày đến hạn tiếp theo 16/01/2027 |

#### TC-101 — Sửa "Lần này và các lần sau" thì mẫu dùng thông tin mới

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm cách cập nhật khoản định kỳ khi số tiền thay đổi lâu dài (BR-13) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có mẫu "Tiền nhà" chế độ Nhắc xác nhận (xem đầu file) |
| Truy vết | F1.10 bước B1–B7 · US-13 AC-2 · FR-26 · BR-13 · SCR-07, SCR-08 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền nhà" | — | Mở SCR-08 ở chế độ sửa, điền sẵn 5.000.000, có nút "Xoá mẫu" |
| 2 | Sửa số tiền, bấm "Lưu" | `5.500.000` | App hỏi "Chỉ lần này / Lần này và các lần sau" |
| 3 | Chọn "Lần này và các lần sau", rồi bấm lại vào mẫu "Tiền nhà" | — | Mở SCR-07; bấm lại thấy SCR-08 hiện số tiền mẫu 5.500.000 |

#### TC-102 — Sửa "Chỉ lần này" thì chỉ lần gần nhất dùng thông tin mới

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng thay đổi tạm thời cho 1 kỳ không làm đổi các kỳ sau (BR-13) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có mẫu "Tiền nhà" chế độ Tự động (xem đầu file); lần đến hạn gần nhất chưa ghi là 05/01/2027 |
| Truy vết | F1.10 bước B6a · US-13 AC-1 · FR-26 · BR-13 · SCR-07, SCR-08, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền nhà", sửa số tiền, bấm "Lưu" | `5.500.000` | App hỏi "Chỉ lần này / Lần này và các lần sau" |
| 2 | Chọn "Chỉ lần này", rồi bấm lại vào mẫu "Tiền nhà" | — | SCR-08 vẫn hiện số tiền mẫu 5.000.000 |
| 3 | Đặt ngày giờ (Q-23), mở SCR-01 | `05/01/2027 8:15` | Có giao dịch "Tiền nhà" ngày 05/01/2027, 5.500.000 đ |
| 4 | Đặt ngày giờ (Q-23), mở SCR-01 | `05/02/2027 8:15` | Có giao dịch "Tiền nhà" ngày 05/02/2027, 5.000.000 đ |

#### TC-103 — "Chỉ lần này" áp cho lần đang chờ xác nhận

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm cách hiểu "lần này" khi đang có lần chờ: phải là lần đang chờ, không phải kỳ sau (FR-26) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có lần "Tiền điện" 21/12/2026 đang chờ (xem đầu file) |
| Truy vết | F1.10 bước B6a · US-13 AC-1 · FR-26 · BR-13 · SCR-07, SCR-08, SCR-09 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền điện", sửa số tiền, bấm "Lưu" | `850.000` | App hỏi "Chỉ lần này / Lần này và các lần sau" |
| 2 | Chọn "Chỉ lần này" | — | Mở SCR-07 |
| 3 | Mở SCR-09 | — | Lần "Tiền điện" đến hạn 21/12/2026 hiện 850.000 đ |

#### TC-104 — Đổi chu kỳ thì không hỏi và tính lại lần đến hạn tiếp theo

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng đổi chu kỳ áp cho các lần chưa đến hạn và lần tới tính đúng theo chu kỳ mới (Q-20) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026; mẫu "Tiền nhà" 5.000.000 đ, mỗi 1 tháng, ngày bắt đầu Thứ Năm 05/11/2026, chế độ Tự động, đã ghi lần 05/11/2026 và 05/12/2026 (tạo: ngày 01/11/2026 tạo mẫu qua F1.10, đặt ngày giờ qua 2 lần đến hạn theo Q-23; nguồn: FR-23, FR-28) |
| Truy vết | F1.10 bước B5a · US-13 AC-5 · FR-26 · BR-13 · SCR-07, SCR-08 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền nhà", đổi chu kỳ, bấm "Lưu" | mỗi 1 tuần | App không hỏi "Chỉ lần này / Lần này và các lần sau"; mở SCR-07 |
| 2 | Xem mẫu "Tiền nhà" ở SCR-07 | — | Ngày đến hạn tiếp theo Thứ Năm 24/12/2026 |

#### TC-105 — Đổi chế độ sang Tự động thì lần đang chờ vẫn chờ

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng đổi chế độ không tự ghi khoản người dùng chưa xác nhận (Q-20) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có lần "Tiền điện" 21/12/2026 đang chờ (xem đầu file) |
| Truy vết | F1.10 bước B5a2 · US-13 AC-6 · FR-26 · BR-13 · SCR-08, SCR-09 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền điện", đổi chế độ, bấm "Lưu" | Tự động | App không hỏi "Chỉ lần này / Lần này và các lần sau"; mở SCR-07 |
| 2 | Mở SCR-09 | — | Lần "Tiền điện" đến hạn 21/12/2026 vẫn còn, 800.000 đ |

#### TC-106 — Đổi chế độ sang Tự động thì lần đến hạn sau được tự ghi

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng chế độ mới có hiệu lực từ lần đến hạn tiếp theo |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có lần "Tiền điện" 21/12/2026 đang chờ (xem đầu file) |
| Truy vết | F1.10 bước B5a1 · US-13 AC-6 · FR-26, FR-28 · BR-13 · SCR-08, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền điện", đổi chế độ, bấm "Lưu" | Tự động | Mở SCR-07 |
| 2 | Đặt ngày giờ (Q-23), mở SCR-01 | `21/01/2027 8:15` | Có giao dịch "Tiền điện" 800.000 đ ngày 21/01/2027 |

#### TC-107 — Xoá mẫu định kỳ thì giữ các giao dịch đã ghi

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ngừng khoản định kỳ không làm mất lịch sử chi tiêu (BR-18) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026, trước 8:00; mẫu "Gói cước" 200.000 đ, danh mục "Hoá đơn & tiện ích", mỗi 1 ngày, chế độ Tự động, ngày bắt đầu 18/12/2026 đã ghi 3 giao dịch 18, 19, 20/12/2026 (tạo: ngày 17/12/2026 tạo mẫu qua F1.10, đặt ngày giờ qua 3 lần đến hạn theo Q-23; nguồn: FR-23, FR-28) |
| Truy vết | F1.10 bước C1–C5 · US-14 AC-1 · FR-27 · BR-18 · MSG-26 · SCR-08, SCR-07, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Gói cước", bấm "Xoá mẫu" | — | Hiện hộp MSG-26 "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" với [Huỷ] [Xoá] |
| 2 | Chọn [Xoá] | — | Mở SCR-07, không còn mẫu "Gói cước" |
| 3 | Mở SCR-01 | — | 3 giao dịch "Gói cước" ngày 18, 19, 20/12/2026 vẫn còn |

#### TC-108 — Chọn [Huỷ] khi xoá mẫu thì mẫu giữ nguyên

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng bấm nhầm "Xoá mẫu" vẫn rút lại được |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có mẫu "Tiền nhà" (xem đầu file) |
| Truy vết | F1.10 bước C3a · US-14 AC-2 · FR-27 · MSG-26 · SCR-08 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền nhà", bấm "Xoá mẫu" | — | Hiện hộp MSG-26 "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" |
| 2 | Chọn [Huỷ] | — | Hộp đóng; vẫn ở SCR-08 với mẫu "Tiền nhà" |

## 2. Lỗi và ngoại lệ

#### TC-109 — Báo lỗi khi để trống số tiền của mẫu

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng không có mẫu nào thiếu số tiền |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Tài khoản có dưới 20 mẫu định kỳ |
| Truy vết | F1.10 bước A5a · US-12 AC-2 · FR-23, FR-03 · MSG-01 · SCR-08 · SRS dòng lỗi 1 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, chọn danh mục, chu kỳ, để trống số tiền | `"Nhà ở"` · mỗi 1 tháng | Ô số tiền trống |
| 2 | Bấm "Lưu" | — | Hiện MSG-01 "Vui lòng nhập số tiền" tại ô số tiền; không hiện MSG-13 |

#### TC-110 — Báo lỗi khi số tiền của mẫu ngoài khoảng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng mẫu theo cùng giới hạn số tiền với giao dịch thường |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Tài khoản có dưới 20 mẫu định kỳ |
| Truy vết | F1.10 bước A5a · US-12 AC-2 · FR-23, FR-03 · MSG-02 · SCR-08 · SRS dòng lỗi 2 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập số tiền, chọn danh mục, chu kỳ | `500` · `"Nhà ở"` · mỗi 1 tháng | Form có dữ liệu |
| 2 | Bấm "Lưu" | — | Hiện MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" tại ô số tiền; không hiện MSG-13 |

#### TC-111 — Báo lỗi khi mẫu chưa chọn danh mục

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng giao dịch do mẫu tạo ra luôn có danh mục (BR-02) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Tài khoản có dưới 20 mẫu định kỳ |
| Truy vết | F1.10 bước A5a · US-12 AC-2 · FR-23, FR-15 · BR-02 · MSG-03 · SCR-08 · SRS dòng lỗi 3 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập số tiền, chu kỳ, không chọn danh mục | `5.000.000` · mỗi 1 tháng | Ô danh mục trống |
| 2 | Bấm "Lưu" | — | Hiện MSG-03 "Vui lòng chọn danh mục"; không hiện MSG-13 |

#### TC-112 — Chặn tạo mẫu thứ 21

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm giới hạn 20 mẫu định kỳ / tài khoản (BR-17) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Tài khoản đã có 20 mẫu định kỳ (tạo: tạo 20 mẫu qua F1.10; nguồn: FR-24, BR-17) |
| Truy vết | F1.10 bước A2a · US-12 AC-3 · FR-24 · BR-17 · MSG-08 · SCR-07 · SRS dòng lỗi 8 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07 | — | Hiện MSG-08 "Bạn đã đạt giới hạn 20 giao dịch định kỳ"; không mở SCR-08, vẫn ở SCR-07 |

#### TC-113 — Không lưu mẫu mới khi mất mạng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng dữ liệu vừa nhập không mất khi mạng chập chờn (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Tài khoản có dưới 20 mẫu định kỳ |
| Truy vết | F1.10 bước A5b · US-12 AC-4 · FR-23 · BR-06 · MSG-05 · SCR-08 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập mẫu "Tiền nhà" | `5.000.000` · `"Nhà ở"` · mỗi 1 tháng · ngày bắt đầu `05/01/2027` | Form đủ dữ liệu |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Bấm "Lưu" | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; vẫn ở SCR-08, form giữ dữ liệu; không hiện MSG-13 |

#### TC-114 — Không sửa mẫu khi mất mạng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng mẫu giữ nguyên khi lưu thất bại (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có mẫu "Tiền nhà" (xem đầu file) |
| Truy vết | F1.10 bước B4b · US-13 AC-4 · FR-26 · BR-06 · MSG-05 · SCR-08 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền nhà", sửa số tiền | `5.500.000` | Ô số tiền hiện 5.500.000 |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Bấm "Lưu" | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; không hỏi "Chỉ lần này / Lần này và các lần sau"; vẫn ở SCR-08 |

#### TC-115 — Không xoá mẫu khi mất mạng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng mẫu còn nguyên khi xoá thất bại (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có mẫu "Tiền nhà" (xem đầu file) |
| Truy vết | F1.10 bước C4a · US-14 AC-3 · FR-27 · BR-06 · MSG-05 · SCR-08 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền nhà", bấm "Xoá mẫu" | — | Hiện hộp MSG-26 "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Chọn [Xoá] | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; vẫn ở SCR-08 với mẫu "Tiền nhà" |

## 3. Giá trị biên

#### TC-116 — Mẫu hằng năm bắt đầu 29/02 lấy 28/02 ở năm không nhuận

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm cách tính ngày đến hạn khi ngày 29/02 không có |
| Loại | Biên |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026 |
| Truy vết | F1.10 bước A6 · FR-23, FR-25 · BR-12 · SCR-08, SCR-07 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập mẫu, bấm "Lưu" | `500.000` · `"Gia đình & quà tặng"` · `"Quà sinh nhật"` · mỗi 1 năm · ngày bắt đầu `29/02/2024` | Hiện MSG-13 "Đã tạo giao dịch định kỳ" |
| 2 | Xem mẫu ở SCR-07 | — | Ngày đến hạn tiếp theo 28/02/2027 |

#### TC-117 — Ngày bắt đầu ở quá khứ rơi đúng vào hôm nay theo chu kỳ

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm lần đầu khi một kỳ của chu kỳ trùng đúng hôm nay — dễ bị bỏ sót hoặc ghi 2 lần |
| Loại | Biên |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026, trước 8:00 |
| Truy vết | F1.10 bước A6 · US-12 AC-2 · FR-23, FR-26 · SCR-08, SCR-07 |
| Sẵn sàng | Chưa — chưa rõ kỳ trùng hôm nay có được tính là lần đầu không |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập mẫu, bấm "Lưu" | `5.000.000` · `"Nhà ở"` · `"Tiền nhà"` · mỗi 1 tháng · ngày bắt đầu `21/11/2026` | Hiện MSG-13 "Đã tạo giao dịch định kỳ" |
| 2 | Xem mẫu ở SCR-07 | — | Cần BA cấp: ngày đến hạn tiếp theo là 21/12/2026 hay 21/01/2027 (FR-23 ghi "kỳ kế tiếp tính từ hôm nay", FR-26 ghi "kỳ kế tiếp sau hôm nay") |

#### TC-118 — Tạo được mẫu định kỳ thứ 20

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng giới hạn 20 chặn đúng ngưỡng, không chặn sớm 1 mẫu |
| Loại | Biên |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Tài khoản đã có 19 mẫu định kỳ (tạo: tạo 19 mẫu qua F1.10; nguồn: FR-24, BR-17) |
| Truy vết | F1.10 bước A2 · US-12 AC-3 · FR-24 · BR-17 · MSG-13 · SCR-07, SCR-08 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07 | — | Mở SCR-08; không hiện MSG-08 |
| 2 | Nhập mẫu "Tiền nhà", bấm "Lưu" | `5.000.000` · `"Nhà ở"` · mỗi 1 tháng · ngày bắt đầu `05/01/2027` | Hiện MSG-13 "Đã tạo giao dịch định kỳ"; SCR-07 có mẫu "Tiền nhà" |

## 4. Trạng thái

#### TC-119 — Lần đã ghi giữ nguyên khi sửa mẫu

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm chuyển bị cấm "Đã ghi → trạng thái khác": sửa mẫu không được làm đổi số liệu đã ghi (BR-13) |
| Loại | Trạng thái |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Như TC-104: mẫu "Tiền nhà" 5.000.000 đ đã ghi lần 05/11/2026 và 05/12/2026 |
| Truy vết | F1.10 bước B6 · US-13 AC-3 · FR-26 · BR-13 · SCR-08, SCR-01 · sơ đồ trạng thái, chuyển bị cấm 2 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền nhà", sửa số tiền, bấm "Lưu" | `5.500.000` | App hỏi "Chỉ lần này / Lần này và các lần sau" |
| 2 | Chọn "Lần này và các lần sau" | — | Mở SCR-07 |
| 3 | Mở SCR-01, xem giao dịch "Tiền nhà" ngày 05/11/2026 và 05/12/2026 | — | Cả 2 giao dịch vẫn 5.000.000 đ |

#### TC-120 — Xoá mẫu khi có lần đang chờ thì lần đó bị huỷ

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm chuyển "Chờ xác nhận → Đã huỷ": mẫu đã xoá không để lại lời nhắc treo (BR-18) |
| Loại | Trạng thái |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Có lần "Tiền điện" 21/12/2026 đang chờ (xem đầu file) |
| Truy vết | F1.10 bước C4 · US-14 AC-1 · FR-27 · BR-18 · MSG-26 · SCR-08, SCR-09 · SRS dòng lỗi 17 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-09 | — | Có lần "Tiền điện" đến hạn 21/12/2026 |
| 2 | Ở SCR-07 bấm vào mẫu "Tiền điện", bấm "Xoá mẫu", chọn [Xoá] | — | Mở SCR-07, không còn mẫu "Tiền điện" |
| 3 | Mở SCR-09 | — | Không còn lần "Tiền điện" |

#### TC-121 — Mẫu đã xoá không sinh lần mới vào ngày đến hạn kế tiếp

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng sau khi xoá mẫu, không còn lần nào được ghi hay nhắc (BR-18) |
| Loại | Trạng thái |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có mẫu "Tiền nhà" chế độ Tự động (xem đầu file), ngày đến hạn tiếp theo 05/01/2027 |
| Truy vết | F1.10 bước C4 · US-14 AC-1 · FR-27 · BR-18 · SCR-08, SCR-01 · sơ đồ trạng thái, dòng 4 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-07 bấm vào mẫu "Tiền nhà", bấm "Xoá mẫu", chọn [Xoá] | — | SCR-07 không còn mẫu "Tiền nhà" |
| 2 | Đặt ngày giờ (Q-23), mở SCR-01 | `05/01/2027 8:15` | Không có giao dịch "Tiền nhà" ngày 05/01/2027; điện thoại không nhận thông báo MSG-23 nào cho "Tiền nhà" |
