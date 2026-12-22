---
type: diagram-activity
feature: expense-tracking
status: draft
updated: 2026-12-22
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_product/srs/pfa-srs.md
---

# Expense Tracking — Activity

> Xem dạng hình: [expense-tracking-activity.html](expense-tracking-activity.html)

Ký hiệu (UML 2.5): ● bắt đầu · ◉ kết thúc · ô bo góc = bước · hình thoi có câu hỏi = quyết định · hình thoi trống = gộp nhánh · [ ] = điều kiện nhánh. Ai làm từng bước ghi ở cột "Ai làm" của bảng.

## 1. F1.01 Thêm giao dịch

- **Loại:** activity — luồng 1 chức năng, 5 điểm rẽ nhánh, có vòng quay lại sau lỗi (diagram-selection.md mục 1, dòng 6)
- **Phạm vi:** bắt đầu khi bấm "+" trên SCR-01 … kết thúc khi về SCR-01 hoặc bị chặn bởi giới hạn 200 giao dịch
- **Liên quan:** F1.01, FRD mục 3.1; FR-01 → FR-08; BR-02, BR-04, BR-05, BR-06, BR-07, BR-17; MSG-01 → MSG-05, MSG-08, MSG-10

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    S("1. Bấm + trên SCR-01")
    M1{" "}
    A("2. Mở SCR-02<br/>loại Chi, ngày hôm nay")
    M2{" "}
    B("3. Nhập loại, số tiền,<br/>ngày, ghi chú, ảnh")
    M3{" "}
    C("4. Chọn danh mục<br/>(F1.07, F2.01)")
    M4{" "}
    D("5. Bấm Lưu (BR-07)")
    V1{"6. Số tiền, ngày<br/>hợp lệ?"}
    E1("6a–6c. Báo MSG-01,<br/>MSG-02 hoặc MSG-04")
    V2{"6. Đã chọn danh mục?"}
    E2("6d. Báo MSG-03")
    V3{"7. Dưới 200 giao dịch<br/>hôm nay? (BR-17)"}
    E3("7a. Báo MSG-08, không lưu")
    V4{"7. Có mạng? (BR-06)"}
    E4("7b. Báo MSG-05, giữ form")
    F("8. Lưu giao dịch<br/>và nguồn danh mục")
    G("9. Hiện MSG-10")
    V5{"9. Người dùng chọn?"}
    H("10. Về SCR-01<br/>tổng tháng tính lại")
    KT1@{ shape: fr-circ }
    KT2@{ shape: fr-circ }

    BD --> S
    S --> M1
    M1 --> A
    A --> M2
    M2 --> B
    B --> M3
    M3 --> C
    C --> M4
    M4 --> D
    D --> V1
    V1 -->|"[Không]"| E1
    E1 --> M2
    V1 -->|"[Có]"| V2
    V2 -->|"[Chưa]"| E2
    E2 --> M3
    V2 -->|"[Đã chọn]"| V3
    V3 -->|"[Đủ 200]"| E3
    E3 --> KT2
    V3 -->|"[Dưới 200]"| V4
    V4 -->|"[Không]"| E4
    E4 --> M4
    V4 -->|"[Có]"| F
    F --> G
    G --> V5
    V5 -->|"[Thêm khoản khác]"| M1
    V5 -->|"[Về danh sách]"| H
    H --> KT1
