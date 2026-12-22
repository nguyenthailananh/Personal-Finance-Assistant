---
type: diagram-usecase
feature: _product
status: draft
updated: 2026-12-22
sources:
  - docs/_product/feature-list.md
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/_product/srs/pfa-srs.md
---

# Personal Finance Assistant — Use case

> Xem dạng hình: [pfa-usecase.html](pfa-usecase.html)

Phạm vi: 20 chức năng Must / Should / Could trong Feature List, chia 4 mục theo nhóm chức năng để hình dễ đọc (mỗi mục ≤ 8 use case). Không vẽ 4 chức năng mức Won't (F1.13, F1.14, F1.15, F4.03) và Đăng nhập (Q-01, chưa thuộc module nào). F4 đọc kết quả báo cáo của F3 là dữ liệu dùng chung, không phải việc của người dùng — xem luồng module ở [product-scope.md](../product-scope.md) mục 3. SRS mục 3 trỏ tới file này.

Ký hiệu (UML 2.5): hình người que = vai trò (actor), nằm ngoài khung; `<<system>>` = vai trò không phải người; hình elip = use case; khung = ranh giới sản phẩm; đường thẳng không mũi tên = vai trò tham gia use case; nét đứt «include» = luôn kéo theo, «extend» = tuỳ chọn mở rộng (mũi tên chỉ về use case gốc).

| Vai trò | Loại | Mô tả | Có ở mục |
|---|---|---|---|
| Người dùng | Chính | Người dùng cá nhân; không có vai trò quản trị | 1, 2, 3, 4 |
| Hệ thống (lịch tự động) | Chính | Việc tự chạy theo giờ | 3 |
| Dịch vụ AI | Phụ | Dịch vụ ngoài đề xuất danh mục, trả lời câu hỏi | 2, 4 |
| Dịch vụ thông báo đẩy | Phụ | Dịch vụ ngoài gửi MSG-22, MSG-23 tới điện thoại | 3 |

## 1. Giao dịch

- **Loại:** use case — ai làm được việc gì, nhóm "Giao dịch" (diagram-selection.md mục 1, dòng 2)
- **Phạm vi:** 7 use case
- **Liên quan:** F1.01 → F1.07; FR-01 → FR-17; BR-02

```plantuml
@startuml
left to right direction
skinparam shadowing false
skinparam ArrowColor #555555
skinparam usecase {
  BackgroundColor #EEF2FF
  BorderColor #6366F1
}
skinparam rectangle {
  BorderColor #94A3B8
}

actor "Người dùng" as U

rectangle "Personal Finance Assistant — Giao dịch" {
  usecase "F1.01 Thêm giao dịch" as UC0101
  usecase "F1.02 Xem danh sách giao dịch" as UC0102
  usecase "F1.03 Lọc / tìm giao dịch" as UC0103
  usecase "F1.04 Sửa giao dịch" as UC0104
  usecase "F1.05 Xoá giao dịch" as UC0105
  usecase "F1.06 Đính kèm ảnh hoá đơn" as UC0106
  usecase "F1.07 Chọn danh mục" as UC0107
}

U -- UC0101
U -- UC0102
U -- UC0104
U -- UC0105

UC0101 ..> UC0107 : <<include>>
UC0106 ..> UC0101 : <<extend>>
UC0103 ..> UC0102 : <<extend>>
@enduml
```

| # | Từ | Đến | Loại | Lý do | Mã liên quan |
|---|---|---|---|---|---|
| 1 | F1.01 Thêm giao dịch | F1.07 Chọn danh mục | include | Luôn xảy ra: danh mục bắt buộc | BR-02 |
| 2 | F1.06 Đính kèm ảnh hoá đơn | F1.01 Thêm giao dịch | extend | Tuỳ chọn | FR-14 |
| 3 | F1.03 Lọc / tìm giao dịch | F1.02 Xem danh sách giao dịch | extend | Tuỳ chọn | FR-10, FR-11 |

## 2. Danh mục và AI đề xuất

- **Loại:** use case — ai làm được việc gì, nhóm "Danh mục và AI đề xuất" (diagram-selection.md mục 1, dòng 2)
- **Phạm vi:** 5 use case
- **Liên quan:** F1.07, F1.08, F1.09, F2.01, F2.02; FR-15 → FR-22, FR-33 → FR-35; BR-03, BR-04, BR-15, BR-16

```plantuml
@startuml
left to right direction
skinparam shadowing false
skinparam ArrowColor #555555
skinparam usecase {
  BackgroundColor #EEF2FF
  BorderColor #6366F1
}
skinparam rectangle {
  BorderColor #94A3B8
}

actor "Người dùng" as U

rectangle "Personal Finance Assistant — Danh mục và AI đề xuất" {
  usecase "F1.07 Chọn danh mục" as UC0107
  usecase "F1.08 Quản lý danh mục tự tạo" as UC0108
  usecase "F1.09 Tuỳ chỉnh danh mục mặc định" as UC0109
  usecase "F2.01 Đề xuất danh mục" as UC0201
  usecase "F2.02 Học từ lựa chọn\ncủa người dùng [giả định]" as UC0202
}

actor "Dịch vụ AI" as AI <<system>>

U -- UC0107
U -- UC0108
U -- UC0109
UC0201 -- AI

UC0201 ..> UC0107 : <<extend>>
UC0108 ..> UC0107 : <<extend>>
UC0107 ..> UC0202 : <<include>>
@enduml
```

