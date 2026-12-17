---
type: diagram-flows
feature: expense-tracking
status: draft
updated: 2026-12-17
sources:
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
---

# Expense Tracking — Flows

> Xem dạng hình: [expense-tracking-flows.html](expense-tracking-flows.html)

Sơ đồ luồng chi tiết — nguồn cho FRD của feature này. SRS không trỏ tới file này (chỉ có sơ đồ tổng).

Không vẽ ở file này, kèm lý do:

- **Xem, lọc, tìm (Discovery 5.2 bước 1–3):** gần như thẳng, chỉ có nhánh "không có kết quả" — đã có ở user flow, flow 2.
- **Giao dịch định kỳ (Discovery 5.3):** 3 vai trò (Người dùng, Hệ thống lịch tự động, Dịch vụ thông báo đẩy) → `/diagram-swimlane`; vòng đời lần định kỳ → `/diagram-state`.
- **Lần gọi dịch vụ AI theo thời gian** (chờ 3 giây, lỗi) → `/diagram-sequence`; ở đây chỉ là 1 điểm rẽ.
- **Ẩn / hiện danh mục mặc định:** 1 bước, không rẽ nhánh (BR-15, FR-22).

## 1. Thêm giao dịch

- **Loại:** activity — 2 vai trò (Người dùng, App), nhiều điểm rẽ nhánh (diagram-selection.md mục 1, dòng 6)
- **Phạm vi:** từ lúc bấm "+" tới khi lưu xong (MSG-10); bước chọn danh mục vẽ riêng ở mục 1.1
- **Liên quan:** F1.01, F1.06, F1.07, F2.01; FR-01 → FR-08, FR-15; BR-02, BR-04 → BR-07, BR-17; DEC-10, DEC-12; MSG-01 → MSG-08, MSG-10

