---
type: diagram-flows
feature: expense-tracking
status: in-review
change_request: CR-20261221-001
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_product/srs/pfa-srs.md
---

# Expense Tracking — Flows

> Xem dạng hình: [expense-tracking-flows.html](expense-tracking-flows.html)

## 1. F1.01 Thêm giao dịch

- **Loại:** activity — 2 vai trò (Người dùng, App), 5 điểm rẽ nhánh (diagram-selection.md mục 2)
- **Phạm vi:** bắt đầu khi bấm "+" trên SCR-01 … kết thúc khi về SCR-01 hoặc bị chặn bởi giới hạn 200 giao dịch
- **Liên quan:** F1.01, FRD mục 3.1; FR-01 → FR-08; BR-02, BR-04, BR-05, BR-06, BR-07, BR-17; MSG-01 → MSG-05, MSG-08, MSG-10

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    S(["Bấm + trên SCR-01"])
    A["Mở SCR-02<br/>loại Chi, ngày hôm nay"]
    B["Nhập loại, số tiền,<br/>ngày, ghi chú, ảnh"]
    C["Chọn danh mục<br/>(F1.07, F2.01)"]
    D["Bấm Lưu (BR-07)"]
    V1{"Số tiền, ngày<br/>hợp lệ?"}
    E1["Báo MSG-01, MSG-02<br/>hoặc MSG-04"]
    V2{"Đã chọn danh mục?"}
    E2["Báo MSG-03"]
    V3{"Dưới 200 giao dịch<br/>hôm nay? (BR-17)"}
    E3(["Báo MSG-08, không lưu"])
    V4{"Có mạng? (BR-06)"}
    E4["Báo MSG-05, giữ form"]
    F["Lưu giao dịch<br/>và nguồn danh mục"]
    G["Hiện MSG-10"]
    V5{"Người dùng chọn?"}
    H(["Về SCR-01<br/>tổng tháng tính lại"])
    KT@{ shape: fr-circ }

    BD --> S
    S --> A
    A --> B
    B --> C
    C --> D
    D --> V1
    V1 -->|"Không"| E1
    E1 --> B
    V1 -->|"Có"| V2
    V2 -->|"Không"| E2
    E2 --> C
    V2 -->|"Có"| V3
    V3 -->|"Không"| E3
    V3 -->|"Có"| V4
    V4 -->|"Không"| E4
    E4 --> D
    V4 -->|"Có"| F
    F --> G
    G --> V5
    V5 -->|"Thêm khoản khác"| A
    V5 -->|"Về danh sách"| H
    H --> KT
    E3 --> KT
