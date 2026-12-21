---
type: diagram-context
feature: _product
status: draft
updated: 2026-12-20
sources:
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/_product/srs/pfa-srs.md
---

# Personal Finance Assistant — Context

> Xem dạng hình: [pfa-context.html](pfa-context.html)

## 1. Context

- **Loại:** context — sản phẩm nằm giữa người dùng và dịch vụ ngoài nào, trao đổi gì (diagram-selection.md mục 1, dòng 1)
- **Phạm vi:** sản phẩm là 1 khối (gồm cả lịch tự động 8:00); không vẽ module bên trong. Mỗi cặp nút 1 mũi tên — chi tiết từng trao đổi ở bảng dưới
- **Liên quan:** DEC-08, BR-01, BR-03, BR-11, MSG-09, MSG-21, MSG-22, MSG-23, NFR-07, Q-01; SRS mục 2.1, 2.2, 6

```mermaid
flowchart LR
    U["Người dùng"]
    P["Personal Finance Assistant<br/>app mobile, chỉ online"]
    AI["Dịch vụ AI"]
    PUSH["Dịch vụ thông báo đẩy"]

    U <-->|"Đăng nhập, giao dịch, hỏi<br/>Báo cáo, đề xuất, trả lời"| P
    P <-->|"Giao dịch, câu hỏi<br/>Đề xuất, câu trả lời"| AI
    P -->|"Nhắc định kỳ 8:00"| PUSH
    PUSH -->|"MSG-22, MSG-23"| U
```

| # | Thành phần / mũi tên | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Người dùng | Người dùng cá nhân, đi làm, chi tiêu hằng ngày; không có vai trò quản trị | Project Profile mục 3; SRS mục 2.2 |
| 2 | Personal Finance Assistant | App mobile (iOS, Android), chỉ VND, giao diện tiếng Việt, chỉ dùng khi có mạng, 1 tài khoản 1 thiết bị. Bên trong có lịch tự động chạy lúc 8:00 để ghi / nhắc giao dịch định kỳ | DEC-08, BR-01, BR-11, NFR-11 |
| 3 | Dịch vụ AI | Dịch vụ ngoài: đề xuất danh mục và trả lời câu hỏi — dùng chung 1 dịch vụ cho cả 2 việc là `[giả định]` | Project Profile mục 7; SRS mục 2.4, 6 |
| 4 | Dịch vụ thông báo đẩy | Dịch vụ ngoài gửi nhắc / báo giao dịch định kỳ tới điện thoại | BR-11 |
| 5 | Người dùng ↔ App | **Người dùng gửi:** đăng nhập (bắt buộc, 1 thiết bị; đăng nhập máy mới thì máy cũ bị đăng xuất — MSG-25; thuộc module nào chờ Q-01); nhập, sửa, xoá giao dịch, giao dịch định kỳ, danh mục (F1); hỏi chatbot bằng tiếng Việt (F4). **App trả về:** đề xuất danh mục (F2); báo cáo và file xuất (F3); câu trả lời (F4) | BR-01, Q-01, F1 → F4 |
| 6 | App ↔ Dịch vụ AI | **App gửi:** loại, số tiền, ghi chú của giao dịch khi ô danh mục trống; câu hỏi chatbot và số liệu cần để trả lời. Không gửi ảnh hoá đơn, tên, email, số điện thoại. **Dịch vụ AI trả về:** 1 danh mục đề xuất, chờ tối đa 3 giây, quá giờ hoặc lỗi thì bỏ qua và hiện MSG-21; câu trả lời cho chatbot, lỗi thì báo MSG-09 và giữ câu hỏi để gửi lại | BR-03, NFR-07, MSG-21, MSG-09, FR-33, FR-34, FR-40 → FR-42 |
| 7 | App → Dịch vụ thông báo đẩy | Lúc 8:00 ngày đến hạn của giao dịch định kỳ, kể cả khi người dùng không mở app; gửi tên khoản, số tiền. Dịch vụ lỗi → Tự động vẫn ghi, Nhắc vẫn ở "Chờ xác nhận" | BR-11, FR-28, FR-29, NFR-05 |
| 8 | Dịch vụ thông báo đẩy → Người dùng | MSG-22 (nhắc xác nhận), MSG-23 (đã tự ghi) | MSG-22, MSG-23 |

