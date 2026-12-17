---
type: diagram-context
feature: _product
status: draft
updated: 2026-12-17
sources:
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/_product/srs/pfa-srs.md
---

# Personal Finance Assistant — Context

> Xem dạng hình: [pfa-context.html](pfa-context.html)

## 1. Context

- **Loại:** context — sản phẩm nằm giữa người dùng và dịch vụ ngoài nào, trao đổi gì (diagram-selection.md mục 1, dòng 1)
- **Phạm vi:** sản phẩm là 1 khối; không vẽ module bên trong
- **Liên quan:** DEC-08, BR-01, BR-03, BR-11, MSG-22, MSG-23, Q-01, Q-10; SRS mục 2.1, 2.2, 6

```mermaid
flowchart LR
    U["Người dùng"]
    P["Personal Finance Assistant<br/>app mobile, chỉ online"]
    AI["Dịch vụ AI"]
    PUSH["Dịch vụ thông báo đẩy"]

    U -->|"Đăng nhập<br/>1 thiết bị (Q-01)"| P
    U -->|"Nhập, sửa, xoá<br/>giao dịch"| P
    U -->|"Hỏi chatbot bằng lời"| P
    P -->|"Đề xuất danh mục, báo cáo<br/>câu trả lời, file xuất"| U
    P -->|"Thông tin giao dịch<br/>(Q-10)"| AI
    AI -->|"1 danh mục đề xuất<br/>trong 3 giây"| P
    P -->|"Câu hỏi và dữ liệu<br/>cần để trả lời [giả định]"| AI
    AI -->|"Câu trả lời"| P
    P -->|"Nhắc / báo định kỳ<br/>lúc 8:00"| PUSH
    PUSH -->|"MSG-22, MSG-23"| U
```

| # | Thành phần / mũi tên | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Người dùng | Người dùng cá nhân, đi làm, chi tiêu hằng ngày; không có vai trò quản trị | Project Profile mục 3 |
| 2 | Personal Finance Assistant | App mobile, chỉ VND, giao diện tiếng Việt, chỉ dùng khi có mạng, 1 tài khoản 1 thiết bị | DEC-08, BR-01 |
| 3 | Dịch vụ AI | Dịch vụ ngoài: đề xuất danh mục và trả lời câu hỏi — dùng chung 1 dịch vụ cho cả 2 việc là `[giả định]` | Project Profile mục 7 |
| 4 | Dịch vụ thông báo đẩy | Dịch vụ ngoài gửi nhắc / báo giao dịch định kỳ tới điện thoại | BR-11 |
| 5 | Người dùng → App: Đăng nhập | Bắt buộc đăng nhập; đăng nhập máy mới thì máy cũ bị đăng xuất (MSG-25); thuộc module nào chưa chốt | BR-01, Q-01 |
| 6 | Người dùng → App: Nhập, sửa, xoá giao dịch | Gồm giao dịch định kỳ và danh mục | F1 |
| 7 | Người dùng → App: Hỏi chatbot | Hỏi bằng tiếng Việt về tài chính của mình | F4 |
| 8 | App → Người dùng | Đề xuất danh mục (F2), báo cáo và file xuất (F3), câu trả lời (F4) | F2, F3, F4 |
| 9 | App → Dịch vụ AI: Thông tin giao dịch | Gửi khi ô danh mục trống; không gửi ảnh hoá đơn; phạm vi thông tin gửi đi chờ Q-10 | BR-03, NFR-07, Q-10 |
| 10 | Dịch vụ AI → App: 1 đề xuất | Chờ tối đa 3 giây; quá giờ hoặc lỗi thì bỏ qua, hiện MSG-21 | BR-03, MSG-21 |
| 11 | App → Dịch vụ AI: Câu hỏi và dữ liệu | Dữ liệu cần để trả lời câu hỏi của chatbot — `[giả định]`, chi tiết hoá sau | FR-40, FR-41, Q-10 |
| 12 | Dịch vụ AI → App: Câu trả lời | Xử lý khi dịch vụ lỗi: chi tiết hoá sau | FR-40, FR-41 |
| 13 | App → Dịch vụ thông báo đẩy | Lúc 8:00 ngày đến hạn, kể cả khi người dùng không mở app | BR-11 |
| 14 | Dịch vụ thông báo đẩy → Người dùng | MSG-22 (nhắc xác nhận), MSG-23 (đã tự ghi) | MSG-22, MSG-23 |

