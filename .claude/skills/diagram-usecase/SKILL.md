---
name: diagram-usecase
description: Vẽ sơ đồ use case (PlantUML) — ai làm được việc gì với sản phẩm, gom theo module, quan hệ include / extend đúng chuẩn UML. Ghi vào `docs/_product/diagrams/{product}-usecase.md` + HTML. Dùng `/diagram-usecase`; skill khác (vd `/srs`) có thể gọi theo chuỗi.
user-invocable: true
argument-hint: "[module, tuỳ chọn]"
---

# /diagram-usecase — Use case (PlantUML)

Một hình cho thấy **phạm vi theo vai trò**: mỗi vai trò làm được những việc gì, việc nào luôn kéo theo việc nào. Chỉ là sơ đồ — mô tả chi tiết từng use case (bằng chữ) thuộc SRS / FRD.

Đọc trước: `.claude/rules/diagram-selection.md`, `.claude/rules/diagram-correctness.md`.

## Khi dùng / không dùng

| Dùng | Không dùng → thay bằng |
|---|---|
| Nhìn tổng phạm vi sản phẩm hoặc một module có ≥ 3 việc | 1 vai trò + 1–2 việc → 1 câu mô tả |
| | Chi tiết các bước của 1 việc → `/diagram-activity` / `/diagram-sequence` |

## Đầu vào

`docs/_product/feature-list.md` (chức năng Must / Should / Could, mã `F`), `product-scope.md`, `project-profile.md` (vai trò), `glossary`; file use case đã có.

## Đầu ra

`docs/_product/diagrams/{product}-usecase.md` + `.en.md` + `.html` + `.en.html`. Sơ đồ lớn → mỗi module 1 mục. Dưới sơ đồ: bảng vai trò và bảng quan hệ include / extend kèm lý do.

## Quy tắc riêng — ĐÚNG / SAI

Cách viết đúng ngược với thói quen vẽ mũi tên ở các sơ đồ khác — soi kỹ:

| | ĐÚNG | SAI |
|---|---|---|
| Khung | `@startuml` … `@enduml`, `left to right direction` (script bắt thiếu khung) | |
| Vai trò ↔ việc | Đường thẳng **không mũi tên**: `U -- UC01` | `U --> UC01` |
| Include | Nét đứt từ việc gốc tới việc luôn kéo theo: `UC01 ..> UC05 : <<include>>` (script bắt nếu không phải `..>`) | `UC01 --> UC05 : <<include>>` |
| Extend | Nét đứt từ việc **tuỳ chọn** tới việc gốc: `UC07 ..> UC01 : <<extend>>` | Ngược hướng |
| Nét đứt | Luôn ghi `<<include>>` / `<<extend>>` (script cảnh báo) | `..>` không nhãn |
| Tên việc | Động từ + đối tượng, kèm mã: `usecase "F1.01 Thêm giao dịch" as UC01` | Danh từ chung chung |
| Ranh giới | `rectangle "{Tên sản phẩm}" { … }`; vai trò nằm ngoài | Vai trò trong ranh giới |
| Won't | Không vẽ chức năng mức Won't | |

## Các bước

Như `/diagram-activity` (đọc nguồn → liệt kê vai trò + việc + quan hệ → duyệt → ghi → kiểm tra → BA xem HTML, sửa tối đa 3 lần khi gọi lẻ).

## Tự kiểm nghiệp vụ (mức 4)

- Mọi chức năng Must / Should trong `feature-list` có use case; mã `F` khớp.
- Mỗi use case nối với ít nhất 1 vai trò (trực tiếp hoặc qua include / extend).
- Include dùng cho việc **luôn** xảy ra; extend cho việc **tuỳ chọn** — lý do ghi trong bảng quan hệ.