```

Ký hiệu: chấm đen ● = bắt đầu; vòng tròn ◉ = kết thúc.

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Bấm + → Mở SCR-02 | Form thêm: loại Chi, ngày hôm nay, các trường khác trống | FRD 3.1 bước 1–2; FR-01, FR-02 |
| 2 | Nhập dữ liệu | Loại, số tiền, ngày, ghi chú (tuỳ chọn), ảnh (tuỳ chọn — F1.06). Đổi loại Thu ↔ Chi khi đã có danh mục → bỏ chọn danh mục (bước 3a, không vẽ để hình gọn) | FRD 3.1 bước 3, 3a; FR-16, BR-08 |
| 3 | Chọn danh mục | SCR-03, có đề xuất AI khi ô trống (sơ đồ mục 2) | FRD 3.1 bước 4; F1.07, F2.01 |
| 4 | Bấm Lưu | Bấm nhiều lần chỉ xử lý lần đầu (bước 5a) | FR-07, BR-07 |
| 5 | Số tiền, ngày hợp lệ? | Trống → MSG-01; ngoài 1.000 – 10.000.000.000 đ → MSG-02; ngày tương lai → MSG-04. Không lưu, giữ dữ liệu, quay lại nhập | FRD 3.1 bước 6a–6c; FR-03, FR-04, BR-05 |
| 6 | Đã chọn danh mục? | Chưa → MSG-03, quay lại chọn danh mục | FRD 3.1 bước 6d; FR-15, BR-02 |
| 7 | Dưới 200 giao dịch hôm nay? | Đủ 200 (không tính giao dịch do định kỳ ghi) → MSG-08, kết thúc, giữ form | FRD 3.1 bước 7a; FR-08, BR-17 |
| 8 | Có mạng? | Mất mạng → MSG-05, giữ form, người dùng bấm Lưu lại | FRD 3.1 bước 7b; FR-06, BR-06 |
| 9 | Lưu → MSG-10 | Lưu kèm nguồn danh mục, thời điểm tạo; hộp MSG-10 có 2 nút | FRD 3.1 bước 8–9; FR-05, BR-04 |
| 10 | Người dùng chọn? | [Thêm khoản khác] → form trống; [Về danh sách] → SCR-01 | FRD 3.1 bước 9a, 10 |

Không vẽ: thoát app giữa chừng (bước \*a — không lưu nháp, lần sau mở form trống) vì có thể xảy ra ở mọi bước 2–5.

## 2. F2.01 Đề xuất danh mục

- **Loại:** sequence — gọi Dịch vụ AI, có chờ tối đa 3 giây, hết giờ và trả lời không hợp lệ (diagram-selection.md mục 2)
- **Phạm vi:** bắt đầu khi người dùng mở ô danh mục ở SCR-02 / SCR-08 … kết thúc khi danh mục được chọn và ghi nguồn danh mục
- **Liên quan:** F2.01, F1.07, FRD mục 3.12; FR-33, FR-34; BR-03, BR-04; MSG-21; NFR-07

```mermaid
sequenceDiagram
    participant U as Người dùng
    participant A as App
    participant AI as Dịch vụ AI
    U->>A: Mở ô danh mục
    alt Ô đã có danh mục (BR-03)
        A-->>U: SCR-03 chỉ có danh sách
    else Ô đang trống
        A->>AI: Gửi loại, số tiền, ghi chú (NFR-07)
        A-->>U: Mở SCR-03 với danh sách, chờ đề xuất
        alt Trả lời trong 3 giây (BR-03)
            AI-->>A: 1 danh mục đề xuất
            alt Đang hiện và cùng loại
                A-->>U: Hiện đề xuất ở đầu danh sách
            else Không hợp lệ
                A-->>U: Hiện MSG-21
            end
        else Quá 3 giây hoặc lỗi (FR-34)
            A-->>U: Hiện MSG-21, bỏ qua trả lời đến muộn
        end
    end
    alt Giữ đề xuất
        U->>A: Chọn danh mục đề xuất
        A-->>U: Điền ô, nguồn "Giữ đề xuất"
    else Chọn danh mục có sẵn khác
        U->>A: Chọn danh mục
        A-->>U: Điền ô, nguồn "Tự chọn"
    else Tạo danh mục mới (F1.08)
        U->>A: Tạo và lưu danh mục mới
        A-->>U: Điền ô, nguồn "Tạo mới"
    end
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Mở ô danh mục | Ở SCR-02 (giao dịch) hoặc SCR-08 (mẫu định kỳ); kể cả khi chưa có ghi chú | FRD 3.12 bước 1 |
| 2 | Ô đã có danh mục | Không hỏi Dịch vụ AI | FRD 3.12 bước 1a; BR-03 |
| 3 | Gửi cho Dịch vụ AI | Chỉ loại, số tiền, ghi chú — không gửi ảnh, tên, email, số điện thoại | FRD 3.12 bước 2; FR-33, NFR-07 |
| 4 | Chờ tối đa 3 giây | Danh sách hiện ngay; đề xuất đến trong 3 giây thì chèn lên đầu | FRD 3.12 bước 3–4; BR-03 |
| 5 | Kiểm tra đề xuất | Phải là danh mục đang hiện, cùng loại với form, có trong bộ danh mục của tài khoản; không hợp lệ → như hết giờ | FRD 3.12 bước 5, 5a (BA chốt 2026-12-20) |
| 6 | Quá 3 giây hoặc lỗi | Hiện MSG-21; trả lời đến muộn bị bỏ qua; người dùng vẫn chọn và lưu bình thường | FRD 3.12 bước 4a; FR-34 |
| 7 | Nguồn danh mục | Giữ đề xuất / Tự chọn / Tạo mới — ghi khi lưu giao dịch | FRD 3.12 bước 6, 6a, 6b; BR-04 |

## 3. F1.11 Ghi / nhắc giao dịch định kỳ

- **Loại:** swimlane — 4 vai trò (Hệ thống (lịch tự động), Dịch vụ thông báo đẩy, App, Người dùng), chuyển qua lại nhiều lần (diagram-selection.md mục 2)
- **Phạm vi:** bắt đầu lúc 8:00 ngày đến hạn … kết thúc khi lần định kỳ "Đã ghi", "Bỏ qua" hoặc vẫn "Chờ xác nhận"
- **Liên quan:** F1.11, FRD mục 3.11; FR-25, FR-28 → FR-31; BR-06, BR-11, BR-14, BR-17; MSG-05, MSG-22, MSG-23; NFR-05