## 2. Luồng module

- **Loại:** luồng module — mở khối sản phẩm thành các module, module nào đọc / gọi module nào (diagram-selection.md mục 1, dòng 1)
- **Phạm vi:** 4 module + Đăng nhập / Tài khoản (chưa thuộc module nào); khớp bản ASCII ở product-scope mục 3
- **Liên quan:** BR-03, BR-04, DEC-08, Q-01, Q-05, Q-06

```mermaid
flowchart LR
    DN["Đăng nhập / Tài khoản<br/>(Q-01)"]
    M1["F1 Expense Tracking"]
    M2["F2 AI Categorization"]
    M3["F3 Finance Analytics<br/>Ngân sách? (Q-05)"]
    M4["F4 AI Chatbot"]

    DN -->|"Người dùng đã đăng nhập"| M1
    M1 -->|"Giao dịch khi ô<br/>danh mục trống"| M2
    M2 -->|"1 đề xuất trong 3 giây<br/>quá giờ thì bỏ qua"| M1
    M1 -->|"Giao dịch và nguồn danh mục<br/>để học [giả định]"| M2
    M1 -->|"Giao dịch và danh mục"| M3
    M3 -->|"Kết quả báo cáo"| M4
    M1 -->|"Giao dịch"| M4
    M4 -.->|"Thêm giao dịch qua chat?<br/>(Q-06)"| M1
```

| # | Thành phần / mũi tên | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Đăng nhập / Tài khoản | Điểm vào chung của app; chưa thuộc module nào | Q-01, BR-01 |
| 2 | F1 Expense Tracking | Ghi, xem, lọc, sửa, xoá giao dịch; giao dịch định kỳ; quản lý danh mục | F1.01 → F1.12 |
| 3 | F2 AI Categorization | Đề xuất 1 danh mục; học từ nguồn danh mục `[giả định]` | F2.01, F2.02 |
| 4 | F3 Finance Analytics | Báo cáo theo kỳ, theo danh mục; xuất dữ liệu; có ngân sách hay không chờ Q-05 | F3.01 → F3.04, DEC-08, Q-05 |
| 5 | F4 AI Chatbot | Trả lời câu hỏi dựa trên giao dịch và báo cáo `[giả định]` | F4.01, F4.02 |
| 6 | Đăng nhập → F1 | Phải đăng nhập mới dùng được các module | BR-01 |
| 7 | F1 → F2: Giao dịch khi ô danh mục trống | Gửi thông tin giao dịch để xin đề xuất | BR-03, FR-33 |
| 8 | F2 → F1: 1 đề xuất | Trong 3 giây; quá giờ hoặc lỗi thì bỏ qua, hiện MSG-21 | BR-03, FR-34 |
| 9 | F1 → F2: Giao dịch và nguồn danh mục | Để đề xuất tốt hơn — `[giả định]` | BR-04, FR-35 |
| 10 | F1 → F3: Giao dịch và danh mục | F3 chỉ đọc, không tạo / sửa giao dịch `[giả định]` | FR-36 → FR-39 |
| 11 | F3 → F4: Kết quả báo cáo | Để trả lời câu hỏi về báo cáo, xu hướng `[giả định]` | FR-41 |
| 12 | F1 → F4: Giao dịch | Để trả lời câu hỏi về giao dịch, chi tiêu `[giả định]` | FR-40 |
| 13 | F4 → F1: Thêm giao dịch qua chat (nét đứt) | Chưa làm lần này (F4.03, mức Won't); có làm hay không chờ Q-06 | F4.03, Q-06 |

## Câu hỏi mở

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào?
- [ ] Q-05: Finance Analytics có chức năng đặt ngân sách theo danh mục / theo tháng không?
- [ ] Q-06: AI Chatbot có cho phép thêm giao dịch bằng cách chat không, hay chỉ hỏi đáp?
- [ ] Q-10: Thông tin nào được gửi cho dịch vụ AI?