```

| # | Bước | Ai làm | Mô tả | Mã liên quan |
|---|---|---|---|---|
| 1–2 | Bấm + → Mở SCR-02 | Người dùng → App | Form thêm: loại Chi, ngày hôm nay, các trường khác trống | FRD 3.1 bước 1–2; FR-01, FR-02 |
| 3 | Nhập dữ liệu | Người dùng | Loại, số tiền, ngày, ghi chú (tuỳ chọn), ảnh (tuỳ chọn — F1.06). Đổi loại Thu ↔ Chi khi đã có danh mục → bỏ chọn danh mục (bước 3a, không vẽ để hình gọn) | FRD 3.1 bước 3, 3a; FR-16, BR-08 |
| 4 | Chọn danh mục | Người dùng | SCR-03, có đề xuất AI khi ô trống (xem [expense-tracking-sequence.html](expense-tracking-sequence.html) — mục 1) | FRD 3.1 bước 4; F1.07, F2.01 |
| 5 | Bấm Lưu | Người dùng | Bấm nhiều lần chỉ xử lý lần đầu (bước 5a) | FR-07, BR-07 |
| 6, 6a–6c | Số tiền, ngày hợp lệ? | App | Trống → MSG-01; ngoài 1.000 – 10.000.000.000 đ → MSG-02; ngày tương lai → MSG-04. Không lưu, giữ dữ liệu, quay lại nhập | FRD 3.1 bước 6a–6c; FR-03, FR-04, BR-05 |
| 6d | Đã chọn danh mục? | App | Chưa → MSG-03, quay lại chọn danh mục | FRD 3.1 bước 6d; FR-15, BR-02 |
| 7, 7a | Dưới 200 giao dịch hôm nay? | App | Đủ 200 (không tính giao dịch do định kỳ ghi) → MSG-08, kết thúc, giữ form | FRD 3.1 bước 7a; FR-08, BR-17 |
| 7b | Có mạng? | App | Mất mạng → MSG-05, giữ form, người dùng bấm Lưu lại | FRD 3.1 bước 7b; FR-06, BR-06 |
| 8–9 | Lưu → MSG-10 | App | Lưu kèm nguồn danh mục, thời điểm tạo; hộp MSG-10 có 2 nút | FRD 3.1 bước 8–9; FR-05, BR-04 |
| 9a, 10 | Người dùng chọn? | Người dùng | [Thêm khoản khác] → form trống (về bước 2); [Về danh sách] → SCR-01 | FRD 3.1 bước 9a, 10 |

Không vẽ: thoát app giữa chừng (bước \*a — không lưu nháp, lần sau mở form trống) vì có thể xảy ra ở mọi bước 2–5.

## 2. F1.11 Ghi / nhắc giao dịch định kỳ lúc 8:00

- **Loại:** activity — luồng tự chạy theo lịch, rẽ 2 nhánh theo chế độ của mẫu (diagram-selection.md mục 1, dòng 6); ai làm ghi ở cột "Ai làm"
- **Phạm vi:** bắt đầu lúc 8:00 ngày đến hạn … kết thúc khi lần định kỳ "Đã ghi" (đã báo MSG-23) hoặc vào "Chờ xác nhận" (đã báo MSG-22)
- **Liên quan:** F1.11, FRD mục 3.11 (A, B); FR-25, FR-28, FR-29, FR-31; BR-11, BR-12, BR-17; MSG-22, MSG-23; NFR-05; Q-22

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    A("1. Lấy các lần đến hạn<br/>lúc 8:00")
    V1{"2. Chế độ của mẫu?"}
    B("3. Tạo giao dịch<br/>ngày = ngày đến hạn")
    C("4. Lần sang Đã ghi,<br/>gửi MSG-23")
    D("2a. Lần sang<br/>Chờ xác nhận")
    E("2a1. Gửi MSG-22,<br/>hiện dải chờ xác nhận")
    KT1@{ shape: fr-circ }
    KT2@{ shape: fr-circ }

    BD --> A
    A --> V1
    V1 -->|"[Tự động]"| B
    B --> C
    C --> KT1
    V1 -->|"[Nhắc xác nhận]"| D
    D --> E
    E --> KT2
```

| # | Bước | Ai làm | Mô tả | Mã liên quan |
|---|---|---|---|---|
| 1 | Lấy các lần đến hạn lúc 8:00 | Hệ thống (lịch tự động) | Ngày đến hạn tính theo chu kỳ; ngày 29–31 không có → ngày cuối tháng. Máy người dùng tắt / mất mạng lúc 8:00 vẫn chạy. Mẫu bắt đầu hôm nay nhưng tạo sau 8:00: lần hôm nay xử lý ngay lúc lưu mẫu (ghi / vào "Chờ xác nhận"), không gửi MSG-23 / MSG-22 | FRD 3.11 A1, B1, A1a, A1b, B1b; FR-25, BR-12; SRS dòng lỗi 12; FR-28, FR-29 (BA chốt 2026-12-21, Q-22) |
| 2 | Chế độ của mẫu? | Hệ thống (lịch tự động) | Chế độ chọn khi tạo mẫu | BR-10 |
| 3 | Tự động: tạo giao dịch | Hệ thống (lịch tự động) | Theo thông tin riêng của lần (nếu có) hoặc của mẫu; không tính vào giới hạn 200 / ngày; danh mục đã ẩn vẫn ghi | FRD 3.11 A2, A2a, A2b; FR-28, BR-17; dòng lỗi 20, 21 |
| 4 | Lần sang Đã ghi, gửi MSG-23 | Hệ thống (lịch tự động), qua Dịch vụ thông báo đẩy | Gửi trong 8:00 – 8:15; `{tên}` = ghi chú, trống thì tên danh mục. Dịch vụ lỗi → không có thông báo, người dùng thấy khi mở app. Người dùng bấm thông báo → mở SCR-01, thấy giao dịch vừa ghi | FRD 3.11 A3–A5, A4a; BR-11, NFR-05; dòng lỗi 13 |
| 2a | Nhắc xác nhận: lần sang Chờ xác nhận | Hệ thống (lịch tự động) | | FRD 3.11 B2; FR-29 |
| 2a1 | Gửi MSG-22, hiện dải chờ xác nhận | Hệ thống (lịch tự động), qua Dịch vụ thông báo đẩy; App | MSG-22 kèm 2 nút Bỏ qua / Ghi nhận; dải "Có n khoản chờ xác nhận" trên SCR-01. Người dùng xử lý tiếp ở mục 3 | FRD 3.11 B3–B4; FR-31, MSG-22 |