```mermaid
flowchart TD
    S(["Bấm + (F1.01)"])
    A["Mở form: loại Chi,<br/>ngày hôm nay"]
    B["Nhập loại, số tiền, ngày<br/>ghi chú, ảnh"]
    C1{"Dữ liệu hợp lệ?"}
    E1["Báo lỗi tại ô<br/>MSG-01, 02, 04, 06"]
    D["Chọn danh mục<br/>(mục 1.1)"]
    L["Bấm Lưu"]
    C2{"Đã chọn danh mục?"}
    E2["Báo MSG-03"]
    C3{"Có mạng?"}
    E3["MSG-05, giữ form"]
    C4{"Đã tạo đủ 200<br/>giao dịch hôm nay?"}
    E4(["MSG-08, không lưu"])
    SV["Lưu giao dịch và<br/>nguồn danh mục (BR-04)"]
    M10{"MSG-10: làm gì tiếp?"}
    E(["Về danh sách"])

    S --> A
    A --> B
    B --> C1
    C1 -->|"Không"| E1
    E1 --> B
    C1 -->|"Có"| D
    D --> L
    L --> C2
    C2 -->|"Không"| E2
    E2 --> D
    C2 -->|"Có"| C3
    C3 -->|"Không"| E3
    E3 --> L
    C3 -->|"Có"| C4
    C4 -->|"Có"| E4
    C4 -->|"Không"| SV
    SV --> M10
    M10 -->|"Về danh sách"| E
    M10 -->|"Thêm khoản khác"| A
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Bấm + → Mở form | Loại mặc định Chi, ngày mặc định hôm nay | FR-01 |
| 2 | Nhập thông tin | Bắt buộc: loại, số tiền, ngày; tuỳ chọn: ghi chú (≤ 200 ký tự), 1 ảnh JPG / PNG ≤ 5MB. Đổi Thu ↔ Chi sau khi đã chọn danh mục thì bỏ chọn danh mục (BR-08) | FR-02, FR-14, FR-16 |
| 3 | Dữ liệu hợp lệ? | Số tiền 1.000 – 10.000.000.000 đ; ngày không ở tương lai; ảnh đúng định dạng, dung lượng. Sai → báo tại ô, giữ form | FR-03, FR-04, FR-14, BR-05 |
| 4 | Chọn danh mục | Xem mục 1.1 | FR-17, FR-33 |
| 5 | Đã chọn danh mục? | Danh mục bắt buộc, cùng loại với giao dịch | FR-15, BR-02 |
| 6 | Có mạng? | Mất mạng → không lưu, giữ dữ liệu trên form | FR-06, BR-06 |
| 7 | Đã tạo đủ 200 giao dịch hôm nay? | Kiểm khi bấm Lưu, đếm giao dịch **tạo** trong ngày | FR-08, BR-17, DEC-10, DEC-12 |
| 8 | Lưu giao dịch | Ghi kèm nguồn danh mục; bấm Lưu nhiều lần chỉ tạo 1 giao dịch | FR-05, FR-07, BR-04, BR-07 |
| 9 | MSG-10: làm gì tiếp? | [Về danh sách] → SCR-01; [Thêm khoản khác] → form trống | FR-05 |

Không vẽ: thoát app khi đang nhập → không lưu nháp, mở lại là form trống (Discovery mục 10).

### 1.1 Chọn danh mục

- **Loại:** activity — hình nhỏ cho bước 4 của mục 1, dùng chung cho form giao dịch định kỳ
- **Phạm vi:** từ lúc mở ô danh mục tới khi đã chọn được danh mục
- **Liên quan:** F1.07, F1.08, F2.01; FR-17, FR-18, FR-19, FR-33, FR-34; BR-03, BR-04, BR-17; DEC-03; MSG-07, MSG-08, MSG-21

```mermaid
flowchart TD
    S(["Mở ô danh mục"])
    C1{"Ô đang trống?"}
    AI["Gửi thông tin giao dịch<br/>cho dịch vụ AI"]
    C2{"Trả lời trong 3 giây?"}
    SG["Hiện 1 đề xuất<br/>ở đầu danh sách"]
    NS["Chỉ hiện danh sách<br/>kèm MSG-21"]
    LS["Hiện danh mục<br/>cùng loại"]
    C3{"Người dùng chọn"}
    N["Nhập tên danh mục mới"]
    C4{"Tên hợp lệ và<br/>chưa đủ 50?"}
    E4["MSG-07 hoặc MSG-08"]
    E(["Đã chọn danh mục<br/>ghi nguồn (BR-04)"])

    S --> C1
    C1 -->|"Có"| AI
    C1 -->|"Không"| LS
    AI --> C2
    C2 -->|"Có"| SG
    C2 -->|"Không"| NS
    SG --> C3
    NS --> C3
    LS --> C3
    C3 -->|"Giữ đề xuất AI"| E
    C3 -->|"Chọn có sẵn"| E
    C3 -->|"Tạo mới"| N
    N --> C4
    C4 -->|"Không"| E4
    E4 --> N
    C4 -->|"Có"| E
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Ô đang trống? | Chỉ hỏi dịch vụ AI khi ô danh mục trống, kể cả khi chưa có ghi chú | BR-03, DEC-03, FR-33 |
| 2 | Trả lời trong 3 giây? | Có → 1 đề xuất ở đầu danh sách. Quá 3 giây hoặc lỗi → bỏ qua đề xuất, hiện MSG-21, vẫn chọn và lưu bình thường | FR-33, FR-34, MSG-21 |
| 3 | Người dùng chọn | "Giữ đề xuất AI" chỉ có khi có đề xuất. Nguồn danh mục ghi theo cách chọn: giữ đề xuất / tự chọn / tạo mới | FR-17, BR-04 |
| 4 | Tên hợp lệ và chưa đủ 50? | Tên 2–30 ký tự, không trùng trong cùng loại (MSG-07); đã có 50 danh mục tự tạo (MSG-08) | FR-18, FR-19, BR-17 |
| 5 | Đã chọn danh mục | Danh mục mới tạo được chọn luôn | FR-18 |

