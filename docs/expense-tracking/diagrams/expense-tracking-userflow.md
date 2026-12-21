---
type: diagram-userflow
feature: expense-tracking
status: in-review
change_request: CR-20261221-001
updated: 2026-12-21
sources:
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_product/srs/pfa-srs.md
  - docs/_product/feature-list.md
  - docs/expense-tracking/frd/expense-tracking-frd.md
---

# Expense Tracking — User flow

> Xem dạng hình: [expense-tracking-userflow.html](expense-tracking-userflow.html)

## 1. User flow tổng

- **Loại:** user flow — màn hình nào dẫn sang màn hình nào, làm nguồn chia flow cho `/wireframe` (diagram-selection.md mục 1, dòng 8)
- **Phạm vi:** từ màn hình chính (SCR-01) tới mọi màn hình của Expense Tracking; dừng ở các điểm đi ra feature khác (Báo cáo, Trợ lý AI, Đăng nhập)
- **Liên quan:** F1.01 → F1.12, F2.01; FR-01 → FR-34, FR-44; BR-03, BR-08, BR-13, BR-16 → BR-19; MSG-01 → MSG-28

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Danh sách giao dịch"]
    S02["SCR-02 Thêm / sửa giao dịch"]
    S03["SCR-03 Chọn danh mục"]
    S04["SCR-04 Tạo / sửa danh mục"]
    S05["SCR-05 Bộ lọc"]
    S06["SCR-06 Quản lý danh mục"]
    S07["SCR-07 Danh sách định kỳ"]
    S08["SCR-08 Tạo / sửa định kỳ"]
    S09["SCR-09 Chờ xác nhận"]
    KHAC(["Tab Khác"])
    P22(["Thông báo đẩy MSG-22"])
    P23(["Thông báo đẩy MSG-23"])
    OBC(["Báo cáo<br/>Finance Analytics"])
    OAI(["Trợ lý AI<br/>AI Chatbot"])
    OLG(["Đăng nhập<br/>ngoài feature (Q-01)"])
    D10{{"MSG-10 Đã lưu"}}
    D20{{"MSG-20 Xoá giao dịch?"}}
    D24{{"MSG-24 Chuyển danh mục"}}
    D28{{"MSG-28 Xoá danh mục?"}}
    D13{{"Chỉ lần này hay<br/>các lần sau? (BR-13)"}}
    D26{{"MSG-26 Xoá định kỳ?"}}

    S01 -->|"Bấm +"| S02
    S01 -->|"Bấm vào giao dịch"| S02
    S01 -->|"Bấm lọc"| S05
    S05 -->|"Áp dụng hoặc đóng"| S01
    S01 -->|"Tìm / lọc không có<br/>kết quả MSG-27"| S01
    S02 -->|"Mở ô danh mục"| S03
    S03 -->|"Không có đề xuất<br/>MSG-21"| S03
    S03 -->|"Chọn, mở từ form<br/>giao dịch"| S02
    S03 -->|"+ Tạo danh mục mới"| S04
    S04 -->|"Lưu, mở từ form<br/>giao dịch"| S02
    S04 -->|"Lưu, mở từ quản lý"| S06
    S04 -->|"Tên sai MSG-07<br/>đủ 50 MSG-08"| S04
    S02 -->|"Lỗi MSG-01 đến 06<br/>đủ 200 MSG-08"| S02
    S02 -->|"Lưu khi thêm"| D10
    D10 -->|"Về danh sách"| S01
    D10 -->|"Thêm khoản khác"| S02
    S02 -->|"Lưu khi sửa<br/>MSG-11"| S01
    S02 -->|"Bấm Xoá"| D20
    D20 -->|"Xoá, MSG-12"| S01
    D20 -->|"Huỷ"| S02
    D20 -->|"Mất mạng MSG-05"| S02
    S01 -->|"Tab Khác"| KHAC
    KHAC -->|"Danh mục"| S06
    KHAC -->|"Giao dịch định kỳ"| S07
    S06 -->|"Tạo hoặc sửa"| S04
    S06 -->|"Ẩn / hiện mặc định"| S06
    S06 -->|"Xoá danh mục đang dùng"| D24
    D24 -->|"Chọn danh mục, xác nhận"| S06
    D24 -->|"Huỷ [giả định]"| S06
    S06 -->|"Xoá danh mục chưa dùng"| D28
    D28 -->|"Xoá hoặc Huỷ"| S06
    S07 -->|"Tạo mới"| S08
    S07 -->|"Đủ 20 mẫu<br/>MSG-08"| S07
    S07 -->|"Bấm vào mẫu"| S08
    S08 -->|"Mở ô danh mục"| S03
    S03 -->|"Chọn, mở từ form<br/>định kỳ"| S08
    S04 -->|"Lưu, mở từ form<br/>định kỳ"| S08
    S08 -->|"Dữ liệu sai<br/>hoặc mất mạng"| S08
    S08 -->|"Lưu khi tạo<br/>MSG-13"| S07
    S08 -->|"Lưu khi sửa"| D13
    D13 -->|"Chỉ lần này"| S07
    D13 -->|"Lần này và các lần sau"| S07
    S08 -->|"Xoá mẫu"| D26
    D26 -->|"Xoá"| S07
    D26 -->|"Huỷ"| S08
    S01 -->|"Bấm dải gợi ý<br/>(Q-16)"| S08
    S01 -->|"Bấm dải khoản chờ"| S09
    P22 -->|"Bấm thông báo"| S09
    S09 -->|"Ghi nhận hoặc Bỏ qua"| S09
    P23 -->|"Bấm thông báo"| S01
    S01 -->|"Tab Báo cáo"| OBC
    S01 -->|"Tab Trợ lý AI"| OAI
    S01 -->|"Đăng nhập máy khác<br/>MSG-25"| OLG
    S09 -->|"Sửa rồi ghi"| S02
    S02 -->|"Lưu khi sửa rồi ghi"| S09
    S01 -->|"Mất mạng MSG-05<br/>Thử lại"| S01
    BD --> S01
    OBC --> KT
    OAI --> KT
    OLG --> KT