| # | Từ | Đến | Loại | Lý do | Mã liên quan |
|---|---|---|---|---|---|
| 1 | F2.01 Đề xuất danh mục | F1.07 Chọn danh mục | extend | Chỉ xảy ra khi ô danh mục trống | BR-03, FR-33 |
| 2 | F1.08 Quản lý danh mục tự tạo | F1.07 Chọn danh mục | extend | Tuỳ chọn: "+ Tạo danh mục mới" ngay trong form | FR-17, FR-18 |
| 3 | F1.07 Chọn danh mục | F2.02 Học từ lựa chọn của người dùng [giả định] | include | Luôn ghi nguồn danh mục; dùng nguồn đó để học là `[giả định]` | BR-04, FR-35 |

## 3. Giao dịch định kỳ

- **Loại:** use case — ai làm được việc gì, nhóm "Giao dịch định kỳ" (diagram-selection.md mục 1, dòng 2)
- **Phạm vi:** 5 use case
- **Liên quan:** F1.10, F1.11, F1.12; FR-23 → FR-32; BR-10 → BR-14; Q-16

```plantuml
@startuml
left to right direction
skinparam shadowing false
skinparam ArrowColor #555555
skinparam usecase {
  BackgroundColor #EEF2FF
  BorderColor #6366F1
}
skinparam rectangle {
  BorderColor #94A3B8
}

actor "Người dùng" as U
actor "Hệ thống\n(lịch tự động)" as SYS <<system>>

rectangle "Personal Finance Assistant — Giao dịch định kỳ" {
  usecase "F1.10 Tạo / sửa giao dịch định kỳ" as UC0110
  usecase "F1.11 Xác nhận / bỏ qua lần định kỳ" as UC0111
  usecase "F1.11 Ghi / nhắc định kỳ lúc 8:00" as UC0111S
  usecase "F1.12 Gợi ý tạo định kỳ (Q-16)" as UC0112
  usecase "F1.07 Chọn danh mục" as UC0107
}

actor "Dịch vụ\nthông báo đẩy" as PUSH <<system>>

U -- UC0110
U -- UC0111
SYS -- UC0111S
UC0111S -- PUSH

UC0110 ..> UC0107 : <<include>>
UC0112 ..> UC0110 : <<extend>>
@enduml
```

| # | Từ | Đến | Loại | Lý do | Mã liên quan |
|---|---|---|---|---|---|
| 1 | F1.10 Tạo / sửa giao dịch định kỳ | F1.07 Chọn danh mục | include | Luôn xảy ra: mẫu định kỳ cũng bắt buộc danh mục (F1.07: xem mục 2) | BR-02, FR-23 |
| 2 | F1.12 Gợi ý tạo định kỳ (Q-16) | F1.10 Tạo / sửa giao dịch định kỳ | extend | Chỉ khi app nhận ra khoản chi lặp lại | FR-32, Q-16 |

## 4. Báo cáo và Chatbot

- **Loại:** use case — ai làm được việc gì, nhóm "Báo cáo và Chatbot" (diagram-selection.md mục 1, dòng 2)
- **Phạm vi:** 6 use case
- **Liên quan:** F3.01 → F3.04, F4.01, F4.02; FR-36 → FR-43; Q-05

```plantuml
@startuml
left to right direction
skinparam shadowing false
skinparam ArrowColor #555555
skinparam usecase {
  BackgroundColor #EEF2FF
  BorderColor #6366F1
}
skinparam rectangle {
  BorderColor #94A3B8
}

actor "Người dùng" as U

rectangle "Personal Finance Assistant — Báo cáo và Chatbot" {
  usecase "F3.01 Xem báo cáo theo kỳ" as UC0301
  usecase "F3.02 Xem báo cáo theo danh mục" as UC0302
  usecase "F3.03 Xuất dữ liệu" as UC0303
  usecase "F3.04 Đặt ngân sách (Q-05)" as UC0304
  usecase "F4.01 Hỏi về giao dịch, chi tiêu" as UC0401
  usecase "F4.02 Hỏi về báo cáo, xu hướng" as UC0402
}

actor "Dịch vụ AI" as AI <<system>>

U -- UC0301
U -- UC0302
U -- UC0303
U -- UC0304
U -- UC0401
U -- UC0402
UC0401 -- AI
UC0402 -- AI
@enduml
```

Không có quan hệ include / extend: mỗi việc người dùng làm độc lập; F4.01, F4.02 dùng Dịch vụ AI để trả lời.

## Câu hỏi mở

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào?
- [ ] Q-05: Finance Analytics có chức năng đặt ngân sách theo danh mục / theo tháng không?
- [ ] Q-16: Thế nào là "khoản chi lặp lại" để gợi ý tạo giao dịch định kỳ?