## 2. Sửa, xoá giao dịch

Hai nhánh tách nhau ngay sau khi mở giao dịch, nên vẽ thành 2 hình. Cả 2 bắt đầu từ: bấm vào một giao dịch ở danh sách → mở form ở chế độ sửa (SCR-02).

### 2.1 Sửa giao dịch

- **Loại:** activity — 2 vai trò, có rẽ nhánh (diagram-selection.md mục 1, dòng 6)
- **Phạm vi:** từ lúc mở giao dịch tới khi cập nhật xong (MSG-11)
- **Liên quan:** F1.04; FR-12; BR-05, BR-06, BR-08, BR-19; MSG-01 → MSG-06, MSG-11

```mermaid
flowchart TD
    S(["Bấm vào giao dịch (F1.04)"])
    ED["Sửa thông tin, chọn lại<br/>danh mục nếu cần"]
    C1{"Dữ liệu hợp lệ?"}
    E1["Báo lỗi tại ô<br/>MSG-01 đến 04, 06"]
    C2{"Có mạng?"}
    E2["MSG-05, giữ form"]
    SV["Cập nhật chỉ giao dịch<br/>này (BR-19)"]
    E(["MSG-11 Đã cập nhật"])

    S --> ED
    ED --> C1
    C1 -->|"Không"| E1
    E1 --> ED
    C1 -->|"Có"| C2
    C2 -->|"Không"| E2
    E2 --> ED
    C2 -->|"Có"| SV
    SV --> E
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Sửa thông tin | Như khi thêm: đổi Thu ↔ Chi thì bỏ chọn danh mục; chọn danh mục theo mục 1.1 | FR-12, FR-16, BR-08 |
| 2 | Dữ liệu hợp lệ? | Kiểm như khi thêm, gồm cả "đã chọn danh mục" (MSG-03) | FR-03, FR-04, FR-14, FR-15 |
| 3 | Có mạng? | Mất mạng → không lưu, giữ form | FR-06, BR-06 |
| 4 | Cập nhật | Giao dịch do định kỳ tạo: chỉ sửa giao dịch đó, không đổi mẫu định kỳ | FR-12, BR-19 |

### 2.2 Xoá giao dịch

- **Loại:** activity — 2 vai trò, có rẽ nhánh (diagram-selection.md mục 1, dòng 6)
- **Phạm vi:** từ lúc bấm "Xoá" trong form sửa tới khi xoá xong (MSG-12)
- **Liên quan:** F1.05; FR-13; BR-06, BR-09, BR-19; DEC-04; MSG-05, MSG-12, MSG-20

```mermaid
flowchart TD
    S(["Bấm Xoá trong form sửa (F1.05)"])
    C1{"MSG-20: Xoá<br/>giao dịch này?"}
    BK(["Quay lại form sửa"])
    C2{"Có mạng?"}
    E2["MSG-05, không xoá"]
    DL["Xoá hẳn chỉ giao dịch<br/>này (BR-09, BR-19)"]
    E(["MSG-12 Đã xoá"])

    S --> C1
    C1 -->|"Huỷ"| BK
    C1 -->|"Xoá"| C2
    C2 -->|"Không"| E2
    E2 --> BK
    C2 -->|"Có"| DL
    DL --> E
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | MSG-20: Xoá giao dịch này? | Luôn hỏi xác nhận; [Huỷ] quay lại form | FR-13, BR-09, DEC-04 |
| 2 | Có mạng? | Mất mạng → không xoá | FR-13, BR-06 |
| 3 | Xoá hẳn | Không có thùng rác; giao dịch do định kỳ tạo chỉ xoá giao dịch đó, không đổi mẫu | BR-09, BR-19 |

## 3. Quản lý danh mục

