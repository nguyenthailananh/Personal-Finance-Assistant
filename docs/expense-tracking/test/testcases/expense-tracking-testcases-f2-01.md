---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F2.01 — Đề xuất danh mục (module AI Categorization) — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F2.01](../../frd/expense-tracking-frd.md#312-f201--đề-xuất-danh-mục-module-ai-categorization).
> TC giả lập dịch vụ AI chậm / lỗi / trả danh mục cụ thể dựa vào môi trường test ở Q-23.

## 1. Luồng chính

#### TC-060 — Hiện 1 đề xuất cùng loại ở đầu danh sách trong 3 giây

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm giá trị chính của AI: gợi ý nhanh, đúng loại, kể cả khi chưa có ghi chú (BR-03) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Dịch vụ AI chạy bình thường |
| Truy vết | F2.01 bước 1–5 · US-17 AC-1 · FR-33 · BR-03 · SCR-02, SCR-03 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, ghi chú; để trống danh mục | `50.000` · `"Cà phê sáng"` | Form loại Chi, ô danh mục trống |
| 2 | Mở ô danh mục, đo thời gian tới khi đề xuất hiện | — | Trong ≤ 3 giây, đầu SCR-03 có 1 danh mục được đánh dấu là đề xuất; danh mục đó thuộc loại Chi và có trong danh sách đang hiện |
| 3 | Bấm "+" mở form mới, nhập số tiền, để trống ghi chú và danh mục, mở ô danh mục | `50.000` | Trong ≤ 3 giây vẫn có 1 đề xuất loại Chi ở đầu SCR-03 |

#### TC-061 — Giữ đề xuất thì giao dịch ghi nguồn "Giữ đề xuất"

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app ghi đúng người dùng đã giữ đề xuất — số liệu này dùng để cải thiện AI (BR-04) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Dịch vụ AI chạy bình thường |
| Truy vết | F2.01 bước 6 · US-17 AC-2 · FR-33, FR-05 · BR-04 · MSG-10 · SCR-02, SCR-03 |
| Sẵn sàng | Chưa — thiếu chỗ QA xem nguồn danh mục |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, ghi chú, mở ô danh mục | `50.000` · `"Cà phê sáng"` | Đầu SCR-03 có 1 đề xuất |
| 2 | Chọn danh mục đề xuất | — | Quay về SCR-02, ô danh mục hiện danh mục đề xuất |
| 3 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công"; nguồn danh mục = "Giữ đề xuất" — Cần BA cấp: QA xem nguồn danh mục ở đâu (FRD không nói màn hình nào hiện) |

#### TC-062 — Chọn danh mục khác đề xuất thì giao dịch ghi nguồn "Tự chọn"

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app ghi đúng khi người dùng bỏ qua đề xuất (BR-04) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Dịch vụ AI chạy bình thường |
| Truy vết | F2.01 bước 6a · US-17 AC-2 · FR-33, FR-05 · BR-04 · MSG-10 · SCR-02, SCR-03 |
| Sẵn sàng | Chưa — thiếu chỗ QA xem nguồn danh mục |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, ghi chú, mở ô danh mục | `50.000` · `"Cà phê sáng"` | Đầu SCR-03 có 1 đề xuất |
| 2 | Chọn 1 danh mục Chi khác danh mục đề xuất | `"Mua sắm"` (nếu đề xuất là "Mua sắm" thì chọn `"Giải trí"`) | Quay về SCR-02, ô danh mục hiện danh mục vừa chọn |
| 3 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công"; nguồn danh mục = "Tự chọn" — Cần BA cấp: QA xem nguồn danh mục ở đâu |

#### TC-063 — Tạo danh mục mới thì giao dịch ghi nguồn "Tạo mới"

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app ghi đúng khi người dùng tạo danh mục mới thay vì dùng đề xuất (BR-04) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Dịch vụ AI chạy bình thường; loại Chi chưa có danh mục tên "Quán quen" |
| Truy vết | F2.01 bước 6b · US-17 AC-2 · FR-33, FR-17, FR-05 · BR-04 · MSG-10 · SCR-02, SCR-03, SCR-04 |
| Sẵn sàng | Chưa — thiếu chỗ QA xem nguồn danh mục |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, ghi chú, mở ô danh mục | `50.000` · `"Cà phê sáng"` | Đầu SCR-03 có 1 đề xuất |
| 2 | Chọn "+ Tạo danh mục mới", nhập tên, bấm "Lưu" | `"Quán quen"` | Quay về SCR-02, ô danh mục hiện "Quán quen" |
| 3 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công"; nguồn danh mục = "Tạo mới" — Cần BA cấp: QA xem nguồn danh mục ở đâu |

#### TC-064 — Không đề xuất khi ô danh mục đã có danh mục

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app chỉ hỏi AI khi ô trống, không làm phiền khi người dùng đổi danh mục (BR-03) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F2.01 bước 1a · US-17 AC-3 · FR-33 · BR-03 · SCR-02, SCR-03 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, mở ô danh mục, chọn danh mục | `"Ăn uống"` | Ô danh mục hiện "Ăn uống" |
| 2 | Mở lại ô danh mục | — | SCR-03 chỉ có danh sách danh mục; không có đề xuất, không có MSG-21 |

## 2. Lỗi và ngoại lệ

#### TC-065 — Báo chưa có gợi ý khi dịch vụ AI quá 3 giây hoặc báo lỗi

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng AI chậm / lỗi không chặn người dùng, và câu trả lời đến muộn không chen vào (FR-34) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Dịch vụ AI được giả lập trả lời sau 5 giây (Q-23) |
| Truy vết | F2.01 bước 4a · US-17 AC-4 · FR-34 · BR-03 · MSG-21 · SCR-03 · SRS dòng lỗi 9 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, ghi chú | `50.000` · `"Cà phê sáng"` | Form loại Chi, ô danh mục trống |
| 2 | Mở ô danh mục, chờ 6 giây | — | Sau 3 giây SCR-03 hiện danh sách kèm MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục"; tới giây thứ 6 vẫn không có đề xuất nào hiện ra |
| 3 | Đổi giả lập sang dịch vụ AI báo lỗi; bấm "+" mở form mới, nhập số tiền, mở ô danh mục | `50.000` | SCR-03 hiện danh sách kèm MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục"; không có đề xuất |

#### TC-066 — Báo chưa có gợi ý khi AI đề xuất danh mục đã ẩn hoặc khác loại

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app không đưa ra đề xuất người dùng không được chọn |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Danh mục mặc định "Giải trí" đang ẩn (tạo: ẩn qua F1.09 luồng C; nguồn: FR-22); dịch vụ AI được giả lập trả về "Giải trí" (Q-23) |
| Truy vết | F2.01 bước 5a · US-17 AC-4 · FR-33, FR-34 · MSG-21 · SCR-03 · SRS dòng lỗi 9 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, mở ô danh mục | `50.000` | SCR-03 hiện danh sách kèm MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục"; không có đề xuất; "Giải trí" không có trong danh sách |
| 2 | Đổi giả lập để dịch vụ AI trả về "Lương" (loại Thu); bấm "+" mở form mới loại Chi, nhập số tiền, mở ô danh mục | `50.000` | SCR-03 hiện danh sách kèm MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục"; không có đề xuất |

#### TC-067 — Vẫn chọn danh mục và lưu được sau khi không có gợi ý

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng AI lỗi không làm người dùng mất khả năng ghi giao dịch |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Dịch vụ AI được giả lập báo lỗi (Q-23) |
| Truy vết | F2.01 bước 4a2 · US-17 AC-4 · FR-34 · MSG-21, MSG-10 · SCR-02, SCR-03 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, mở ô danh mục | `50.000` | SCR-03 hiện MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục" |
| 2 | Chọn danh mục | `"Ăn uống"` | Quay về SCR-02, ô danh mục hiện "Ăn uống" |
| 3 | Bấm "Lưu" | — | Hiện MSG-10 "Đã lưu giao dịch thành công" |
