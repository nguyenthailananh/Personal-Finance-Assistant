---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
  - docs/expense-tracking/diagrams/expense-tracking-states.md
---

# F1.11 — Ghi / nhắc giao dịch định kỳ — Test Cases

> Thuộc [expense-tracking-testcases.md](expense-tracking-testcases.md). FRD: [F1.11](../../frd/expense-tracking-frd.md#311-f111--ghi--nhắc-giao-dịch-định-kỳ).
> TC cần chờ hoặc đặt ngày giờ, giả lập dịch vụ thông báo đẩy lỗi dựa vào môi trường test ở Q-23. Thông báo đẩy MSG-22 / MSG-23 xem trên màn hình điện thoại.
> **Mẫu "Gói cước" đến hạn 22/12/2026** — ngày 21/12/2026 tạo qua F1.10 (nguồn: FR-23): Chi, 200.000 đ, danh mục "Hoá đơn & tiện ích", ghi chú "Gói cước", mỗi 1 tháng, ngày bắt đầu 22/12/2026, chế độ Tự động.
> **Mẫu "Tiền điện" đến hạn 22/12/2026** — như trên nhưng: 800.000 đ, ghi chú "Tiền điện", chế độ Nhắc xác nhận.
> **Lần "Tiền điện" đang chờ ngay** — hôm nay 21/12/2026, sau 8:00, tạo mẫu "Tiền điện" chế độ Nhắc xác nhận, ngày bắt đầu 21/12/2026; lần 21/12/2026 vào "Chờ xác nhận" ngay lúc lưu (F1.11 bước B1b; nguồn: FR-23, FR-29).
> **Lần "Tiền điện" chờ từ 05/12/2026** — ngày 04/12/2026 tạo mẫu "Tiền điện" chế độ Nhắc xác nhận, ngày bắt đầu 05/12/2026; đặt ngày giờ qua 05/12/2026 8:00 rồi sang 08/12/2026 (Q-23; nguồn: FR-23, FR-29).

## 1. Luồng chính

#### TC-122 — Tự ghi khoản định kỳ trước 8:15 ngày đến hạn

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm giá trị chính của chế độ Tự động: khoản lặp lại được ghi đúng ngày mà người dùng không phải làm gì (BR-11) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, trước 8:00; có mẫu "Gói cước" đến hạn 22/12/2026 (xem đầu file) |
| Truy vết | F1.11 bước A1–A3 · US-15 AC-1 · FR-28 · BR-11 · NFR-05 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Không mở app; chờ (hoặc đặt giờ theo Q-23) tới 8:15 | `22/12/2026 8:15` | — |
| 2 | Mở app, mở tab Giao dịch (SCR-01) | — | Nhóm ngày 22/12/2026 có giao dịch "Gói cước" 200.000 đ, danh mục "Hoá đơn & tiện ích" |

#### TC-123 — Nhận thông báo đã tự ghi trong khoảng 8:00–8:15

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng được báo khoản vừa tự ghi, đúng khung giờ (BR-11, NFR-05) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, trước 8:00; có mẫu "Gói cước" đến hạn 22/12/2026 (xem đầu file); điện thoại bật, có mạng |
| Truy vết | F1.11 bước A4 · US-15 AC-1 · FR-28 · BR-11 · NFR-05 · MSG-23 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Chờ tới 8:15, xem thông báo trên điện thoại | `22/12/2026 8:00–8:15` | Trong khoảng 8:00–8:15 nhận MSG-23 "Đã tự ghi Gói cước 200.000 đ" |

#### TC-124 — Ghi chú mẫu trống thì thông báo dùng tên danh mục

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng thông báo luôn có tên dễ hiểu kể cả khi mẫu không có ghi chú |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, trước 8:00; mẫu Tự động 200.000 đ, danh mục "Hoá đơn & tiện ích", **ghi chú trống**, đến hạn 22/12/2026 (tạo: ngày 21/12/2026 qua F1.10; nguồn: FR-23) |
| Truy vết | F1.11 mục Thông báo · FR-28 · MSG-23 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Chờ tới 8:15, xem thông báo trên điện thoại | `22/12/2026 8:00–8:15` | Nhận MSG-23 "Đã tự ghi Hoá đơn & tiện ích 200.000 đ" |

#### TC-125 — Bấm thông báo đã tự ghi thì mở danh sách giao dịch

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm lối từ thông báo vào xem khoản vừa ghi |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Đã nhận MSG-23 cho mẫu "Gói cước" ngày 22/12/2026 (như TC-123) |
| Truy vết | F1.11 bước A5 · US-15 AC-2 · FR-28 · MSG-23 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm vào thông báo MSG-23 "Đã tự ghi Gói cước 200.000 đ" | — | App mở SCR-01; nhóm ngày 22/12/2026 có giao dịch "Gói cước" 200.000 đ |

#### TC-126 — Mẫu Tự động bắt đầu hôm nay, tạo sau 8:00 thì ghi ngay, không gửi thông báo

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng lần hôm nay không bị bỏ sót khi tạo mẫu muộn, và không có thông báo thừa (Q-22) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 21/12/2026, 9:00 |
| Truy vết | F1.11 bước A1b · US-12 AC-6 · FR-23, FR-28 · MSG-13 · SCR-08, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập mẫu, chọn chế độ, bấm "Lưu" | `5.000.000` · `"Nhà ở"` · `"Tiền nhà"` · mỗi 1 tháng · ngày bắt đầu `21/12/2026` · Tự động | Hiện MSG-13 "Đã tạo giao dịch định kỳ" |
| 2 | Mở SCR-01; xem thông báo trên điện thoại | — | Có giao dịch "Tiền nhà" 5.000.000 đ ngày 21/12/2026; không nhận MSG-23 cho "Tiền nhà" |

#### TC-127 — Nhận lời nhắc xác nhận trong khoảng 8:00–8:15

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng được nhắc đúng giờ để quyết ghi hay bỏ (BR-11, NFR-05) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, trước 8:00; có mẫu "Tiền điện" đến hạn 22/12/2026 (xem đầu file); điện thoại bật, có mạng |
| Truy vết | F1.11 bước B1–B3 · US-16 AC-1 · FR-29 · BR-11 · NFR-05 · MSG-22 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Chờ tới 8:15, xem thông báo trên điện thoại | `22/12/2026 8:00–8:15` | Trong khoảng 8:00–8:15 nhận MSG-22 "Hôm nay có khoản Tiền điện 800.000 đ. Xác nhận ghi?" với [Bỏ qua] [Ghi nhận] |

#### TC-128 — Lần đến hạn vào danh sách chờ và hiện dải khoản chờ ở màn hình chính

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng bỏ lỡ thông báo vẫn thấy khoản chờ khi mở app (FR-31) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, sau 8:15; mẫu "Tiền điện" đến hạn 22/12/2026 (xem đầu file); chưa có lần nào khác đang chờ |
| Truy vết | F1.11 bước B4–C1 · F1.02 bước 4 · US-16 AC-1 · FR-29, FR-31 · SCR-01, SCR-09 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở app (SCR-01) | — | Có dải "Có 1 khoản chờ xác nhận" |
| 2 | Bấm vào dải | — | Mở SCR-09: dòng "Tiền điện" 800.000 đ, đến hạn 22/12/2026, có [Ghi nhận] [Bỏ qua] |

#### TC-129 — Mẫu Nhắc xác nhận bắt đầu hôm nay, tạo sau 8:00 thì vào danh sách chờ ngay, không gửi thông báo

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng lần hôm nay không bị bỏ sót khi tạo mẫu muộn, và không có thông báo thừa (Q-22) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 21/12/2026, 9:00 |
| Truy vết | F1.11 bước B1b · US-12 AC-6 · FR-23, FR-29 · MSG-13 · SCR-08, SCR-09 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm "Tạo mới" ở SCR-07, nhập mẫu, giữ chế độ Nhắc xác nhận, bấm "Lưu" | `800.000` · `"Hoá đơn & tiện ích"` · `"Tiền điện"` · mỗi 1 tháng · ngày bắt đầu `21/12/2026` | Hiện MSG-13 "Đã tạo giao dịch định kỳ" |
| 2 | Mở SCR-09; xem thông báo trên điện thoại | — | Có lần "Tiền điện" 800.000 đ đến hạn 21/12/2026; không nhận MSG-22 cho "Tiền điện" |

#### TC-130 — Ghi nhận muộn thì giao dịch lấy ngày đến hạn

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng khoản ghi muộn vẫn nằm đúng ngày phát sinh, không làm lệch số liệu tháng (BR-14) |
| Loại | Chính |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 08/12/2026; lần "Tiền điện" chờ từ 05/12/2026 (xem đầu file) |
| Truy vết | F1.11 bước C1–C4 · US-16 AC-2 · FR-30 · BR-14 · SCR-09, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-09 | — | Có dòng "Tiền điện" 800.000 đ, đến hạn 05/12/2026 |
| 2 | Bấm [Ghi nhận] ở dòng đó | — | Dòng biến khỏi SCR-09 |
| 3 | Mở SCR-01 | — | Giao dịch "Tiền điện" 800.000 đ nằm ở nhóm ngày 05/12/2026, không ở 08/12/2026 |

#### TC-131 — Ghi nhận ngay trên thông báo nhắc

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm lối ghi nhanh nhất: không cần mở app |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, đã nhận MSG-22 cho mẫu "Tiền điện" (như TC-127) |
| Truy vết | F1.11 bước C2–C4 · US-16 AC-2 · FR-30 · MSG-22 · SCR-01, SCR-09 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Bấm [Ghi nhận] trên thông báo MSG-22 "Hôm nay có khoản Tiền điện 800.000 đ. Xác nhận ghi?" | — | Thông báo đóng |
| 2 | Mở app, xem SCR-01 và SCR-09 | — | SCR-01 có giao dịch "Tiền điện" 800.000 đ ngày 22/12/2026; SCR-09 không còn dòng "Tiền điện" |

#### TC-132 — Bỏ qua thì không tạo giao dịch

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng khoản không phát sinh không bị ghi; đồng thời kiểm lần đã bỏ qua không còn cách ghi nhận lại (chuyển bị cấm "Bỏ qua → Đã ghi") |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có lần "Tiền điện" đang chờ ngay (xem đầu file) |
| Truy vết | F1.11 bước C2a · US-16 AC-3 · FR-30 · SCR-09, SCR-01 · sơ đồ trạng thái, chuyển bị cấm 4 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-09 bấm [Bỏ qua] ở dòng "Tiền điện" | — | Dòng biến khỏi SCR-09 |
| 2 | Mở SCR-01 | — | Không có giao dịch "Tiền điện" nào |

#### TC-133 — Sửa rồi ghi thì giao dịch dùng thông tin đã sửa, ngày đến hạn giữ nguyên

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm cách ghi khi số tiền thực tế khác mẫu (vd hoá đơn điện tháng này cao hơn) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 08/12/2026; lần "Tiền điện" chờ từ 05/12/2026 (xem đầu file) |
| Truy vết | F1.11 bước C2b · US-16 AC-10 · FR-44 · BR-14 · SCR-09, SCR-02, SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-09 chọn "Sửa rồi ghi" ở dòng "Tiền điện" | — | Mở SCR-02 điền sẵn 800.000, "Hoá đơn & tiện ích", ngày 05/12/2026 |
| 2 | Sửa số tiền, bấm "Lưu" | `850.000` | Quay về SCR-09; không còn dòng "Tiền điện" |
| 3 | Mở SCR-01 | — | Giao dịch "Tiền điện" 850.000 đ nằm ở nhóm ngày 05/12/2026 |

#### TC-134 — Ở form sửa rồi ghi, ngày không đổi được

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng người dùng không dời được ngày của khoản định kỳ khi sửa (BR-14) |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có lần "Tiền điện" đang chờ ngay (xem đầu file) |
| Truy vết | F1.11 bước C2b1 · US-16 AC-10 · FR-44 · BR-14 · SCR-09, SCR-02 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-09 chọn "Sửa rồi ghi" ở dòng "Tiền điện" | — | SCR-02 hiện ngày 21/12/2026; ô ngày không chọn được |

#### TC-135 — Ghi nhận xong thì dải khoản chờ giảm số đếm

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng dải ở màn hình chính phản ánh đúng số khoản còn chờ |
| Loại | Chính |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có lần "Tiền điện" đang chờ ngay (xem đầu file) và lần "Tiền nước" 150.000 đ đang chờ (tạo: cùng cách, ghi chú "Tiền nước"; nguồn: FR-23, FR-29) |
| Truy vết | F1.11 bước C4 · F1.02 bước 4 · US-16 AC-2 · FR-30, FR-31 · SCR-01, SCR-09 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-01 | — | Có dải "Có 2 khoản chờ xác nhận" |
| 2 | Bấm vào dải, ở SCR-09 bấm [Ghi nhận] ở dòng "Tiền điện" | — | Dòng "Tiền điện" biến khỏi SCR-09 |
| 3 | Quay về SCR-01 | — | Dải hiện "Có 1 khoản chờ xác nhận" |

## 2. Lỗi và ngoại lệ

#### TC-136 — Vẫn tự ghi khi lúc 8:00 máy tắt, mất mạng hoặc dịch vụ thông báo đẩy lỗi

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng việc ghi không phụ thuộc vào điện thoại của người dùng — không lần nào bị mất (NFR-05) |
| Loại | Lỗi |
| Ưu tiên | Cao |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, trước 8:00; có mẫu "Gói cước" đến hạn 22/12/2026 (xem đầu file) |
| Truy vết | F1.11 bước A1a, A4a · US-15 AC-4 · FR-28 · NFR-05 · SCR-01 · SRS dòng lỗi 12, 13 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Trước 8:00 tạo 1 trong 3 tình huống (chạy lại TC cho từng tình huống, mỗi lần một mẫu mới) | tắt điện thoại · bật chế độ máy bay · giả lập dịch vụ thông báo đẩy lỗi (Q-23) | — |
| 2 | Sau 8:15 bật lại máy / mạng, mở SCR-01 | — | Nhóm ngày 22/12/2026 có giao dịch "Gói cước" 200.000 đ |

#### TC-137 — Vẫn vào danh sách chờ khi lúc 8:00 máy tắt, mất mạng hoặc dịch vụ thông báo đẩy lỗi

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng lời nhắc không mất dù người dùng không nhận được thông báo |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, trước 8:00; có mẫu "Tiền điện" đến hạn 22/12/2026 (xem đầu file) |
| Truy vết | F1.11 bước B1a, B3a · US-16 AC-6 · FR-29, FR-31 · NFR-05 · SCR-09 · SRS dòng lỗi 12, 13 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Trước 8:00 tạo 1 trong 3 tình huống (chạy lại TC cho từng tình huống, mỗi lần một mẫu mới) | tắt điện thoại · bật chế độ máy bay · giả lập dịch vụ thông báo đẩy lỗi (Q-23) | — |
| 2 | Sau 8:15 bật lại máy / mạng, mở SCR-09 | — | Có lần "Tiền điện" 800.000 đ đến hạn 22/12/2026 |

#### TC-138 — Vẫn tự ghi khi hôm nay người dùng đã tạo 200 giao dịch

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng giới hạn 200 / ngày không chặn khoản định kỳ (BR-17) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, trước 8:00, đã tạo 200 giao dịch nhập tay hôm nay (tạo: thêm 200 giao dịch qua F1.01; nguồn: FR-08); có mẫu "Gói cước" đến hạn 22/12/2026 (xem đầu file) |
| Truy vết | F1.11 bước A2b · US-15 AC-5 · FR-28, FR-08 · BR-17 · SCR-01 · SRS dòng lỗi 20 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Chờ (hoặc đặt giờ theo Q-23) tới 8:15, mở SCR-01 | `22/12/2026 8:15` | Nhóm ngày 22/12/2026 có giao dịch "Gói cước" 200.000 đ |

#### TC-139 — Vẫn tự ghi khi mẫu dùng danh mục mặc định đã ẩn

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ẩn danh mục không làm ngừng khoản định kỳ đang dùng nó (FR-22) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, trước 8:00; mẫu Tự động ghi chú "Netflix", 260.000 đ, danh mục "Giải trí", đến hạn 22/12/2026; "Giải trí" đang ẩn (tạo: ngày 21/12/2026 tạo mẫu qua F1.10 rồi ẩn "Giải trí" qua F1.09 luồng C; nguồn: FR-23, FR-22) |
| Truy vết | F1.11 bước A2a · US-15 AC-6 · FR-22, FR-28 · MSG-23 · SCR-01 · SRS dòng lỗi 21 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Chờ tới 8:15, xem thông báo trên điện thoại | `22/12/2026 8:00–8:15` | Nhận MSG-23 "Đã tự ghi Netflix 260.000 đ" |
| 2 | Mở SCR-01 | — | Có giao dịch "Netflix" 260.000 đ ngày 22/12/2026, danh mục "Giải trí" |

#### TC-140 — Ghi nhận vẫn tạo giao dịch khi hôm nay đã có 200 giao dịch

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng giới hạn 200 / ngày không chặn việc xác nhận khoản định kỳ (BR-17) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Hôm nay đã tạo 200 giao dịch nhập tay (tạo: thêm 200 giao dịch qua F1.01; nguồn: FR-08); có lần "Tiền điện" đang chờ ngay (xem đầu file) |
| Truy vết | F1.11 bước C2d · US-16 AC-7 · FR-30, FR-08 · BR-17 · SCR-09, SCR-01 · SRS dòng lỗi 20 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-09 bấm [Ghi nhận] ở dòng "Tiền điện" | — | Dòng biến khỏi SCR-09; không hiện MSG-08 |
| 2 | Mở SCR-01 | — | Có giao dịch "Tiền điện" 800.000 đ ngày 21/12/2026 |

#### TC-141 — Vẫn nhắc và ghi nhận được khi mẫu dùng danh mục mặc định đã ẩn

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng ẩn danh mục không làm mất lời nhắc hay chặn ghi nhận (FR-22) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 22/12/2026, trước 8:00; mẫu Nhắc xác nhận ghi chú "Netflix", 260.000 đ, danh mục "Giải trí", đến hạn 22/12/2026; "Giải trí" đang ẩn (tạo: như TC-139 nhưng chế độ Nhắc xác nhận; nguồn: FR-23, FR-22) |
| Truy vết | F1.11 bước C2d · US-16 AC-8 · FR-22, FR-29, FR-30 · MSG-22 · SCR-09, SCR-01 · SRS dòng lỗi 21 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Chờ tới 8:15, xem thông báo trên điện thoại | `22/12/2026 8:00–8:15` | Nhận MSG-22 "Hôm nay có khoản Netflix 260.000 đ. Xác nhận ghi?" |
| 2 | Mở SCR-09, bấm [Ghi nhận] ở dòng "Netflix" | — | Dòng biến khỏi SCR-09 |
| 3 | Mở SCR-01 | — | Có giao dịch "Netflix" 260.000 đ ngày 22/12/2026, danh mục "Giải trí" |

#### TC-142 — Không ghi nhận khi mất mạng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng lần chờ không bị mất khi ghi nhận thất bại (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có lần "Tiền điện" đang chờ ngay (xem đầu file) |
| Truy vết | F1.11 bước C3a · US-16 AC-9 · FR-30 · BR-06 · MSG-05 · SCR-09 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-09 | — | Có dòng "Tiền điện" |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Bấm [Ghi nhận] ở dòng "Tiền điện" | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; dòng "Tiền điện" vẫn ở SCR-09 |

#### TC-143 — Báo lỗi khi sửa rồi ghi mà để trống số tiền

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng form sửa rồi ghi kiểm tra dữ liệu như form thêm giao dịch |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tự động được |
| Điều kiện trước | Có lần "Tiền điện" đang chờ ngay (xem đầu file) |
| Truy vết | F1.11 bước C2b3 · US-16 AC-11 · FR-44, FR-03 · MSG-01 · SCR-09, SCR-02 · SRS dòng lỗi 1 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-09 chọn "Sửa rồi ghi" ở dòng "Tiền điện" | — | Mở SCR-02 điền sẵn 800.000 |
| 2 | Xoá trống số tiền, bấm "Lưu" | — | Hiện MSG-01 "Vui lòng nhập số tiền" tại ô số tiền; vẫn ở SCR-02 |

#### TC-144 — Không ghi khi sửa rồi ghi lúc mất mạng

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng thông tin vừa sửa không mất và lần vẫn chờ khi lưu thất bại (BR-06) |
| Loại | Lỗi |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Có lần "Tiền điện" đang chờ ngay (xem đầu file) |
| Truy vết | F1.11 bước C2b3 · US-16 AC-11 · FR-44 · BR-06 · MSG-05 · SCR-02 · SRS dòng lỗi 5 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Ở SCR-09 chọn "Sửa rồi ghi" ở dòng "Tiền điện", sửa số tiền | `850.000` | Ô số tiền hiện 850.000 |
| 2 | Tắt mạng thiết bị (bật chế độ máy bay) | — | Thiết bị báo không có mạng |
| 3 | Bấm "Lưu" | — | Hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"; form giữ 850.000; vẫn ở SCR-02 |

## 3. Giá trị biên

#### TC-145 — Ngày đến hạn 31 rơi vào 28/02 ở năm không nhuận

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng khoản hằng tháng không bị bỏ qua ở tháng thiếu ngày (BR-12) |
| Loại | Biên |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Mẫu Tự động ghi chú "Tiền nhà", 5.000.000 đ, danh mục "Nhà ở", mỗi 1 tháng, ngày bắt đầu 31/01/2027 (tạo: trước 31/01/2027 qua F1.10; nguồn: FR-23) |
| Truy vết | F1.11 · US-15 AC-3 · FR-25 · BR-12 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Đặt ngày giờ (Q-23), mở SCR-01 | `28/02/2027 8:15` | Có giao dịch "Tiền nhà" 5.000.000 đ ngày 28/02/2027 |

#### TC-146 — Ngày đến hạn 31 rơi vào 29/02 ở năm nhuận

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm rằng năm nhuận lấy đúng ngày cuối tháng 2 là 29 |
| Loại | Biên |
| Ưu tiên | Thấp |
| Cách chạy | Tay |
| Điều kiện trước | Mẫu như TC-145 nhưng ngày bắt đầu 31/01/2028 (tạo: trước 31/01/2028 qua F1.10; nguồn: FR-23) |
| Truy vết | F1.11 · US-15 AC-3 · FR-25 · BR-12 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Đặt ngày giờ (Q-23), mở SCR-01 | `29/02/2028 8:15` | Có giao dịch "Tiền nhà" 5.000.000 đ ngày 29/02/2028 |

#### TC-147 — Ngày đến hạn 30 và 31 đều rơi vào 30/04

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm tháng 30 ngày: ngày 30 giữ nguyên, ngày 31 lấy ngày cuối tháng |
| Loại | Biên |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | 2 mẫu Tự động mỗi 1 tháng, danh mục "Nhà ở", 1.000.000 đ: ghi chú "Ngày 30" ngày bắt đầu 30/03/2027 và ghi chú "Ngày 31" ngày bắt đầu 31/03/2027 (tạo: trước 30/03/2027 qua F1.10; nguồn: FR-23) |
| Truy vết | F1.11 · US-15 AC-3 · FR-25 · BR-12 · SCR-01 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Đặt ngày giờ (Q-23), mở SCR-01 | `30/04/2027 8:15` | Nhóm ngày 30/04/2027 có cả giao dịch "Ngày 30" và "Ngày 31" |

#### TC-148 — Lời nhắc ngày 31 gửi vào 28/02 ở năm không nhuận

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm quy tắc ngày cuối tháng cho chế độ Nhắc xác nhận |
| Loại | Biên |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Mẫu Nhắc xác nhận ghi chú "Tiền nhà", 5.000.000 đ, danh mục "Nhà ở", mỗi 1 tháng, ngày bắt đầu 31/01/2027 (tạo: trước 31/01/2027 qua F1.10; nguồn: FR-23) |
| Truy vết | F1.11 · US-16 AC-5 · FR-25, FR-29 · BR-12 · SCR-09 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Đặt ngày giờ (Q-23), mở SCR-09 | `28/02/2027 8:15` | Có lần "Tiền nhà" đến hạn 28/02/2027 |

## 4. Trạng thái

#### TC-149 — Lần chờ xác nhận không tự huỷ khi lần đến hạn tiếp theo đã tới

| Mục | Nội dung |
|---|---|
| Mục đích | Kiểm chuyển bị cấm "Chờ xác nhận → tự huỷ": khoản người dùng chưa xử lý không được tự biến mất (BR-14) |
| Loại | Trạng thái |
| Ưu tiên | Trung bình |
| Cách chạy | Tay |
| Điều kiện trước | Hôm nay là 21/12/2026, sau 8:00; mẫu ghi chú "Tiền điện", 800.000 đ, danh mục "Hoá đơn & tiện ích", mỗi 1 ngày, chế độ Nhắc xác nhận, ngày bắt đầu 21/12/2026 — lần 21/12 vào "Chờ xác nhận" ngay lúc lưu (tạo: tạo mẫu qua F1.10; nguồn: FR-23, FR-29, F1.11 bước B1b) |
| Truy vết | F1.11 bước C2c · US-16 AC-4 · FR-31 · BR-14 · SCR-09 · sơ đồ trạng thái, chuyển bị cấm 1 |
| Sẵn sàng | Có |

| Bước | Thao tác | Dữ liệu | Kết quả mong đợi |
|---|---|---|---|
| 1 | Mở SCR-09 | — | Có 1 dòng "Tiền điện" 800.000 đ, đến hạn 21/12/2026 |
| 2 | Không xử lý; đặt ngày giờ sang 22/12/2026 8:15 (Q-23), mở lại SCR-09 | `22/12/2026 8:15` | Có 2 dòng "Tiền điện": đến hạn 21/12/2026 và 22/12/2026; dòng 21/12 vẫn còn |