## 2. Luồng module

- **Loại:** luồng module — mở khối sản phẩm thành các module, module nào đọc / gọi module nào (diagram-selection.md mục 1, dòng 1)
- **Phạm vi:** 4 module + Đăng nhập / Tài khoản (chưa thuộc module nào); khớp bản ASCII ở product-scope mục 3. Điều chưa chốt của module ghi ngay trong nút
- **Liên quan:** BR-01, BR-03, BR-04, DEC-08, Q-01, Q-05, Q-06

```mermaid
flowchart LR
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    DN["Đăng nhập / Tài khoản<br/>(Q-01)"]
    M1["F1 Expense Tracking"]
    M2["F2 AI Categorization<br/>Học từ lựa chọn [giả định]"]
    M3["F3 Finance Analytics<br/>Ngân sách? (Q-05)"]
    M4["F4 AI Chatbot<br/>Thêm qua chat? (Q-06)"]

    BD --> DN
    DN -->|"Đã đăng nhập"| M1
    M1 <-->|"Giao dịch, nguồn danh mục<br/>1 đề xuất trong 3 giây"| M2
    M1 -->|"Giao dịch, danh mục"| M3
    M1 -->|"Giao dịch"| M4
    M3 -->|"Kết quả báo cáo"| M4
```

| # | Thành phần / mũi tên | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Đăng nhập / Tài khoản | Điểm vào chung của app (chấm đen ● = điểm bắt đầu); chưa thuộc module nào. Không có điểm kết thúc chung — các module dùng độc lập | Q-01, BR-01 |
| 2 | F1 Expense Tracking | Ghi, xem, lọc, sửa, xoá giao dịch; giao dịch định kỳ; quản lý danh mục | F1.01 → F1.12; FR-01 → FR-32 |
| 3 | F2 AI Categorization | Đề xuất 1 danh mục; học từ nguồn danh mục `[giả định]` | F2.01, F2.02; FR-33 → FR-35 |
| 4 | F3 Finance Analytics | Báo cáo theo kỳ, theo danh mục; xuất dữ liệu; có ngân sách hay không chờ Q-05 | F3.01 → F3.04; FR-36 → FR-39; DEC-08, Q-05 |
| 5 | F4 AI Chatbot | Trả lời câu hỏi dựa trên giao dịch và báo cáo; lưu lịch sử hỏi đáp; thêm giao dịch qua chat chưa làm lần này (F4.03, mức Won't), có làm hay không chờ Q-06 | F4.01 → F4.03; FR-40 → FR-43; Q-06 |
| 6 | Đăng nhập → F1 | Phải đăng nhập mới dùng được các module | BR-01 |
| 7 | F1 ↔ F2 | **F1 gửi:** thông tin giao dịch khi ô danh mục trống; giao dịch và nguồn danh mục để học `[giả định]`. **F2 trả về:** 1 đề xuất trong 3 giây; quá giờ hoặc lỗi thì bỏ qua, hiện MSG-21 | BR-03, BR-04, FR-33, FR-34, FR-35 |
| 8 | F1 → F3 | Giao dịch và danh mục; F3 chỉ đọc, không tạo / sửa giao dịch `[giả định]` | FR-36 → FR-39 |
| 9 | F1 → F4 | Giao dịch, để trả lời câu hỏi về giao dịch, chi tiêu; F4 chỉ đọc `[giả định]` | FR-40 |
| 10 | F3 → F4 | Kết quả báo cáo, để trả lời câu hỏi về báo cáo, xu hướng | FR-41 |

## Câu hỏi mở

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào?
- [ ] Q-05: Finance Analytics có chức năng đặt ngân sách theo danh mục / theo tháng không?
- [ ] Q-06: AI Chatbot có cho phép thêm giao dịch bằng cách chat không, hay chỉ hỏi đáp?
