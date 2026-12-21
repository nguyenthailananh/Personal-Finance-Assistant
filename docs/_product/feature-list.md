---
type: feature-list
feature: _product
status: draft
updated: 2026-12-21
sources:
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
---

# Feature List — Personal Finance Assistant

## 1. Tóm tắt

| Module | Số chức năng | Must | Should | Could | Won't |
|---|---|---|---|---|---|
| F1 Expense Tracking | 15 | 5 | 5 | 2 | 3 |
| F2 AI Categorization | 2 | 1 | 1 | 0 | 0 |
| F3 Finance Analytics | 4 | 2 | 1 | 1 | 0 |
| F4 AI Chatbot | 3 | 0 | 2 | 0 | 1 |
| **Tổng** | **24** | **8** | **9** | **3** | **4** |

Đăng nhập / Tài khoản chưa cấp mã chức năng — chờ Q-01 chốt thuộc module nào.

## 2. Cây chức năng

```
Personal Finance Assistant
├── F1 Expense Tracking
│   ├── Giao dịch
│   │   ├── F1.01 Thêm giao dịch thu/chi
│   │   ├── F1.02 Xem danh sách giao dịch
│   │   ├── F1.03 Lọc / tìm giao dịch
│   │   ├── F1.04 Sửa giao dịch
│   │   ├── F1.05 Xoá giao dịch
│   │   └── F1.06 Đính kèm ảnh hoá đơn
│   ├── Danh mục
│   │   ├── F1.07 Chọn danh mục cho giao dịch
│   │   ├── F1.08 Quản lý danh mục tự tạo
│   │   └── F1.09 Tuỳ chỉnh danh mục mặc định
│   ├── Giao dịch định kỳ
│   │   ├── F1.10 Tạo / sửa giao dịch định kỳ
│   │   ├── F1.11 Xác nhận / bỏ qua lần định kỳ đến hạn
│   │   └── F1.12 Gợi ý tạo định kỳ từ khoản chi lặp lại
│   └── Ngoài phạm vi lần này
│       ├── F1.13 Dùng nhiều loại tiền tệ
│       ├── F1.14 Dùng khi không có mạng
│       └── F1.15 Dùng trên nhiều thiết bị cùng lúc
├── F2 AI Categorization
│   ├── F2.01 Đề xuất danh mục khi nhập giao dịch
│   └── F2.02 Học từ lựa chọn của người dùng              [giả định]
├── F3 Finance Analytics                                   [giả định]
│   ├── F3.01 Báo cáo thu/chi theo kỳ
│   ├── F3.02 Báo cáo theo danh mục
│   ├── F3.03 Xuất dữ liệu                                 (DEC-08)
│   └── F3.04 Đặt ngân sách theo danh mục                  (Q-05)
└── F4 AI Chatbot                                          [giả định]
    ├── F4.01 Hỏi đáp về giao dịch, chi tiêu
    ├── F4.02 Hỏi đáp về báo cáo, xu hướng
    └── F4.03 Thêm giao dịch qua chat                      (Q-06)
```

## 3. Bảng chức năng

