---
type: diagram-usecase
feature: _product
status: draft
updated: 2026-12-17
sources:
  - docs/_product/feature-list.md
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/_product/srs/pfa-srs.md
---

# Personal Finance Assistant — Use case

> Xem dạng hình: [pfa-usecase.html](pfa-usecase.html)

## 1. Use case toàn sản phẩm

- **Loại:** use case — ai làm được việc gì với sản phẩm, gom theo module (diagram-selection.md mục 1, dòng 2)
- **Phạm vi:** 20 chức năng Must / Should / Could trong Feature List; không vẽ 4 chức năng mức Won't (F1.13, F1.14, F1.15, F4.03) và Đăng nhập (Q-01, chưa thuộc module nào)
- **Liên quan:** F1.01 → F1.12, F2.01, F2.02, F3.01 → F3.04, F4.01, F4.02; BR-02, BR-03, BR-04, BR-11; Q-05, Q-16

```plantuml
@startuml
left to right direction
skinparam packageStyle rectangle

actor "Người dùng" as U
actor "Hệ thống\n(lịch tự động)" as SYS
actor "Dịch vụ AI" as AI
actor "Dịch vụ\nthông báo đẩy" as PUSH

rectangle "Personal Finance Assistant" {
  rectangle "F1 Expense Tracking" {
    usecase "F1.01 Thêm giao dịch" as UC0101
    usecase "F1.02 Xem danh sách giao dịch" as UC0102
    usecase "F1.03 Lọc / tìm giao dịch" as UC0103
    usecase "F1.04 Sửa giao dịch" as UC0104
    usecase "F1.05 Xoá giao dịch" as UC0105
    usecase "F1.06 Đính kèm ảnh hoá đơn" as UC0106
    usecase "F1.07 Chọn danh mục" as UC0107
    usecase "F1.08 Quản lý danh mục tự tạo" as UC0108
    usecase "F1.09 Tuỳ chỉnh danh mục mặc định" as UC0109
    usecase "F1.10 Tạo / sửa giao dịch định kỳ" as UC0110
    usecase "F1.11 Xác nhận / bỏ qua lần định kỳ" as UC0111
    usecase "F1.11 Ghi / nhắc định kỳ lúc 8:00" as UC0111S
    usecase "F1.12 Gợi ý tạo định kỳ (Q-16)" as UC0112
  }
  rectangle "F2 AI Categorization" {
    usecase "F2.01 Đề xuất danh mục" as UC0201
    usecase "F2.02 Học từ lựa chọn\ncủa người dùng [giả định]" as UC0202
  }
  rectangle "F3 Finance Analytics" {
    usecase "F3.01 Xem báo cáo theo kỳ" as UC0301
    usecase "F3.02 Xem báo cáo theo danh mục" as UC0302
    usecase "F3.03 Xuất dữ liệu" as UC0303
    usecase "F3.04 Đặt ngân sách (Q-05)" as UC0304
  }
  rectangle "F4 AI Chatbot" {
    usecase "F4.01 Hỏi về giao dịch, chi tiêu" as UC0401
    usecase "F4.02 Hỏi về báo cáo, xu hướng" as UC0402
  }
}

U -- UC0101
U -- UC0102
U -- UC0104
U -- UC0105
U -- UC0108
U -- UC0109
U -- UC0110
U -- UC0111
U -- UC0301
U -- UC0302
U -- UC0303
U -- UC0304
U -- UC0401
U -- UC0402
SYS -- UC0111S

UC0201 -- AI
UC0401 -- AI
UC0402 -- AI
UC0111S -- PUSH

UC0101 ..> UC0107 : <<include>>
UC0110 ..> UC0107 : <<include>>
UC0107 ..> UC0202 : <<include>>
UC0201 ..> UC0107 : <<extend>>
UC0108 ..> UC0107 : <<extend>>
UC0106 ..> UC0101 : <<extend>>
UC0103 ..> UC0102 : <<extend>>
UC0112 ..> UC0110 : <<extend>>
@enduml
```

### Vai trò

| Vai trò | Loại | Mô tả | Nối với |
|---|---|---|---|
| Người dùng | Chính | Người dùng cá nhân; không có vai trò quản trị | 14 use case người dùng tự làm |
| Hệ thống (lịch tự động) | Chính | Việc tự chạy theo giờ | F1.11 Ghi / nhắc định kỳ lúc 8:00 |
| Dịch vụ AI | Phụ | Dịch vụ ngoài đề xuất danh mục, trả lời câu hỏi | F2.01, F4.01, F4.02 |
| Dịch vụ thông báo đẩy | Phụ | Dịch vụ ngoài gửi MSG-22, MSG-23 tới điện thoại | F1.11 Ghi / nhắc định kỳ lúc 8:00 |

### Quan hệ include / extend

| # | Từ | Đến | Loại | Lý do | Mã liên quan |
|---|---|---|---|---|---|
| 1 | F1.01 Thêm giao dịch | F1.07 Chọn danh mục | include | Luôn xảy ra: danh mục bắt buộc | BR-02 |
| 2 | F1.10 Tạo / sửa giao dịch định kỳ | F1.07 Chọn danh mục | include | Luôn xảy ra: mẫu định kỳ cũng bắt buộc danh mục | BR-02, FR-23 |
| 3 | F1.07 Chọn danh mục | F2.02 Học từ lựa chọn | include `[giả định]` | Luôn ghi nguồn danh mục; dùng nguồn đó để học là giả định | BR-04, FR-35 |
| 4 | F2.01 Đề xuất danh mục | F1.07 Chọn danh mục | extend | Chỉ xảy ra khi ô danh mục trống | BR-03, FR-33 |
| 5 | F1.08 Quản lý danh mục tự tạo | F1.07 Chọn danh mục | extend | Tuỳ chọn: "+ Tạo danh mục mới" ngay trong form | FR-17, FR-18 |
| 6 | F1.06 Đính kèm ảnh hoá đơn | F1.01 Thêm giao dịch | extend | Tuỳ chọn | FR-14 |
| 7 | F1.03 Lọc / tìm giao dịch | F1.02 Xem danh sách giao dịch | extend | Tuỳ chọn | FR-10, FR-11 |
| 8 | F1.12 Gợi ý tạo định kỳ | F1.10 Tạo / sửa giao dịch định kỳ | extend | Chỉ khi app nhận ra khoản chi lặp lại | FR-32, Q-16 |

**Không vẽ, kèm lý do:** Đăng nhập (chưa thuộc module nào — Q-01); F4 đọc kết quả báo cáo của F3 (là dữ liệu dùng chung, không phải việc của người dùng — xem [pfa-context.md](pfa-context.md) mục 2); 4 chức năng mức Won't.

## Câu hỏi mở

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào?
- [ ] Q-05: Finance Analytics có chức năng đặt ngân sách theo danh mục / theo tháng không?
- [ ] Q-16: Thế nào là "khoản chi lặp lại" để gợi ý tạo giao dịch định kỳ?
