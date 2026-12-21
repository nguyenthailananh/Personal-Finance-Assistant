---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.08 — Danh mục tự tạo — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.08](../../frd/expense-tracking-frd.md#38-f108--danh-mục-tự-tạo).
> Tạo danh mục ngay từ SCR-03 dùng chung TC-059 (F1.07).
> **Danh mục "Cà phê"** dùng ở nhiều TC — danh mục tự tạo loại Chi, tạo ở SCR-06 qua F1.08 luồng A (nguồn: FR-18).

## 1. Luồng chính

#### TC-068 — Tạo danh mục tự tạo ở màn quản lý danh mục

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm luồng tạo danh mục riêng để người dùng phân loại theo cách của mình |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Loại Chi chưa có danh mục tên "Trà sữa" |
| Truy vết | F1.08 bước A1–A6 · US-09 AC-1 · FR-18 · SCR-06, SCR-04 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06, bấm tạo mới | — | Mở SCR-04 ở chế độ tạo, có ô chọn loại |
| 2 | Chọn loại, nhập tên, chọn 1 biểu tượng trong bộ có sẵn | `Chi` · `"Trà sữa"` · biểu tượng đầu tiên của bộ | Form hiện đủ loại, tên, biểu tượng |
| 3 | Bấm "Lưu" | — | Quay về SCR-06; "Trà sữa" hiện trong danh sách Chi với biểu tượng vừa chọn |

#### TC-069 — Không chọn biểu tượng thì danh mục dùng biểu tượng chung

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng biểu tượng là tuỳ chọn, người dùng tạo nhanh vẫn có biểu tượng hiển thị |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Loại Chi chưa có danh mục tên "Gửi xe" |
| Truy vết | F1.08 bước A3 · US-09 AC-1 · FR-18 · SCR-06, SCR-04 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06, bấm tạo mới, chọn loại, nhập tên, không chọn biểu tượng | `Chi` · `"Gửi xe"` | Form có loại và tên, chưa có biểu tượng |
| 2 | Bấm "Lưu" | — | Quay về SCR-06; "Gửi xe" hiện trong danh sách Chi với biểu tượng chung |

#### TC-070 — Lưu được tên chỉ khác dấu, hoặc trùng tên nhưng khác loại

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app không chặn nhầm tên hợp lệ: so trùng có phân biệt dấu và chỉ trong cùng loại |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có danh mục "Cà phê" loại Chi (xem đầu file); chưa có "Ca phe" loại Chi và "Cà phê" loại Thu |
| Truy vết | F1.08 bước A5 · US-09 AC-3 · FR-18 · SCR-06, SCR-04 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06, bấm tạo mới, chọn loại, nhập tên, bấm "Lưu" | `Chi` · `"Ca phe"` | Quay về SCR-06; "Ca phe" hiện trong danh sách Chi; không hiện MSG-07 |
| 2 | Bấm tạo mới, chọn loại, nhập tên, bấm "Lưu" | `Thu` · `"Cà phê"` | Quay về SCR-06; "Cà phê" hiện trong danh sách Thu; không hiện MSG-07 |

#### TC-071 — Đổi tên danh mục tự tạo thì tên mới hiện ở giao dịch đang dùng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng sửa danh mục áp cho mọi giao dịch đang dùng, không để tên cũ sót lại |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có danh mục "Cà phê" (xem đầu file) và giao dịch Chi 30.000 đ danh mục "Cà phê" (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.08 bước A1–A6 · US-09 AC-1 · FR-18 · SCR-06, SCR-04, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 bấm vào "Cà phê" | — | Mở SCR-04 ở chế độ sửa, điền sẵn tên "Cà phê" |
| 2 | Đổi tên, bấm "Lưu" | `"Cà phê sữa đá"` | Quay về SCR-06; danh mục hiện tên "Cà phê sữa đá" |
| 3 | Mở SCR-01 | — | Giao dịch 30.000 đ hiện danh mục "Cà phê sữa đá" |

#### TC-072 — Khi sửa danh mục tự tạo, loại hiện nhưng không đổi được

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng đổi loại sau khi tạo bị chặn — đổi loại làm giao dịch đang dùng thành sai loại (BR-02) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có danh mục "Cà phê" (xem đầu file) |
| Truy vết | F1.08 bước A2 · US-09 AC-6 · FR-18 · SCR-06, SCR-04 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 bấm vào "Cà phê" | — | SCR-04 ở chế độ sửa hiện loại Chi; ô loại không chọn được |

#### TC-073 — Xoá danh mục chưa được dùng sau khi xác nhận

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm luồng xoá danh mục không còn dùng, có hỏi trước khi xoá |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có danh mục tự tạo "Trà sữa" loại Chi, chưa có giao dịch hay mẫu định kỳ nào dùng (tạo: qua F1.08 luồng A; nguồn: FR-18) |
| Truy vết | F1.08 bước B1–B5 · US-10 AC-1 · FR-20 · MSG-28 · SCR-06 · SRS dòng lỗi 16 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 chọn xoá "Trà sữa" | — | Hiện hộp MSG-28 "Xoá danh mục này?" với [Huỷ] [Xoá] |
| 2 | Chọn [Xoá] | — | SCR-06 không còn "Trà sữa" |

#### TC-074 — Xoá danh mục đang dùng thì hiện số giao dịch và mặc định chuyển sang "Khác"

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng được báo số giao dịch bị ảnh hưởng trước khi xoá (BR-16) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Danh mục "Cà phê" (xem đầu file) có 12 giao dịch và 1 mẫu định kỳ đang dùng (tạo: thêm 12 giao dịch qua F1.01 và 1 mẫu qua F1.10, đều chọn "Cà phê"; nguồn: FR-05, FR-23) |
| Truy vết | F1.08 bước B3a · US-10 AC-2 · FR-20 · BR-16 · MSG-24 · SCR-06 · SRS dòng lỗi 15 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 chọn xoá "Cà phê" | — | Hiện hộp MSG-24 "Danh mục có 12 giao dịch. Chuyển sang danh mục:"; ô chọn mặc định "Khác", chỉ có danh mục Chi |

#### TC-075 — Xác nhận xoá thì giao dịch và mẫu định kỳ chuyển sang danh mục thay thế

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng xoá danh mục không làm giao dịch nào mất danh mục (BR-16) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Như TC-074: "Cà phê" có 12 giao dịch và 1 mẫu định kỳ "Cà phê hằng ngày" đang dùng |
| Truy vết | F1.08 bước B3a2–B3a3 · US-10 AC-2 · FR-20 · BR-16 · MSG-24 · SCR-06, SCR-01, SCR-07 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 chọn xoá "Cà phê" | — | Hiện hộp MSG-24 "Danh mục có 12 giao dịch. Chuyển sang danh mục:" |
| 2 | Giữ lựa chọn "Khác", xác nhận | `"Khác"` | SCR-06 không còn "Cà phê" |
| 3 | Mở SCR-01, xem 12 giao dịch trước đây thuộc "Cà phê" | — | Cả 12 giao dịch hiện danh mục "Khác" |
| 4 | Mở SCR-07, bấm vào mẫu "Cà phê hằng ngày" | — | SCR-08 hiện danh mục "Khác" |

#### TC-076 — Chọn [Huỷ] ở hộp xác nhận xoá thì giữ danh mục

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng bấm nhầm xoá vẫn rút lại được |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có danh mục "Trà sữa" chưa được dùng (như TC-073) |
| Truy vết | F1.08 bước B4a · US-10 AC-3 · FR-20 · MSG-28 · SCR-06 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 chọn xoá "Trà sữa" | — | Hiện hộp MSG-28 "Xoá danh mục này?" |
| 2 | Chọn [Huỷ] | — | Hộp đóng; "Trà sữa" vẫn có trong SCR-06 |

#### TC-077 — Chọn [Huỷ] ở hộp chuyển danh mục thì không xoá, không chuyển

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng huỷ giữa chừng không chuyển dở dang giao dịch nào |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Như TC-074: "Cà phê" có 12 giao dịch và 1 mẫu định kỳ đang dùng |
| Truy vết | F1.08 bước B4a · US-10 AC-3 · FR-20 · MSG-24 · SCR-06, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 chọn xoá "Cà phê" | — | Hiện hộp MSG-24 "Danh mục có 12 giao dịch. Chuyển sang danh mục:" |
| 2 | Chọn [Huỷ] | — | Hộp đóng; "Cà phê" vẫn có trong SCR-06 |
| 3 | Mở SCR-01 | — | 12 giao dịch vẫn hiện danh mục "Cà phê" |

#### TC-078 — Xoá danh mục chỉ có mẫu định kỳ dùng, chưa có giao dịch nào

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm câu hỏi chuyển danh mục khi chỉ mẫu định kỳ đang dùng — số giao dịch trong MSG-24 là 0 |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Danh mục tự tạo "Gym" loại Chi không có giao dịch nào, có 1 mẫu định kỳ đang dùng (tạo: tạo "Gym" qua F1.08, tạo mẫu ngày bắt đầu 05/01/2027 qua F1.10; nguồn: FR-18, FR-23) |
| Truy vết | F1.08 bước B2, B3a · FR-20 · BR-16 · MSG-24 · SCR-06 |
| Sẵn sàng | Chưa — chưa rõ câu thông báo khi danh mục chỉ có mẫu định kỳ dùng |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 chọn xoá "Gym" | — | Cần BA cấp: hiện MSG-24 với số giao dịch = 0, hay câu khác nói rõ có mẫu định kỳ đang dùng (FRD B3a coi là "đang được dùng", MSG-24 chỉ đếm giao dịch) |

## 2. Lỗi và ngoại lệ

#### TC-079 — Báo lỗi khi tên trùng danh mục cùng loại

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng không có 2 danh mục cùng tên trong một loại, kể cả khác hoa thường hoặc thừa khoảng trắng |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có danh mục "Cà phê" loại Chi (xem đầu file) |
| Truy vết | F1.08 bước A5a · US-09 AC-3 · FR-18 · MSG-07 · SCR-04 · SRS dòng lỗi 7 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06, bấm tạo mới, chọn loại, nhập tên, bấm "Lưu" | `Chi` · `"Cà phê"` | Hiện MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" tại ô tên; vẫn ở SCR-04 |
| 2 | Sửa tên, bấm "Lưu" | `" cà phê "` (chữ thường, có khoảng trắng đầu và cuối) | Hiện MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" tại ô tên; vẫn ở SCR-04 |

#### TC-080 — Chặn tạo danh mục thứ 51

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm giới hạn 50 danh mục tự tạo / tài khoản (BR-17) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Tài khoản đã có 50 danh mục tự tạo (tạo: tạo 50 danh mục qua F1.08; nguồn: FR-19, BR-17) |
| Truy vết | F1.08 bước A5b · US-09 AC-4 · FR-19 · BR-17 · MSG-08 · SCR-06, SCR-04 · SRS dòng lỗi 8 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06, bấm tạo mới, chọn loại, nhập tên | `Chi` · `"Danh mục 51"` | Form có loại và tên |
| 2 | Bấm "Lưu" | — | Hiện MSG-08 "Bạn đã đạt giới hạn 50 danh mục"; SCR-06 không có "Danh mục 51" |

#### TC-081 — Không lưu danh mục khi mất mạng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng dữ liệu vừa nhập không mất khi mạng chập chờn (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Loại Chi chưa có danh mục tên "Trà sữa" |
| Truy vết | F1.08 bước A5c · US-09 AC-5 · FR-18 · BR-06 · MSG-05 · SCR-04 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06, bấm tạo mới, chọn loại, nhập tên | `Chi` · `"Trà sữa"` | Form có loại và tên |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Bấm "Lưu" | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; vẫn ở SCR-04, ô tên giữ "Trà sữa" |

#### TC-082 — Không xoá danh mục khi mất mạng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng danh mục còn nguyên khi xoá thất bại (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có danh mục "Trà sữa" chưa được dùng (như TC-073) |
| Truy vết | F1.08 bước B5a · US-10 AC-4 · FR-20 · BR-06 · MSG-05 · SCR-06 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-06 chọn xoá "Trà sữa" | — | Hiện hộp MSG-28 "Xoá danh mục này?" |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Chọn [Xoá] | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; "Trà sữa" vẫn có trong SCR-06 |

## 3. Giá trị biên

#### TC-083 — Lưu được tên đúng 2 ký tự và đúng 30 ký tự

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng 2 đầu độ dài tên được nhận |
| Loại | Biên |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | Loại Chi chưa có danh mục tên "Xe" |
| Truy vết | F1.08 bước A5 · US-09 AC-3 · FR-18 · SCR-04, SCR-06 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06, bấm tạo mới, chọn loại, nhập tên, bấm "Lưu" | `Chi` · `"Xe"` (2 ký tự, FR-18) | Quay về SCR-06; "Xe" hiện trong danh sách Chi |
| 2 | Bấm tạo mới, chọn loại, nhập tên, bấm "Lưu" | `Chi` · `"A" × 30` (30 ký tự, FR-18) | Quay về SCR-06; danh mục 30 ký tự hiện trong danh sách Chi |

#### TC-084 — Báo lỗi khi tên 1 ký tự hoặc 31 ký tự

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ngay sát ngoài 2 đầu độ dài tên bị chặn |
| Loại | Biên |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.08 bước A5a · US-09 AC-3 · FR-18 · MSG-07 · SCR-04 · SRS dòng lỗi 7 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06, bấm tạo mới, chọn loại, nhập tên, bấm "Lưu" | `Chi` · `"A"` (1 ký tự) | Hiện MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" tại ô tên; vẫn ở SCR-04 |
| 2 | Sửa tên, bấm "Lưu" | `"B" × 31` (31 ký tự, FR-18) | Hiện MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" tại ô tên; vẫn ở SCR-04 |

#### TC-085 — Tạo được danh mục tự tạo thứ 50

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng giới hạn 50 chặn đúng ngưỡng, không chặn sớm 1 danh mục |
| Loại | Biên |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Tài khoản đã có 49 danh mục tự tạo (tạo: tạo 49 danh mục qua F1.08; nguồn: FR-19, BR-17) |
| Truy vết | F1.08 bước A5 · US-09 AC-4 · FR-19 · BR-17 · SCR-06, SCR-04 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-06, bấm tạo mới, chọn loại, nhập tên | `Chi` · `"Danh mục 50"` | Form có loại và tên |
| 2 | Bấm "Lưu" | — | Quay về SCR-06; "Danh mục 50" hiện trong danh sách Chi; không hiện MSG-08 |