## 3. F1.11 Xử lý lần chờ xác nhận

- **Loại:** activity — 3 lựa chọn của người dùng, có kiểm tra mạng trước khi ghi (diagram-selection.md mục 1, dòng 6)
- **Phạm vi:** bắt đầu khi người dùng bấm thông báo MSG-22 hoặc dải "Có n khoản chờ xác nhận" … kết thúc khi lần định kỳ "Bỏ qua", "Đã ghi" hoặc vẫn "Chờ xác nhận" vì mất mạng
- **Liên quan:** F1.11, FRD mục 3.11 (C); FR-30, FR-31; BR-06, BR-14; MSG-01 → MSG-03, MSG-05

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    A("1. Mở SCR-09<br/>danh sách chờ xác nhận")
    V1{"2. Người dùng chọn?"}
    B("2a. Lần sang Bỏ qua,<br/>không tạo giao dịch")
    C("2b. Mở SCR-02 điền sẵn,<br/>khoá ngày đến hạn")
    D("2b1. Sửa rồi bấm Lưu,<br/>kiểm tra như F1.01")
    M1{" "}
    V2{"3. Có mạng? (BR-06)"}
    F("4. Tạo giao dịch ngày đến hạn,<br/>lần sang Đã ghi")
    H("3a. Báo MSG-05,<br/>vẫn Chờ xác nhận")
    KT1@{ shape: fr-circ }
    KT2@{ shape: fr-circ }
    KT3@{ shape: fr-circ }

    BD --> A
    A --> V1
    V1 -->|"[Bỏ qua]"| B
    B --> KT1
    V1 -->|"[Sửa trước khi ghi]"| C
    C --> D
    D --> M1
    V1 -->|"[Ghi nhận]"| M1
    M1 --> V2
    V2 -->|"[Có]"| F
    F --> KT2
    V2 -->|"[Không]"| H
    H --> KT3
```

| # | Bước | Ai làm | Mô tả | Mã liên quan |
|---|---|---|---|---|
| 1–2 | Mở SCR-09 → Người dùng chọn? | Người dùng → App | Từ thông báo MSG-22 hoặc dải "Có n khoản chờ xác nhận" trên SCR-01 | FRD 3.11 B4–B5, C1; FR-31 |
| 2a | Bỏ qua | Người dùng → App | Lần sang "Bỏ qua", không tạo giao dịch | FRD 3.11 C2a; FR-30 |
| 2b, 2b1 | Sửa trước khi ghi | Người dùng → App | Mở SCR-02 điền sẵn, ngày không đổi được; lỗi nhập báo MSG-01 → MSG-03 như F1.01 (mục 1, bước 6) | FRD 3.11 C2b (BA chốt 2026-12-20) |
| 3, 4, 3a | Có mạng? → Ghi nhận | App | Tạo giao dịch ngày = ngày đến hạn kể cả khi ghi muộn, dải giảm số đếm; mất mạng → MSG-05, lần vẫn chờ | FRD 3.11 C2–C4, C3a; FR-30, BR-06, BR-14 |

Không vẽ: người dùng chưa xử lý — lần ở "Chờ xác nhận" mãi, không tự huỷ (FRD 3.11 C2c, BR-14); mẫu bị xoá khi có lần chờ — xem [expense-tracking-state.html](expense-tracking-state.html) — mục 1.

## Câu hỏi mở

- Không có. Q-22 đã chốt 2026-12-21 (mục 2, dòng 1).
