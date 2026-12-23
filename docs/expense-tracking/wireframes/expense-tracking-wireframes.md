---
type: wireframe-index
feature: expense-tracking
status: draft
updated: 2026-12-23
sources:
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
  - docs/_shared/screen-patterns.md
---

# Expense Tracking — Mục lục wireframe

- **File Figma:** [PFA Wireframe](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00) — page `expense-tracking`, mỗi flow 1 Section
- **Trạng thái dùng chung:** [screen-patterns.md](../../_shared/screen-patterns.md) (mẫu P-01 → P-08)
- Wireframe low-fi xám, khung mobile 375 × 812; mỗi flow 1 file, theo user flow mục 3.

> Sơ đồ: [expense-tracking-userflow.html](../diagrams/expense-tracking-userflow.html)

## 1. Danh sách flow

| Flow | Tên | File | Màn hình | Figma | Tình trạng |
|---|---|---|---|---|---|
| 1 | Thêm giao dịch | — | SCR-01, SCR-02, SCR-03, SCR-04 | — | Chưa vẽ |
| 2 | Xem, lọc, tìm | [expense-tracking-flow-2.md](expense-tracking-flow-2.md) | SCR-01, SCR-05 | [Section Flow 2](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-218) | Nháp — chờ Q-24 → Q-27 |
| 3 | Sửa, xoá giao dịch | [expense-tracking-flow-3.md](expense-tracking-flow-3.md) | SCR-01, SCR-02, SCR-03 | [Section Flow 3](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-267) | Nháp — chờ Q-28 |
| 4 | Quản lý danh mục | — | SCR-06, SCR-04 | — | Chưa vẽ |
| 5 | Giao dịch định kỳ | — | SCR-07, SCR-08, SCR-03, SCR-04 | — | Chưa vẽ |
| 6 | Xử lý lần định kỳ đến hạn | — | SCR-09, SCR-01, SCR-02 | — | Chưa vẽ |

## 2. Danh sách màn hình

Màn dùng ở nhiều flow được vẽ đầy đủ ở flow ghi trong cột "Vẽ đầy đủ ở"; flow khác chỉ vẽ phần khác.

| SCR | Tên | Vẽ đầy đủ ở | Figma |
|---|---|---|---|
| SCR-01 | Danh sách giao dịch | [Flow 2 mục 1](expense-tracking-flow-2.md#1-scr-01-danh-sách-giao-dịch) | [frame](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-3) |
| SCR-02 | Thêm / sửa giao dịch | [Flow 3 mục 2](expense-tracking-flow-3.md#2-scr-02-thêm--sửa-giao-dịch) — chế độ sửa; chế độ thêm ghi phần khác ở Flow 1 | [frame](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-2) |
| SCR-03 | Chọn danh mục | [Flow 3 mục 3](expense-tracking-flow-3.md#3-scr-03-chọn-danh-mục) | [frame](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-128) |
| SCR-04 | Tạo / sửa danh mục | — | — |
| SCR-05 | Bộ lọc | [Flow 2 mục 2](expense-tracking-flow-2.md#2-scr-05-bộ-lọc) | [frame](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-156) |
| SCR-06 | Quản lý danh mục | — | — |
| SCR-07 | Danh sách giao dịch định kỳ | — | — |
| SCR-08 | Tạo / sửa giao dịch định kỳ | — | — |
| SCR-09 | Chờ xác nhận | — | — |
