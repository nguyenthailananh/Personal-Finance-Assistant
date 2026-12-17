---
name: srs
description: "[KHUNG — chưa hoàn thiện] Viết Software Requirements Specification cho cả sản phẩm, theo khung IEEE 29148. Dùng `/srs`."
user-invocable: true
---

# /srs — SRS

> **Trạng thái: KHUNG — chưa có nội dung lõi.** Khi được gọi: báo BA rằng skill chưa hoàn thiện, không tự viết tài liệu.

Viết Software Requirements Specification cho cả sản phẩm, theo khung IEEE 29148.

## Vị trí trong quy trình

Diagrams (các skill sơ đồ) → **`/srs`** → `/wireframe`

## Đầu vào

- `docs/_product/product-scope.md`
- `docs/_product/feature-list.md`
- `docs/_product/diagrams/`, `docs/*/diagrams/`
- `docs/*/discovery/*-discovery.md`
- `docs/_shared/glossary.md`

## Đầu ra

- `docs/_product/srs/{product}-srs.md` + `.en.md`

## Mã định danh sinh ra

`FR-xx` (yêu cầu chức năng), `NFR-xx` (yêu cầu phi chức năng)

## Sơ đồ

Khi hoàn thiện skill này, thêm tầng **Sơ đồ** chạy chuỗi (hỏi phạm vi 1 lần → đề xuất bộ sơ đồ theo `.claude/rules/diagram-selection.md` → duyệt 1 lần → gọi `/diagram-activity`, `/diagram-swimlane`, `/diagram-sequence`, `/diagram-state`, `/diagram-erd` → kiểm tra bằng script). Sơ đồ đã có ở `docs/**/diagrams/` thì trỏ tới, không vẽ lại. Use case trong SRS viết bằng chữ, không chứa sequence / state (`.claude/rules/diagram-selection.md` mục 4).

## Các bước

<!-- TODO: BA viết -->

## Quy tắc riêng

<!-- TODO: BA viết -->

## Khung tài liệu

<!-- TODO: tạo file khung trong thư mục skill này -->