| Mã | Chức năng | Mô tả ngắn | Nhóm | Ưu tiên | Phụ thuộc | Căn cứ | Trạng thái |
|---|---|---|---|---|---|---|---|
| F1.01 | Thêm giao dịch thu/chi | Ghi một khoản thu hoặc chi: loại, số tiền, ngày, ghi chú | Giao dịch | Must | — | Discovery mục 4, 5.1 | Đang dùng |
| F1.02 | Xem danh sách giao dịch | Xem giao dịch mới nhất trước, nhóm theo ngày, kèm tổng thu / chi của tháng | Giao dịch | Must | F1.01 | Discovery mục 4, 5.2 | Đang dùng |
| F1.03 | Lọc / tìm giao dịch | Lọc theo tháng, Thu/Chi, danh mục; tìm theo ghi chú | Giao dịch | Should | F1.02 | Discovery mục 4, 5.2 | Đang dùng |
| F1.04 | Sửa giao dịch | Sửa thông tin một giao dịch đã lưu | Giao dịch | Must | F1.01 | Discovery mục 4; BR-08 | Đang dùng |
| F1.05 | Xoá giao dịch | Xoá hẳn một giao dịch sau khi xác nhận | Giao dịch | Must | F1.01 | BR-09, DEC-04 | Đang dùng |
| F1.06 | Đính kèm ảnh hoá đơn | Gắn 1 ảnh hoá đơn vào giao dịch | Giao dịch | Could | F1.01 | Discovery mục 4, 8 | Đang dùng |
| F1.07 | Chọn danh mục cho giao dịch | Chọn danh mục bắt buộc: giữ đề xuất AI / chọn có sẵn / tạo mới | Danh mục | Must | F1.01 | BR-02, DEC-02 | Đang dùng |
| F1.08 | Quản lý danh mục tự tạo | Tạo, sửa, xoá danh mục của riêng mình | Danh mục | Should | — | BR-16, BR-17 | Đang dùng |
| F1.09 | Tuỳ chỉnh danh mục mặc định | Đổi tên, biểu tượng, ẩn danh mục mặc định | Danh mục | Should | — | BR-15, DEC-07 | Đang dùng |
| F1.10 | Tạo / sửa giao dịch định kỳ | Tạo mẫu theo chu kỳ, chọn Tự động hoặc Nhắc xác nhận | Giao dịch định kỳ | Should | F1.07 | BR-10 → BR-13, DEC-05, DEC-06 | Đang dùng |
| F1.11 | Xác nhận / bỏ qua lần định kỳ đến hạn | Ghi nhận hoặc bỏ qua lần định kỳ đang chờ | Giao dịch định kỳ | Should | F1.10 | BR-14, DEC-11 | Đang dùng |
| F1.12 | Gợi ý tạo định kỳ từ khoản chi lặp lại | App nhận ra khoản lặp lại và gợi ý tạo định kỳ | Giao dịch định kỳ | Could | F1.10 | Discovery mục 4 | Đang dùng |
| F1.13 | Dùng nhiều loại tiền tệ | Ghi giao dịch bằng tiền tệ khác VND | Ngoài phạm vi | Won't | — | Discovery mục 4 | Đang dùng |
| F1.14 | Dùng khi không có mạng | Nhập và lưu giao dịch khi offline | Ngoài phạm vi | Won't | — | DEC-08 | Đang dùng |
| F1.15 | Dùng trên nhiều thiết bị cùng lúc | Một tài khoản đăng nhập nhiều máy | Ngoài phạm vi | Won't | — | DEC-08, BR-01 | Đang dùng |
| F2.01 | Đề xuất danh mục khi nhập giao dịch | AI đề xuất 1 danh mục khi ô danh mục trống | Đề xuất | Must | F1.01 | BR-03, DEC-03 | Đang dùng |
| F2.02 | Học từ lựa chọn của người dùng | AI dùng việc user giữ / đổi đề xuất để đề xuất tốt hơn | Đề xuất | Should | F2.01 | BR-04; `[giả định]` | Đang dùng |
| F3.01 | Báo cáo thu/chi theo kỳ | Xem tổng thu, chi, chênh lệch theo tháng / kỳ | Báo cáo | Must | F1.01 | `[giả định]` | Đang dùng |
| F3.02 | Báo cáo theo danh mục | Xem chi tiêu chia theo danh mục | Báo cáo | Must | F1.07 | `[giả định]` | Đang dùng |
| F3.03 | Xuất dữ liệu | Xuất giao dịch ra file | Dữ liệu | Should | F1.01 | DEC-08; ưu tiên `[giả định]` | Đang dùng |
| F3.04 | Đặt ngân sách theo danh mục | Đặt hạn mức chi theo danh mục / tháng | Ngân sách | Could | F1.07 | `[giả định]`, chờ Q-05 | Đang dùng |
| F4.01 | Hỏi đáp về giao dịch, chi tiêu | Hỏi bằng lời về các khoản đã ghi | Hỏi đáp | Should | F1.01 | `[giả định]` | Đang dùng |
| F4.02 | Hỏi đáp về báo cáo, xu hướng | Hỏi bằng lời về số liệu báo cáo, xu hướng chi tiêu | Hỏi đáp | Should | F3.01 | `[giả định]` | Đang dùng |
| F4.03 | Thêm giao dịch qua chat | Ghi giao dịch bằng câu chat | Hỏi đáp | Won't | F1.01 | `[giả định]`, chờ Q-06 | Đang dùng |