```

Cách đọc: khung chữ nhật `SCR-xx` là màn hình; khung lục giác là hộp thông báo / hộp xác nhận hiện đè lên màn hình; khung bo tròn là điểm vào từ ngoài (thông báo đẩy, tab) hoặc điểm đi ra feature khác; chấm đen ● là điểm bắt đầu (người dùng mở feature); vòng tròn ◉ là kết thúc — ở hình tổng là rời feature, ở từng flow là mũi tên "Xong" từ màn cuối của flow (mục 3). Mũi tên quay về chính màn hình đó = ở lại màn hình, hiện thông báo hoặc cập nhật nội dung.

Hình tổng ở trên có đủ 56 mũi tên chuyển màn (chưa tính mũi tên từ ● và tới ◉) nên khó đọc. Các hình nhỏ dưới đây tách theo 6 flow ở mục 3 — mỗi hình là phạm vi một phần của `/wireframe`. Mũi tên giữ nguyên nhãn và số dòng ở bảng chuyển màn (mục 4); một mũi tên dùng chung có thể xuất hiện ở nhiều flow. Dòng 51–53 (đi ra feature khác) chỉ có ở hình tổng.

### 1.1 Flow 1 — Thêm giao dịch

- **Dòng bảng chuyển màn (mục 4):** 1, 6–10, 12–16

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Danh sách giao dịch"]
    S02["SCR-02 Thêm / sửa giao dịch"]
    S03["SCR-03 Chọn danh mục"]
    S04["SCR-04 Tạo / sửa danh mục"]
    D10{{"MSG-10 Đã lưu"}}

    S01 -->|"Bấm +"| S02
    S02 -->|"Mở ô danh mục"| S03
    S03 -->|"Không có đề xuất<br/>MSG-21"| S03
    S03 -->|"Chọn, mở từ form<br/>giao dịch"| S02
    S03 -->|"+ Tạo danh mục mới"| S04
    S04 -->|"Lưu, mở từ form<br/>giao dịch"| S02
    S04 -->|"Tên sai MSG-07<br/>đủ 50 MSG-08"| S04
    S02 -->|"Lỗi MSG-01 đến 06<br/>đủ 200 MSG-08"| S02
    S02 -->|"Lưu khi thêm"| D10
    D10 -->|"Về danh sách"| S01
    D10 -->|"Thêm khoản khác"| S02
    BD --> S01
    S01 -->|"Xong"| KT
```

### 1.2 Flow 2 — Xem, lọc, tìm

