---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.03 — Lọc, tìm giao dịch — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.03](../../frd/expense-tracking-frd.md#33-f103--lọc-tìm-giao-dịch).
> **Bộ dữ liệu lọc** dùng ở TC-029, 030, 033, 034, 036, 038 — tạo qua F1.01 (nguồn: FR-05): Chi 50.000 đ "Ăn uống" 10/11/2026 · Chi 200.000 đ "Di chuyển" 12/11/2026 · Thu 15.000.000 đ "Lương" 05/11/2026 · Chi 80.000 đ "Ăn uống" 02/12/2026.

## 1. Luồng chính

#### TC-029 — Lọc theo tháng, loại và danh mục

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng kết quả lọc khớp đủ cả 3 điều kiện cùng lúc |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026; có bộ dữ liệu lọc (xem đầu file) |
| Truy vết | F1.03 bước A1–A4 · US-05 AC-1 · FR-10 · SCR-01, SCR-05 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm nút lọc ở SCR-01 | — | Mở SCR-05 với bộ lọc mặc định: tháng 12/2026, cả Thu và Chi, mọi danh mục |
| 2 | Chọn tháng, loại, danh mục rồi bấm "Áp dụng" | `11/2026` · `Chi` · `"Ăn uống"` | SCR-01 chỉ hiện giao dịch 50.000 đ "Ăn uống" ngày 10/11/2026 |

#### TC-030 — Tổng thu / tổng chi khi đang lọc

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm số tổng hiện ở đầu danh sách khi đang lọc — người dùng dễ đọc nhầm tổng |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có bộ dữ liệu lọc (xem đầu file) |
| Truy vết | F1.03 bước A4 · US-05 AC-1 · FR-10 · SCR-01, SCR-05 |
| Sẵn sàng | Chưa — chưa rõ tổng tính trên cả tháng hay trên phần đã lọc |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm nút lọc, chọn tháng, loại, danh mục rồi bấm "Áp dụng" | `11/2026` · `Chi` · `"Ăn uống"` | SCR-01 chỉ hiện giao dịch 50.000 đ "Ăn uống" |
| 2 | Xem tổng thu / tổng chi ở đầu danh sách | — | Cần BA cấp: tổng của cả tháng 11/2026 (thu 15.000.000 đ, chi 250.000 đ) hay chỉ phần đã lọc (thu 0 đ, chi 50.000 đ) |

#### TC-031 — Tìm ghi chú không phân biệt hoa thường và có dấu / không dấu

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng gõ nhanh không dấu vẫn tìm ra khoản cần tìm |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có giao dịch ghi chú "Cà phê sáng với Lan" (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.03 bước B1–B3 · US-06 AC-1 · FR-11 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Gõ từ khoá vào ô tìm ở SCR-01 (lần lượt từng từ khoá) | `cà phê` · `ca phe` · `CA PHE SANG` | Với cả 3 từ khoá, kết quả đều có giao dịch "Cà phê sáng với Lan" |

#### TC-032 — Tìm trên mọi tháng và giữ điều kiện loại đang lọc

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng tìm không bị giới hạn ở tháng đang xem nhưng vẫn tôn trọng điều kiện loại / danh mục đang lọc |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay là 21/12/2026; có giao dịch Chi ghi chú "cà phê" ngày 10/10/2026 và giao dịch Thu ghi chú "cà phê" ngày 10/12/2026 (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.03 bước B2 · US-06 AC-4 · FR-11 · SCR-01, SCR-05 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm nút lọc, chọn tháng và loại rồi bấm "Áp dụng" | `12/2026` · `Chi` | SCR-01 đang lọc tháng 12/2026, loại Chi |
| 2 | Gõ từ khoá vào ô tìm | `cà phê` | Kết quả có giao dịch Chi ngày 10/10/2026; không có giao dịch Thu ngày 10/12/2026 |

#### TC-033 — Đóng bộ lọc mà không áp dụng thì giữ bộ lọc cũ

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng thay đổi chưa áp dụng không làm đổi danh sách đang xem |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có bộ dữ liệu lọc (xem đầu file) |
| Truy vết | F1.03 bước A2a · FR-10 · SCR-01, SCR-05 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm nút lọc, chọn tháng, loại, danh mục rồi bấm "Áp dụng" | `11/2026` · `Chi` · `"Ăn uống"` | SCR-01 chỉ hiện giao dịch 50.000 đ "Ăn uống" |
| 2 | Bấm nút lọc, đổi loại, đóng SCR-05 mà không bấm "Áp dụng" | `Thu` | Quay về SCR-01, vẫn chỉ hiện giao dịch 50.000 đ "Ăn uống" ngày 10/11/2026 |

## 2. Lỗi và ngoại lệ

#### TC-034 — Báo không có kết quả khi lọc không khớp giao dịch nào

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng biết rõ là không có kết quả, không tưởng app lỗi |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có bộ dữ liệu lọc (xem đầu file) |
| Truy vết | F1.03 bước A4a · US-05 AC-2 · FR-10 · MSG-27 · SCR-01, SCR-05 · SRS dòng lỗi 18 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm nút lọc, chọn tháng, loại, danh mục rồi bấm "Áp dụng" | `11/2026` · `Thu` · `"Thưởng"` | Hiện MSG-27 "Không tìm thấy giao dịch phù hợp" |

#### TC-035 — Báo không có kết quả khi tìm không khớp ghi chú nào

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm màn trống của tìm kiếm |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Không có giao dịch nào có ghi chú chứa "zzqq" |
| Truy vết | F1.03 bước B3a · US-06 AC-2 · FR-11 · MSG-27 · SCR-01 · SRS dòng lỗi 18 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Gõ từ khoá vào ô tìm ở SCR-01 | `zzqq` | Hiện MSG-27 "Không tìm thấy giao dịch phù hợp" |

#### TC-036 — Báo mất mạng khi áp dụng bộ lọc

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng kết quả lọc không lấy từ dữ liệu cũ khi mất mạng (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có bộ dữ liệu lọc (xem đầu file) |
| Truy vết | F1.03 bước A4b · US-05 AC-3 · FR-10 · BR-06 · MSG-05 · SCR-01, SCR-05 · SRS dòng lỗi 22 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm nút lọc ở SCR-01, chọn tháng | `11/2026` | SCR-05 hiện tháng 11/2026 |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Bấm "Áp dụng" | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại" kèm nút "Thử lại"; không hiện giao dịch nào |

#### TC-037 — Báo mất mạng khi tìm theo ghi chú

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng kết quả tìm không lấy từ dữ liệu cũ khi mất mạng (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có giao dịch ghi chú "Cà phê sáng với Lan" (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.03 bước B2a · US-06 AC-3 · FR-11 · BR-06 · MSG-05 · SCR-01 · SRS dòng lỗi 22 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 2 | Gõ từ khoá vào ô tìm ở SCR-01 | `cà phê` | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại" kèm nút "Thử lại"; không hiện giao dịch nào |

## 3. Phi chức năng

#### TC-038 — Kết quả lọc và tìm hiện trong 2 giây

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm tốc độ lọc / tìm |
| Loại | Phi chức năng |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có bộ dữ liệu lọc (xem đầu file) và giao dịch ghi chú "Cà phê sáng với Lan" (tạo: thêm qua F1.01; nguồn: FR-05) |
| Truy vết | F1.03 bước A4, B3 · US-05, US-06 · NFR-02 · SCR-01, SCR-05 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Lọc theo tháng và loại, đo thời gian từ lúc bấm "Áp dụng" tới khi kết quả hiện | `11/2026` · `Chi` | Kết quả hiện trong ≤ 2 giây |
| 2 | Gõ từ khoá vào ô tìm, đo thời gian từ lúc gõ xong tới khi kết quả hiện | `cà phê` | Kết quả hiện trong ≤ 2 giây |