## 4. Tiến độ tài liệu

| Mã | Discovery | SRS | Wireframe | User Story | FRD | Test case |
|---|---|---|---|---|---|---|
| F1.01 | ✅ | ✅ | | ✅ | ✅ | ◐ |
| F1.02 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.03 | ✅ | ✅ | | ✅ | ✅ | ◐ |
| F1.04 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.05 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.06 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.07 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.08 | ✅ | ✅ | | ✅ | ✅ | ◐ |
| F1.09 | ✅ | ✅ | | ✅ | ✅ | ◐ |
| F1.10 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.11 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.12 | ✅ | ◐ | | ◐ | ◐ | |
| F1.13 | ✅ | | | | | |
| F1.14 | ✅ | | | | | |
| F1.15 | ✅ | | | | | |
| F2.01 | ✅ | ✅ | | ✅ | ✅ | ◐ |
| F2.02 | | ◐ | | | | |
| F3.01 | | ◐ | | | | |
| F3.02 | | ◐ | | | | |
| F3.03 | | ◐ | | | | |
| F3.04 | | ◐ | | | | |
| F4.01 | | ◐ | | | | |
| F4.02 | | ◐ | | | | |
| F4.03 | | | | | | |

User Story: [expense-tracking-userstories.md](../expense-tracking/userstories/expense-tracking-userstories.md) (gồm cả F2.01). F1.12 ◐ vì FR-32 chưa có story (chờ Q-16).

FRD: [expense-tracking-frd.md](../expense-tracking/frd/expense-tracking-frd.md) (gồm cả F2.01). F1.12 ◐ vì chưa đặc tả (FR-32 chờ Q-16).

Test case: [expense-tracking-testcases.md](../expense-tracking/test/testcases/expense-tracking-testcases.md) — F1.01 → F1.11, F2.01 (TC-001 → TC-149). ◐ = còn TC chưa sẵn sàng (xem bảng Cần bổ sung).

## 5. Hành trình người dùng

| Bước | Người dùng làm gì | Chức năng |
|---|---|---|
| 1 | Đăng nhập vào app | — (chờ Q-01) |
| 2 | Ghi ngay một khoản vừa chi / vừa nhận, chọn danh mục (có AI đề xuất), có thể chụp hoá đơn | F1.01, F1.07, F2.01, F2.02, F1.06 |
| 3 | Thiết lập các khoản cố định (tiền nhà, lương…), xác nhận khi đến hạn | F1.10, F1.11 |
| 4 | Xem lại danh sách, lọc theo tháng / danh mục, sửa hoặc xoá khoản nhập nhầm | F1.02, F1.03, F1.04, F1.05 |
| 5 | Sắp xếp danh mục theo thói quen của mình | F1.08, F1.09 |
| 6 | Cuối tháng xem báo cáo thu chi, xuất dữ liệu khi cần | F3.01, F3.02, F3.03 |
| 7 | Hỏi chatbot, vd "tháng này ăn uống hết bao nhiêu?" | F4.01, F4.02 |

Chưa nằm trong hành trình: F1.12, F3.04 (Could) và các chức năng Won't.

## 6. Giả định & câu hỏi mở

**Giả định:**
- Chức năng của F3 Finance Analytics, F4 AI Chatbot và F2.02 là **giả định** — các module này chưa có Discovery Note.
- Mức ưu tiên của F3, F4 là đề xuất, chưa chốt qua Discovery Note (**giả định**).

Danh sách đầy đủ câu hỏi của dự án: [project-profile.md](project-profile.md), mục 9.

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? — chưa cấp mã chức năng cho Tài khoản
- [ ] Q-05: Finance Analytics có chức năng đặt ngân sách không? — ảnh hưởng F3.04
- [ ] Q-06: AI Chatbot có cho thêm giao dịch qua chat không? — ảnh hưởng F4.03