Tạo / sửa và xoá là 2 việc tách nhau ở màn hình Quản lý danh mục (SCR-06), nên vẽ thành 2 hình. Ẩn / hiện danh mục mặc định chỉ 1 bước — không vẽ.

### 3.1 Tạo, sửa danh mục

- **Loại:** activity — 2 vai trò, có rẽ nhánh (diagram-selection.md mục 1, dòng 6)
- **Phạm vi:** từ lúc bấm tạo mới / bấm vào danh mục tới khi lưu xong
- **Liên quan:** F1.08, F1.09; FR-18, FR-19, FR-22; BR-15, BR-17; MSG-07, MSG-08

```mermaid
flowchart TD
    S(["Bấm tạo mới hoặc<br/>bấm vào danh mục"])
    N["Nhập / sửa tên, biểu tượng<br/>loại (chỉ khi tạo mới)"]
    C1{"Tên 2–30 ký tự,<br/>chưa trùng?"}
    E1["Báo MSG-07"]
    C2{"Tạo mới và đã có<br/>50 danh mục tự tạo?"}
    E2(["MSG-08, không tạo"])
    E(["Đã lưu danh mục"])

    S --> N
    N --> C1
    C1 -->|"Không"| E1
    E1 --> N
    C1 -->|"Có"| C2
    C2 -->|"Có"| E2
    C2 -->|"Không"| E
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Nhập / sửa | Danh mục mặc định chỉ đổi tên, biểu tượng; danh mục tự tạo sửa được tên, biểu tượng | FR-18, FR-22, BR-15 |
| 2 | Tên hợp lệ? | 2–30 ký tự, không trùng trong cùng loại | FR-18, MSG-07 |
| 3 | Tạo mới và đã đủ 50? | Chỉ áp dụng khi tạo mới; sửa không bị giới hạn | FR-19, BR-17, MSG-08 |

### 3.2 Xoá danh mục tự tạo

- **Loại:** activity — 2 vai trò, có rẽ nhánh (diagram-selection.md mục 1, dòng 6)
- **Phạm vi:** từ lúc bấm xoá một danh mục tự tạo tới khi xoá xong; danh mục mặc định không có nút xoá (BR-15)
- **Liên quan:** F1.08; FR-20; BR-15, BR-16; MSG-24; Q-17

```mermaid
flowchart TD
    S(["Bấm xoá danh mục tự tạo"])
    C1{"Đang có giao dịch hoặc<br/>mẫu định kỳ?"}
    M24{"MSG-24: chọn danh mục<br/>thay thế"}
    MV["Chuyển giao dịch và mẫu<br/>sang danh mục đã chọn"]
    C2{"Xác nhận xoá?<br/>[giả định] (Q-17)"}
    BK(["Không xoá"])
    E(["Đã xoá danh mục"])

    S --> C1
    C1 -->|"Có"| M24
    M24 -->|"Xác nhận"| MV
    M24 -->|"Huỷ [giả định]"| BK
    MV --> E
    C1 -->|"Không"| C2
    C2 -->|"Xoá"| E
    C2 -->|"Huỷ"| BK
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Đang có giao dịch hoặc mẫu định kỳ? | Đếm cả giao dịch và mẫu định kỳ dùng danh mục này | FR-20, BR-16 |
| 2 | MSG-24: chọn danh mục thay thế | Mặc định "Khác"; nút Huỷ là `[giả định]` — Discovery chưa ghi | FR-20, MSG-24 |
| 3 | Chuyển rồi xoá | Giao dịch và mẫu định kỳ chuyển sang danh mục đã chọn, rồi xoá danh mục | FR-20, BR-16 |
| 4 | Xác nhận xoá? | Danh mục chưa dùng: có hỏi xác nhận không chờ Q-17; vẽ theo đề xuất "có hỏi" | Q-17 |

## Câu hỏi mở

- [ ] Q-17: Xoá danh mục tự tạo chưa có giao dịch / mẫu định kỳ có hỏi xác nhận không? (mục 3.2)