```plantuml
@startuml
skinparam shadowing false
skinparam ArrowColor #555555
|Hệ thống (lịch tự động)|
start
:8:00 ngày đến hạn, lấy các lần đến hạn hôm nay;
note right
  Mẫu bắt đầu hôm nay, tạo sau 8:00:
  xử lý ngay lúc lưu mẫu,
  không gửi thông báo đẩy (Q-22)
end note
if (Chế độ của mẫu?) then (Tự động)
  :Tạo giao dịch, ngày = ngày đến hạn (FR-28);
  note right
    Vẫn ghi khi danh mục đã ẩn
    hoặc hôm nay đã đủ 200 giao dịch
  end note
  :Lần sang "Đã ghi";
  |Dịch vụ thông báo đẩy|
  :Gửi MSG-23 trong 8:00 - 8:15;
  |Người dùng|
  :Bấm thông báo;
  |App|
  :Mở SCR-01, thấy giao dịch vừa ghi;
  stop
else (Nhắc xác nhận)
  :Lần sang "Chờ xác nhận" (FR-29);
  |Dịch vụ thông báo đẩy|
  :Gửi MSG-22 kèm Bỏ qua / Ghi nhận;
  |App|
  :Hiện dải "Có n khoản chờ xác nhận" (FR-31);
  |Người dùng|
  :Bấm thông báo hoặc dải;
  |App|
  :Mở SCR-09;
  |Người dùng|
  if (Bấm Bỏ qua?) then (Có)
    |App|
    :Lần sang "Bỏ qua", không tạo giao dịch;
    stop
  else (Không)
    if (Sửa trước khi ghi?) then (Có)
      |App|
      :Mở SCR-02 điền sẵn, ngày khoá = ngày đến hạn;
      |Người dùng|
      :Sửa rồi bấm Lưu;
      |App|
      :Kiểm tra như F1.01 bước 6;
    else (Không, bấm Ghi nhận)
    endif
    |App|
    if (Có mạng? (BR-06)) then (Có)
      :Tạo giao dịch, ngày = ngày đến hạn (BR-14);
      :Lần sang "Đã ghi", dải giảm số đếm;
      stop
    else (Không)
      :Báo MSG-05, lần vẫn "Chờ xác nhận";
      stop
    endif
  endif
endif
@enduml
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | 8:00 lấy các lần đến hạn | Ngày đến hạn tính theo chu kỳ; ngày 29–31 không có → ngày cuối tháng. Máy người dùng tắt / mất mạng lúc 8:00 vẫn chạy. Mẫu bắt đầu hôm nay nhưng tạo sau 8:00: lần hôm nay xử lý ngay lúc lưu mẫu (ghi / vào "Chờ xác nhận"), không gửi MSG-23 / MSG-22 | FRD 3.11 A1, B1, A1a, A1b, B1b; FR-25, BR-12; SRS dòng lỗi 12; FR-28, FR-29 (BA chốt 2026-12-21, Q-22) |
| 2 | Tự động: tạo giao dịch | Theo thông tin riêng của lần (nếu có) hoặc của mẫu; không tính vào giới hạn 200 / ngày; danh mục đã ẩn vẫn ghi | FRD 3.11 A2, A2a, A2b; FR-28, BR-17; dòng lỗi 20, 21 |
| 3 | Gửi MSG-23 / MSG-22 | Qua Dịch vụ thông báo đẩy trong 8:00 – 8:15; `{tên}` = ghi chú, trống thì tên danh mục. Dịch vụ lỗi → không có thông báo, người dùng thấy khi mở app | FRD 3.11 A4, B3, A4a; BR-11, NFR-05; dòng lỗi 13 |
| 4 | Dải "Có n khoản chờ xác nhận" | Trên SCR-01, bấm vào mở SCR-09 | FRD 3.11 B4–B5; FR-31 |
| 5 | Bỏ qua | Lần sang "Bỏ qua", không tạo giao dịch | FRD 3.11 C2a; FR-30 |
| 6 | Sửa trước khi ghi | Mở SCR-02 điền sẵn, ngày không đổi được; lỗi nhập báo MSG-01 → MSG-03 như F1.01 | FRD 3.11 C2b (BA chốt 2026-12-20) |
| 7 | Có mạng? → Ghi nhận | Tạo giao dịch ngày = ngày đến hạn kể cả khi ghi muộn; mất mạng → MSG-05, lần vẫn chờ | FRD 3.11 C3, C3a; FR-30, BR-06, BR-14 |

Không vẽ: người dùng chưa xử lý — lần ở "Chờ xác nhận" mãi, không tự huỷ (FRD 3.11 C2c, BR-14); mẫu bị xoá khi có lần chờ — xem sơ đồ trạng thái [expense-tracking-states.md](expense-tracking-states.md).

## Câu hỏi mở
- Không có. Q-22 đã chốt 2026-12-21 (mục 3, dòng 1).