- **Dòng bảng chuyển màn (mục 4):** 3–5, 56

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Danh sách giao dịch"]
    S05["SCR-05 Bộ lọc"]

    S01 -->|"Bấm lọc"| S05
    S05 -->|"Áp dụng hoặc đóng"| S01
    S01 -->|"Tìm / lọc không có<br/>kết quả MSG-27"| S01
    S01 -->|"Mất mạng MSG-05<br/>Thử lại"| S01
    BD --> S01
    S01 -->|"Xong"| KT
```

### 1.3 Flow 3 — Sửa, xoá giao dịch

- **Dòng bảng chuyển màn (mục 4):** 2, 6–8, 13, 17–21

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Danh sách giao dịch"]
    S02["SCR-02 Thêm / sửa giao dịch"]
    S03["SCR-03 Chọn danh mục"]
    D20{{"MSG-20 Xoá giao dịch?"}}

    S01 -->|"Bấm vào giao dịch"| S02
    S02 -->|"Mở ô danh mục"| S03
    S03 -->|"Không có đề xuất<br/>MSG-21"| S03
    S03 -->|"Chọn, mở từ form<br/>giao dịch"| S02
    S02 -->|"Lỗi MSG-01 đến 06<br/>đủ 200 MSG-08"| S02
    S02 -->|"Lưu khi sửa<br/>MSG-11"| S01
    S02 -->|"Bấm Xoá"| D20
    D20 -->|"Xoá, MSG-12"| S01
    D20 -->|"Huỷ"| S02
    D20 -->|"Mất mạng MSG-05"| S02
    BD --> S01
    S01 -->|"Xong"| KT
```

### 1.4 Flow 4 — Quản lý danh mục

- **Dòng bảng chuyển màn (mục 4):** 11, 12, 22, 23, 25–31

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Danh sách giao dịch"]
    KHAC(["Tab Khác"])
    S06["SCR-06 Quản lý danh mục"]
    S04["SCR-04 Tạo / sửa danh mục"]
    D24{{"MSG-24 Chuyển danh mục"}}
    D28{{"MSG-28 Xoá danh mục?"}}

    S01 -->|"Tab Khác"| KHAC
    KHAC -->|"Danh mục"| S06
    S06 -->|"Tạo hoặc sửa"| S04
    S06 -->|"Ẩn / hiện mặc định"| S06
    S06 -->|"Xoá danh mục đang dùng"| D24
    D24 -->|"Chọn danh mục, xác nhận"| S06
    D24 -->|"Huỷ [giả định]"| S06
    S06 -->|"Xoá danh mục chưa dùng"| D28
    D28 -->|"Xoá hoặc Huỷ"| S06
    S04 -->|"Lưu, mở từ quản lý"| S06
    S04 -->|"Tên sai MSG-07<br/>đủ 50 MSG-08"| S04
    BD --> S01
    S06 -->|"Xong"| KT
```

### 1.5 Flow 5 — Giao dịch định kỳ

- **Dòng bảng chuyển màn (mục 4):** 9, 12, 22, 24, 32–46

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Danh sách giao dịch"]
    KHAC(["Tab Khác"])
    S07["SCR-07 Danh sách định kỳ"]
    S08["SCR-08 Tạo / sửa định kỳ"]
    S03["SCR-03 Chọn danh mục"]
    S04["SCR-04 Tạo / sửa danh mục"]
    D13{{"Chỉ lần này hay<br/>các lần sau? (BR-13)"}}
    D26{{"MSG-26 Xoá định kỳ?"}}

    S01 -->|"Tab Khác"| KHAC
    KHAC -->|"Giao dịch định kỳ"| S07
    S07 -->|"Tạo mới"| S08
    S07 -->|"Đủ 20 mẫu<br/>MSG-08"| S07
    S07 -->|"Bấm vào mẫu"| S08
    S08 -->|"Mở ô danh mục"| S03
    S03 -->|"Chọn, mở từ form<br/>định kỳ"| S08
    S03 -->|"+ Tạo danh mục mới"| S04
    S04 -->|"Lưu, mở từ form<br/>định kỳ"| S08
    S04 -->|"Tên sai MSG-07<br/>đủ 50 MSG-08"| S04
    S08 -->|"Dữ liệu sai<br/>hoặc mất mạng"| S08
    S08 -->|"Lưu khi tạo<br/>MSG-13"| S07
    S08 -->|"Lưu khi sửa"| D13
    D13 -->|"Chỉ lần này"| S07
    D13 -->|"Lần này và các lần sau"| S07
    S08 -->|"Xoá mẫu"| D26
    D26 -->|"Xoá"| S07
    D26 -->|"Huỷ"| S08
    S01 -->|"Bấm dải gợi ý<br/>(Q-16)"| S08
    BD --> S01
    S07 -->|"Xong"| KT
```

