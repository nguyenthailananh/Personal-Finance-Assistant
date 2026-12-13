---
type: product-scope
feature: _product
status: draft
updated: 2026-12-13
sources:
  - docs/_shared/project-profile.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
---

# Phạm vi sản phẩm — Personal Finance Assistant

## 1. Tóm tắt

App mobile giúp người dùng cá nhân ghi lại thu/chi hằng ngày, được AI tự phân loại, xem báo cáo tài chính và hỏi đáp về tình hình tài chính của mình bằng chatbot. Chỉ dùng VND, chỉ online, bắt buộc đăng nhập.

## 2. Các module

| Module | Mục đích | Phụ thuộc |
|---|---|---|
| Expense Tracking | Ghi, sửa, xoá giao dịch thu/chi; giao dịch định kỳ; quản lý danh mục | Nền dữ liệu cho 3 module còn lại |
| AI Categorization | Đề xuất danh mục cho giao dịch khi ô danh mục trống | Được Expense Tracking gọi khi nhập giao dịch |
| Finance Analytics | Báo cáo thu/chi theo kỳ, theo danh mục; xuất dữ liệu | Đọc dữ liệu giao dịch và danh mục |
| AI Chatbot | Trả lời câu hỏi của người dùng về tài chính của họ | Đọc dữ liệu giao dịch và kết quả báo cáo |

## 3. Luồng tổng

```
┌──────────────┐
│ Đăng nhập    │  (Q-01: module nào phụ trách?)
└──────┬───────┘
       ▼
┌────────────────────────── EXPENSE TRACKING ──────────────────────────┐
│ Bấm "+" → nhập số tiền, thu/chi, ngày, ghi chú, ảnh                  │
│ Ô danh mục trống? ──Có──► gọi AI CATEGORIZATION (chờ ≤3 giây)        │
│        │                     │                                       │
│        Không                 ▼                                       │
│        │            Hiện 1 đề xuất → User: giữ / chọn có sẵn / tạo mới│
│        ▼                     │                                       │
│   Lưu giao dịch ◄────────────┘   (ghi lại nguồn danh mục: AI / user)  │
│   + Giao dịch định kỳ (Tự động / Nhắc xác nhận, push 8:00)           │
└──────┬───────────────────────────────────────────────────────────────┘
       │ Dữ liệu giao dịch
       ├──────────────────────────────┬────────────────────────────────┐
       ▼                              ▼                                ▼
┌─────────────────────┐  ┌──────────────────────────┐  ┌──────────────────────────┐
│ AI CATEGORIZATION   │  │ FINANCE ANALYTICS        │  │ AI CHATBOT               │
│ Học từ lần user sửa │  │ Báo cáo thu/chi theo kỳ, │  │ User hỏi bằng lời        │
│ danh mục [giả định] │  │ theo danh mục; xuất dữ   │  │ → trả lời dựa trên dữ    │
│                     │  │ liệu (DEC-08)            │  │ liệu giao dịch + báo cáo │
│                     │  │ Ngân sách? (Q-05)        │  │ Thêm giao dịch qua chat? │
│                     │  │                          │  │ (Q-06)                   │
└─────────────────────┘  └──────────────────────────┘  └──────────────────────────┘
```

## 4. Giả định

- AI Categorization học từ những lần người dùng không giữ đề xuất và chọn danh mục khác (**giả định**, chưa được BA xác nhận).

## 5. Câu hỏi mở

Danh sách đầy đủ câu hỏi của dự án (Q-01 → Q-07, cả mở và đã đóng): [project-profile.md](../_shared/project-profile.md), mục 9.

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? (đã nêu trong Discovery Note của Expense Tracking)
- [ ] Q-05: Finance Analytics có chức năng đặt ngân sách theo danh mục / theo tháng không?
- [ ] Q-06: AI Chatbot có cho phép thêm giao dịch bằng cách chat không, hay chỉ hỏi đáp?
