---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.07 — Chọn danh mục — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.07](../../frd/expense-tracking-frd.md#37-f107--chọn-danh-mục).
> Dùng chung với F1.01: chưa chọn danh mục → MSG-03 (TC-008), đổi loại bỏ chọn danh mục (TC-009). Đề xuất AI và nguồn danh mục: F2.01 (TC-060 → TC-067). Danh mục ẩn không hiện khi chọn: F1.09 (đợt 2).

## 1. Luồng chính

#### TC-057 — Màn chọn danh mục chỉ hiện danh mục cùng loại

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng không chọn được danh mục khác loại với giao dịch (BR-02) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Tài khoản chưa có danh mục Thu tự tạo và không ẩn danh mục Thu mặc định nào |
| Truy vết | F1.07 bước 1–2 · US-02 AC-1 · FR-17, FR-21 · BR-02 · SCR-02, SCR-03 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, đổi loại | `Thu` | Form loại Thu, ô danh mục trống |
| 2 | Mở ô danh mục | — | SCR-03 hiện 5 danh mục Thu: Lương, Thưởng, Kinh doanh, Được tặng, Khác, và "+ Tạo danh mục mới"; không có danh mục Chi nào (vd "Ăn uống") |

#### TC-058 — Chọn danh mục có sẵn thì ô danh mục hiện danh mục đó

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm cách chọn danh mục phổ biến nhất |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | — |
| Truy vết | F1.07 bước 3–4 · US-02 AC-2 · FR-17 · SCR-02, SCR-03 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, mở ô danh mục | — | Mở SCR-03 với các danh mục Chi |
| 2 | Chọn danh mục | `"Di chuyển"` | Đóng SCR-03, quay về SCR-02; ô danh mục hiện "Di chuyển" |

#### TC-059 — Tạo danh mục mới ngay từ màn chọn và được chọn luôn

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng tạo danh mục mà không phải rời form đang ghi |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tự động được |
| Điều kiện trước | Loại Chi chưa có danh mục tên "Cà phê" |
| Truy vết | F1.07 bước 3b · US-09 AC-2 · FR-17, FR-18 · SCR-02, SCR-03, SCR-04 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "+" ở SCR-01, mở ô danh mục, chọn "+ Tạo danh mục mới" | — | Mở SCR-04 ở chế độ tạo, loại = Chi |
| 2 | Nhập tên, bấm "Lưu" | `"Cà phê"` | Quay về SCR-02; ô danh mục hiện "Cà phê" |
