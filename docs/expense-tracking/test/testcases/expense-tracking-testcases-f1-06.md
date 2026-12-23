---
type: testcases
feature: expense-tracking
status: draft
updated: 2026-12-23
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.06 — Đính kèm ảnh hoá đơn — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.06](../../frd/expense-tracking-frd.md#36-f106--đính-kèm-ảnh-hoá-đơn).
> **File ảnh test** (QA chuẩn bị): `hoadon.jpg` (1MB) · `hoadon.png` (1MB) · `hoadon-moi.png` (1MB) · `hoadon.heic` (1MB) · `hoadon.pdf` (1MB) · `hoadon-6mb.jpg` (6MB) · `anh-4-9mb.jpg` (4,9MB) · `anh-5-1mb.jpg` (5,1MB).
> **Giao dịch có ảnh** dùng ở TC-052, 053 — tạo theo TC-051 (nguồn: FR-14): Chi 50.000 đ "Ăn uống" ghi chú "Có hoá đơn", ảnh `hoadon.jpg`.

## 1. Luồng chính

#### TC-051 — Lưu giao dịch kèm ảnh JPG hoặc PNG và xem lại được

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ảnh hoá đơn được lưu cùng giao dịch để đối chiếu sau |
| Loại | Chính |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.06 bước 1–4 · US-03 AC-1 · FR-14 · MSG-10 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, nhập số tiền, ghi chú, chọn danh mục | `50.000` · `"Có hoá đơn"` · `"Ăn uống"` | Form đủ dữ liệu |
| 2 | Chọn thêm ảnh, chọn 1 ảnh | `hoadon.jpg` | Form hiện ảnh hoadon.jpg đã gắn |
| 3 | Bấm "Lưu", bấm [Về danh sách] | — | Hiện MSG-10 "Đã lưu giao dịch thành công", rồi mở SCR-01 |
| 4 | Bấm vào giao dịch "Có hoá đơn" | — | SCR-02 hiện ảnh hoadon.jpg |
| 5 | Lặp lại bước 1–4 với ảnh PNG | `hoadon.png` | SCR-02 hiện ảnh hoadon.png |

#### TC-052 — Chọn ảnh khác thì ảnh mới thay ảnh cũ

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm quy tắc mỗi giao dịch tối đa 1 ảnh khi người dùng đổi ảnh |
| Loại | Chính |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch có ảnh (xem đầu file) |
| Truy vết | F1.06 bước 1a · US-03 AC-2 · FR-14 · MSG-11 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Có hoá đơn" ở SCR-01 | — | SCR-02 hiện ảnh hoadon.jpg |
| 2 | Bấm "Đổi ảnh", chọn 1 ảnh | `hoadon-moi.png` | Form hiện hoadon-moi.png thay cho hoadon.jpg |
| 3 | Bấm "Lưu", rồi bấm lại vào giao dịch "Có hoá đơn" | — | Hiện MSG-11 "Đã cập nhật giao dịch"; mở lại thấy chỉ 1 ảnh là hoadon-moi.png |

#### TC-053 — Gỡ ảnh thì giao dịch không còn ảnh

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng bỏ được ảnh gắn nhầm |
| Loại | Chính |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch có ảnh (xem đầu file) |
| Truy vết | F1.06 bước 1b · US-03 AC-2 · FR-14 · MSG-11 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào giao dịch "Có hoá đơn" ở SCR-01 | — | SCR-02 hiện ảnh hoadon.jpg |
| 2 | Bấm "Gỡ ảnh" | — | Form không còn ảnh |
| 3 | Bấm "Lưu", rồi bấm lại vào giao dịch "Có hoá đơn" | — | Hiện MSG-11 "Đã cập nhật giao dịch"; mở lại thấy giao dịch không có ảnh |

## 2. Lỗi và ngoại lệ

#### TC-054 — Báo lỗi khi ảnh sai định dạng hoặc quá 5MB

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng app chỉ nhận ảnh JPG / PNG không quá 5MB |
| Loại | Lỗi |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.06 bước 3a · US-03 AC-3 · FR-14 · MSG-06 · SCR-02 · SRS dòng lỗi 6 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, chọn thêm ảnh, chọn 1 file | `hoadon.heic` | Hiện MSG-06 "Ảnh phải là JPG/PNG và không quá 5MB"; form không có ảnh |
| 2 | Chọn thêm ảnh, chọn 1 file | `hoadon.pdf` | Hiện MSG-06 "Ảnh phải là JPG/PNG và không quá 5MB"; form không có ảnh |
| 3 | Chọn thêm ảnh, chọn 1 file | `hoadon-6mb.jpg` (6MB) | Hiện MSG-06 "Ảnh phải là JPG/PNG và không quá 5MB"; form không có ảnh |

## 3. Giá trị biên

#### TC-055 — Đính kèm được ảnh 4,9MB

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ảnh sát dưới giới hạn 5MB được nhận |
| Loại | Biên |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.06 bước 3 · US-03 AC-1 · FR-14 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, chọn thêm ảnh, chọn 1 ảnh | `anh-4-9mb.jpg` (4,9MB) | Form hiện ảnh đã gắn; không hiện MSG-06 |

#### TC-056 — Báo lỗi khi ảnh 5,1MB

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ảnh sát trên giới hạn 5MB bị chặn |
| Loại | Biên |
| Ưu tiên | Thấp |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.06 bước 3a · US-03 AC-3 · FR-14 · MSG-06 · SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, chọn thêm ảnh, chọn 1 ảnh | `anh-5-1mb.jpg` (5,1MB) | Hiện MSG-06 "Ảnh phải là JPG/PNG và không quá 5MB"; form không có ảnh |