### 1.6 Flow 6 — Xử lý lần định kỳ đến hạn

- **Dòng bảng chuyển màn (mục 4):** 13, 47–50, 54, 55

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Danh sách giao dịch"]
    S09["SCR-09 Chờ xác nhận"]
    S02["SCR-02 Thêm / sửa giao dịch"]
    P22(["Thông báo đẩy MSG-22"])
    P23(["Thông báo đẩy MSG-23"])

    S01 -->|"Bấm dải khoản chờ"| S09
    P22 -->|"Bấm thông báo"| S09
    S09 -->|"Ghi nhận hoặc Bỏ qua"| S09
    S09 -->|"Sửa rồi ghi"| S02
    S02 -->|"Lỗi MSG-01 đến 06<br/>đủ 200 MSG-08"| S02
    S02 -->|"Lưu khi sửa rồi ghi"| S09
    P23 -->|"Bấm thông báo"| S01
    BD --> S01
    BD --> P22
    BD --> P23
    S09 -->|"Xong"| KT
    S01 -->|"Xong"| KT
```

## 2. Danh sách màn hình

| Mã | Màn hình | Mục đích | Chức năng |
|---|---|---|---|
| SCR-01 | Danh sách giao dịch (màn hình chính) | Xem giao dịch mới nhất theo ngày, tổng thu / chi tháng; có nút "+", ô tìm, nút lọc, dải "khoản chờ xác nhận", dải gợi ý định kỳ | F1.02, F1.03, F1.12 |
| SCR-02 | Thêm / sửa giao dịch | Một form cho 2 chế độ: thêm (loại = Chi, ngày = hôm nay) và sửa (có thêm nút "Xoá") | F1.01, F1.04, F1.05, F1.06 |
| SCR-03 | Chọn danh mục | Đề xuất AI ở đầu (khi ô đang trống), danh mục cùng loại, "+ Tạo danh mục mới" | F1.07, F2.01 |
| SCR-04 | Tạo / sửa danh mục | Nhập tên, chọn biểu tượng trong bộ có sẵn, loại (chỉ chọn khi tạo, không đổi khi sửa); mở từ SCR-03 hoặc SCR-06 | F1.08, F1.09 |
| SCR-05 | Bộ lọc | Chọn tháng, Thu / Chi, danh mục | F1.03 |
| SCR-06 | Quản lý danh mục | Xem danh mục Thu / Chi; ẩn / hiện danh mục mặc định; tạo, sửa, xoá danh mục tự tạo | F1.08, F1.09 |
| SCR-07 | Danh sách giao dịch định kỳ | Xem các mẫu định kỳ, tạo mẫu mới | F1.10 |
| SCR-08 | Tạo / sửa giao dịch định kỳ | Như form giao dịch (không có ảnh) + chu kỳ mỗi 1 ngày / tuần / tháng / năm + chế độ Tự động / Nhắc xác nhận; chế độ sửa có nút "Xoá mẫu" | F1.10 |
| SCR-09 | Chờ xác nhận | Các lần định kỳ đang chờ, mỗi dòng có [Ghi nhận] / [Bỏ qua] và cách sửa rồi mới ghi | F1.11 |

## 3. Danh sách flow

Mỗi flow là một phần của `/wireframe`.

| # | Flow | Màn hình theo thứ tự | Hộp thông báo / xác nhận | Chức năng |
|---|---|---|---|---|
| 1 | Thêm giao dịch | SCR-01 → SCR-02 → SCR-03 → (SCR-04 khi tạo nhanh) → SCR-02 | MSG-10 | F1.01, F1.06, F1.07, F2.01 |
| 2 | Xem, lọc, tìm | SCR-01 → SCR-05 → SCR-01 | — | F1.02, F1.03 |
| 3 | Sửa, xoá giao dịch | SCR-01 → SCR-02 (chế độ sửa) → SCR-03 → SCR-02 → SCR-01 | MSG-20 | F1.04, F1.05 |
| 4 | Quản lý danh mục | Tab Khác → SCR-06 → SCR-04 → SCR-06 | MSG-24, MSG-28 | F1.08, F1.09 |
| 5 | Giao dịch định kỳ | Tab Khác → SCR-07 → SCR-08 → SCR-03 → SCR-08 → SCR-07; SCR-01 → SCR-08 (gợi ý) | Hỏi BR-13, MSG-26 | F1.10, F1.12 |
| 6 | Xử lý lần định kỳ đến hạn | Thông báo đẩy MSG-22 / dải khoản chờ → SCR-09 → (SCR-02 khi sửa rồi ghi) → SCR-09; thông báo đẩy MSG-23 → SCR-01 | — | F1.11 |

## 4. Bảng chuyển màn

Mỗi dòng = 1 mũi tên trên sơ đồ. Nút "quay lại" về màn hình trước không vẽ.

| # | Từ | Đến | Hành động | Điều kiện / kết quả | Mã liên quan |
|---|---|---|---|---|---|
| 1 | SCR-01 | SCR-02 | Bấm "+" | Mở form thêm, loại = Chi, ngày = hôm nay | FR-01 |
| 2 | SCR-01 | SCR-02 | Bấm vào một giao dịch | Mở thẳng form ở chế độ sửa; không có màn "Chi tiết giao dịch" riêng (BA chốt 2026-12-20) | FR-12 |
| 3 | SCR-01 | SCR-05 | Bấm nút lọc | — | FR-10 |
| 4 | SCR-05 | SCR-01 | Áp dụng hoặc đóng | Danh sách hiện theo bộ lọc | FR-10 |
| 5 | SCR-01 | SCR-01 | Tìm theo ghi chú / lọc | Tìm trên mọi tháng, giữ điều kiện loại / danh mục đang lọc. Không có kết quả → trạng thái rỗng kèm MSG-27 (dùng chung cho tìm và lọc) | FR-10, FR-11, MSG-27 |
| 6 | SCR-02 | SCR-03 | Mở ô danh mục | Ô đang trống → gọi dịch vụ AI, có đề xuất trong ≤ 3 giây thì hiện ở đầu | FR-17, FR-33, BR-03 |
| 7 | SCR-03 | SCR-03 | (tự động) | Dịch vụ AI quá 3 giây, lỗi hoặc đề xuất danh mục không hợp lệ (đã ẩn, khác loại) → chỉ hiện danh sách + MSG-21 | FR-34, MSG-21 |
| 8 | SCR-03 | SCR-02 | Chọn danh mục / giữ đề xuất | Mở từ form giao dịch; ghi nguồn danh mục | FR-17, BR-04 |
| 9 | SCR-03 | SCR-04 | Bấm "+ Tạo danh mục mới" | — | FR-17, FR-18 |
| 10 | SCR-04 | SCR-02 | Lưu danh mục hợp lệ | Mở từ SCR-03 của form giao dịch → danh mục mới được chọn luôn | FR-18 |
| 11 | SCR-04 | SCR-06 | Lưu danh mục hợp lệ | Mở từ SCR-06 | FR-18 |
| 12 | SCR-04 | SCR-04 | Lưu | Tên trùng / sai độ dài → MSG-07; đủ 50 danh mục tự tạo → MSG-08; mất mạng → MSG-05 | FR-18, FR-19, MSG-07, MSG-08 |
| 13 | SCR-02 | SCR-02 | Nhập / Lưu | Số tiền trống / sai MSG-01, MSG-02; chưa chọn danh mục MSG-03; ngày tương lai MSG-04; mất mạng MSG-05; ảnh sai MSG-06; đủ 200 giao dịch trong ngày MSG-08 → giữ form | FR-03, FR-04, FR-06, FR-08, FR-14, FR-15, BR-06, BR-17 |
| 14 | SCR-02 | MSG-10 | Lưu khi thêm, hợp lệ | Lưu giao dịch + nguồn danh mục; bấm nhiều lần chỉ tạo 1 (BR-07) | FR-05, FR-07 |
| 15 | MSG-10 | SCR-01 | Bấm [Về danh sách] | — | FR-05 |
| 16 | MSG-10 | SCR-02 | Bấm [Thêm khoản khác] | Form trống, chế độ thêm | FR-05 |
| 17 | SCR-02 | SCR-01 | Lưu khi sửa, hợp lệ | Hiện MSG-11; giao dịch do định kỳ tạo chỉ sửa giao dịch đó (BR-19) | FR-12, MSG-11, BR-19 |
| 18 | SCR-02 | MSG-20 | Bấm "Xoá" (chế độ sửa) | — | FR-13 |
| 19 | MSG-20 | SCR-01 | Bấm [Xoá] | Xoá hẳn, hiện MSG-12; giao dịch do định kỳ tạo chỉ xoá giao dịch đó (BR-19) | FR-13, BR-09, BR-19 |
| 20 | MSG-20 | SCR-02 | Bấm [Huỷ] | Không xoá | FR-13 |
| 21 | MSG-20 | SCR-02 | Bấm [Xoá] khi mất mạng | Không xoá, hiện MSG-05 | FR-13, BR-06 |
| 22 | SCR-01 | Tab Khác | Bấm tab "Khác" | Tab cấp sản phẩm; thanh tab: Giao dịch · Báo cáo · Trợ lý AI · Khác. Tab Khác chứa "Danh mục" và "Giao dịch định kỳ" (BA chốt 2026-12-20) | — |
| 23 | Tab Khác | SCR-06 | Bấm "Danh mục" | — | FR-18, FR-22 |
| 24 | Tab Khác | SCR-07 | Bấm "Giao dịch định kỳ" | — | FR-23 |
| 25 | SCR-06 | SCR-04 | Bấm tạo mới hoặc bấm vào danh mục | Danh mục mặc định: chỉ đổi tên / biểu tượng | FR-18, FR-22, BR-15 |
| 26 | SCR-06 | SCR-06 | Ẩn / hiện danh mục mặc định | Danh mục mặc định không có nút xoá; mất mạng → MSG-05, không đổi | FR-22, BR-15 |
| 27 | SCR-06 | MSG-24 | Xoá danh mục tự tạo đang có giao dịch / mẫu định kỳ | — | FR-20, BR-16 |
| 28 | MSG-24 | SCR-06 | Chọn danh mục thay thế (mặc định "Khác"), xác nhận | Chuyển giao dịch và mẫu định kỳ, xoá danh mục; mất mạng → MSG-05, không đổi | FR-20, BR-16 |
| 29 | MSG-24 | SCR-06 | Huỷ | Không xoá `[giả định]` — Discovery chưa ghi nút Huỷ | FR-20 |
| 30 | SCR-06 | MSG-28 | Xoá danh mục tự tạo chưa dùng | Chưa có giao dịch / mẫu định kỳ nào dùng → hỏi xác nhận | FR-20, MSG-28 |
| 31 | MSG-28 | SCR-06 | Bấm [Xoá] hoặc [Huỷ] | [Xoá] → xoá danh mục; [Huỷ] → không xoá; mất mạng → MSG-05, không xoá | FR-20 |
| 32 | SCR-07 | SCR-08 | Bấm "Tạo mới" | Chưa đủ 20 mẫu | FR-23 |
| 33 | SCR-07 | SCR-07 | Bấm "Tạo mới" | Đủ 20 mẫu → MSG-08 | FR-24, MSG-08 |
| 34 | SCR-07 | SCR-08 | Bấm vào một mẫu | Mở chế độ sửa | FR-26 |
| 35 | SCR-08 | SCR-03 | Mở ô danh mục | Như dòng 6 | FR-17, FR-33 |
| 36 | SCR-03 | SCR-08 | Chọn danh mục | Mở từ form định kỳ | FR-17 |
| 37 | SCR-04 | SCR-08 | Lưu danh mục hợp lệ | Mở từ SCR-03 của form định kỳ → danh mục mới được chọn luôn | FR-18 |
| 38 | SCR-08 | SCR-08 | Lưu | Dữ liệu sai (MSG-01 → 04) hoặc mất mạng (MSG-05) → giữ form | FR-23, BR-06 |
| 39 | SCR-08 | SCR-07 | Lưu khi tạo, hợp lệ | Hiện MSG-13 | FR-23, MSG-13 |
| 40 | SCR-08 | Hỏi BR-13 | Lưu khi sửa | — | FR-26, BR-13 |
| 41 | Hỏi BR-13 | SCR-07 | Chọn "Chỉ lần này" | Lần đã ghi không đổi | FR-26 |
| 42 | Hỏi BR-13 | SCR-07 | Chọn "Lần này và các lần sau" | Lần đã ghi không đổi | FR-26 |
| 43 | SCR-08 | MSG-26 | Bấm "Xoá mẫu" | — | FR-27 |
| 44 | MSG-26 | SCR-07 | Bấm [Xoá] | Xoá mẫu, giữ giao dịch đã ghi, lần đang chờ chuyển sang "Đã huỷ"; mất mạng → MSG-05, không xoá | FR-27, BR-18 |
| 45 | MSG-26 | SCR-08 | Bấm [Huỷ] | Không xoá | FR-27 |
| 46 | SCR-01 | SCR-08 | Bấm dải gợi ý tạo định kỳ | Dải gợi ý trên SCR-01; form định kỳ điền sẵn theo khoản lặp lại (BA chốt 2026-12-20); cách nhận ra khoản lặp lại chờ Q-16 | FR-32, Q-16 |
| 47 | SCR-01 | SCR-09 | Bấm dải "Có n khoản chờ xác nhận" | Chỉ hiện khi có lần đang chờ; cùng với thông báo đẩy MSG-22 là 2 lối vào SCR-09 (BA chốt 2026-12-20) | FR-29, FR-31 |
| 48 | Thông báo đẩy MSG-22 | SCR-09 | Bấm thông báo | 8:00 ngày đến hạn, chế độ Nhắc xác nhận | FR-29, BR-11 |
| 49 | SCR-09 | SCR-09 | Bấm [Ghi nhận] / [Bỏ qua] một dòng | Ghi nhận → tạo giao dịch ngày = ngày đến hạn; dòng biến khỏi danh sách. Mất mạng → MSG-05, dòng vẫn ở lại | FR-30, BR-14 |
| 50 | Thông báo đẩy MSG-23 | SCR-01 | Bấm thông báo | Định kỳ Tự động đã ghi lúc 8:00 | FR-28 |
| 51 | SCR-01 | Báo cáo | Bấm tab "Báo cáo" | Sang Finance Analytics | — |
| 52 | SCR-01 | Trợ lý AI | Bấm tab "Trợ lý AI" | Sang AI Chatbot | — |
| 53 | SCR-01 | Đăng nhập | (tự động) | Tài khoản đăng nhập trên máy khác → MSG-25, đăng xuất; xảy ra ở mọi màn hình, chỉ vẽ 1 mũi tên chung từ SCR-01 (BA chốt 2026-12-20) | BR-01, MSG-25, Q-01 |
| 54 | SCR-09 | SCR-02 | Chọn sửa một dòng trước khi ghi | Form điền sẵn thông tin của lần; ngày = ngày đến hạn, không đổi được (BA chốt 2026-12-20) | FR-44, BR-14 |
| 55 | SCR-02 | SCR-09 | Lưu khi sửa rồi ghi, hợp lệ | Ghi giao dịch như [Ghi nhận], không áp giới hạn 200 / ngày; dòng biến khỏi SCR-09. Lỗi nhập hoặc mất mạng → giữ form (dòng 13) | FR-44, FR-30 |
| 56 | SCR-01 | SCR-01 | Mở danh sách / lọc / tìm khi mất mạng | Không hiện dữ liệu cũ; hiện MSG-05 kèm nút "Thử lại" (BA chốt 2026-12-20) | FR-09, FR-10, FR-11, BR-06 |

**Không vẽ trên sơ đồ, kèm lý do:**

- Đổi Thu ↔ Chi bỏ chọn danh mục (BR-08, FR-16): không chuyển màn, chỉ đổi nội dung SCR-02 / SCR-08.
- Thoát app khi đang nhập: không lưu nháp, mở lại là SCR-01 — không có màn hay thông báo riêng.
- Lần định kỳ đến hạn khi máy tắt / mất mạng, dịch vụ thông báo đẩy lỗi: hệ thống vẫn xử lý; người dùng thấy kết quả ở SCR-01 / SCR-09 qua dòng 47.
- Bấm [Ghi nhận] / [Bỏ qua] ngay trên thông báo đẩy MSG-22 mà không mở app: không qua màn hình nào.

## 5. Câu hỏi mở

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? (dòng 53)
- [ ] Q-16: Thế nào là "khoản chi lặp lại" để gợi ý tạo giao dịch định kỳ? (dòng 46)
