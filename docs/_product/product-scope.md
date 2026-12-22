---
type: product-scope
feature: _product
status: draft
updated: 2026-12-22
sources:
  - docs/_product/project-profile.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
---

# Phạm vi sản phẩm — Personal Finance Assistant

## 1. Tóm tắt

Personal Finance Assistant là app mobile giúp người dùng cá nhân ghi lại thu chi hằng ngày, được AI đề xuất danh mục khi nhập, xem báo cáo tài chính và hỏi đáp về tài chính của mình bằng chatbot tiếng Việt. App chỉ dùng VND, bắt buộc đăng nhập, mỗi tài khoản dùng trên 1 thiết bị và chỉ hoạt động khi có mạng (DEC-08).

## 2. Các module

| Module | Mục đích | Phụ thuộc | Căn cứ |
|---|---|---|---|
| Expense Tracking | Ghi, xem, lọc, sửa, xoá giao dịch thu/chi; giao dịch định kỳ; quản lý danh mục | Gọi AI Categorization khi ô danh mục trống | Discovery Note Expense Tracking |
| AI Categorization | Đề xuất 1 danh mục cho giao dịch trong tối đa 3 giây; học từ nguồn danh mục (user giữ hay đổi đề xuất) | Đọc thông tin giao dịch và nguồn danh mục từ Expense Tracking | BR-03, BR-04; phần "học" là `[giả định]` |
| Finance Analytics | Báo cáo thu/chi theo kỳ, theo danh mục; xuất dữ liệu; ngân sách? (Q-05) | Đọc giao dịch và danh mục từ Expense Tracking | DEC-08 (xuất dữ liệu); phần còn lại `[giả định]` |
| AI Chatbot | Trả lời câu hỏi của user về tài chính của họ; thêm giao dịch qua chat? (Q-06) | Đọc giao dịch (Expense Tracking) và kết quả báo cáo (Finance Analytics) | `[giả định]` |

Đăng nhập / Tài khoản chưa thuộc module nào (Q-01) — là điểm vào chung của app.

## 3. Luồng tổng

```
┌──────────────────────┐
│ Đăng nhập / Tài khoản│  (Q-01: thuộc module nào?)
│ 1 thiết bị / TK      │  DEC-08
└──────────┬───────────┘
           ▼
┌──────────────────────────── EXPENSE TRACKING ────────────────────────────┐
│ Bấm "+" → nhập loại, số tiền, ngày, ghi chú, ảnh                         │
│ Ô danh mục trống? ──Có──► [gửi thông tin giao dịch] ──► AI CATEGORIZATION │
│                     ◄── [1 đề xuất, ≤3 giây; quá giờ → bỏ qua] ──────────┘│
│ User: giữ đề xuất / chọn có sẵn / tạo mới → Lưu giao dịch + nguồn danh mục │
│ Giao dịch định kỳ: tự ghi / nhắc xác nhận lúc 8:00 (thông báo đẩy)         │
└──────────┬──────────────────────────────┬────────────────────────────────┘
           │ [giao dịch + nguồn danh mục]  │ [giao dịch + danh mục]
           ▼                               ▼
┌──────────────────────┐        ┌───────────────────────────┐
│ AI CATEGORIZATION    │        │ FINANCE ANALYTICS         │
│ Học từ lần user đổi  │        │ Báo cáo theo kỳ, danh mục │
│ đề xuất [giả định]   │        │ Xuất dữ liệu (DEC-08)     │
└──────────────────────┘        │ Ngân sách? (Q-05)         │
                                └─────────────┬─────────────┘
                                              │ [kết quả báo cáo]
           ┌──────────────────────────────────┘
           ▼
┌──────────────────────────────────────────────┐
│ AI CHATBOT                                   │
│ User hỏi bằng lời → trả lời dựa trên         │◄── [giao dịch] ── Expense Tracking
│ giao dịch + báo cáo [giả định]               │
│ Thêm giao dịch qua chat? (Q-06)              │
└──────────────────────────────────────────────┘
```

Quy trình tổng từng luồng (vẽ chuẩn BPMN 2.0): [pfa-bpmn.html](diagrams/pfa-bpmn.html).

## 4. Giả định

- AI Categorization học từ những lần người dùng không giữ đề xuất mà chọn danh mục khác (**giả định**).
- Finance Analytics và AI Chatbot chỉ **đọc** dữ liệu do Expense Tracking ghi, không tự tạo / sửa giao dịch — trừ khi Q-06 được chốt là có (**giả định**).
- AI Categorization và AI Chatbot dùng chung một dịch vụ AI bên ngoài (**giả định**).
- AI Categorization, Finance Analytics, AI Chatbot chưa có Discovery Note — mô tả ở mức chức năng chính (**giả định**).

## 5. Câu hỏi mở

Danh sách đầy đủ câu hỏi của dự án (cả mở và đã đóng): [project-profile.md](project-profile.md), mục 9.

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? (nêu trong Discovery Note Expense Tracking)
- [ ] Q-05: Finance Analytics có chức năng đặt ngân sách theo danh mục / theo tháng không?
- [ ] Q-06: AI Chatbot có cho phép thêm giao dịch bằng cách chat không, hay chỉ hỏi đáp?
