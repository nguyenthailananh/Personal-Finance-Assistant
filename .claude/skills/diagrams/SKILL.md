---
name: diagrams
description: Bước Diagrams của workflow — đọc Product Scope, Feature List, Discovery Note, chọn bộ sơ đồ cần vẽ theo bảng chọn, rồi chạy chuỗi các skill sơ đồ (/context-diagram, /usecase-diagram, /activity, /activity-swimlane, /sequence, /state, /erd, /user-flow), duyệt 1 lần, ghi, kiểm tra bằng script, sinh HTML. Dùng `/diagrams [_product | feature]`.
user-invocable: true
argument-hint: "[_product | feature]"
---

# /diagrams — Chạy chuỗi sơ đồ

Không tự vẽ: chọn **bộ sơ đồ** cần cho sản phẩm / feature rồi gọi từng skill sơ đồ theo chuỗi. Muốn vẽ hoặc sửa một sơ đồ riêng → gọi lẻ skill của loại đó.

## Vị trí trong quy trình

`/feature-list` → **`/diagrams`** → `/srs` → …

Các bước trước (`/feature-discovery`, `/product-scope`, `/feature-list`) vẽ **ASCII**; từ bước này trở đi mới vẽ Mermaid / PlantUML (`diagram-selection.md` mục 3).

## Đầu vào

| Nguồn | Dùng để |
|---|---|
| `docs/_product/product-scope.md` | Module, luồng tổng (ASCII), dịch vụ ngoài |
| `docs/_product/feature-list.md` | Chức năng, mã `F`, ưu tiên |
| `docs/*/discovery/*-discovery.md` | Luồng (ASCII + bước đánh số), BR, MSG, trạng thái, ngoại lệ |
| `docs/_shared/glossary.md` | Nhãn VI ↔ EN |
| `docs/_product/diagrams/`, `docs/*/diagrams/` | Sơ đồ đã có (chế độ cập nhật) |
| `.claude/rules/diagram-selection.md`, `.claude/rules/diagram-correctness.md` | Chọn loại, cách viết, cách kiểm tra |

## Đầu ra

Các file cố định theo cột "File đầu ra" ở `diagram-selection.md` mục 1, mỗi file kèm `.en.md`, `.html`, `.en.html`.

## Menu — hỏi ngay đầu

```
Chạy /diagrams cho phạm vi nào?
  [1] Cả sản phẩm   — context + luồng module, use case
  [2] Một feature   — flows (activity / swimlane / sequence), states, erd
  [3] + user flow   — thêm /user-flow cho feature đó (cần trước /wireframe)
  Gõ "1", "2 expense-tracking", "2,3 expense-tracking", hoặc "1,2,3 expense-tracking".
```

Hỏi **1 lần**. Có tham số (`/diagrams _product`, `/diagrams expense-tracking`) → đề xuất sẵn lựa chọn, BA chỉ cần xác nhận.

## Các bước

1. **Đọc nguồn.** Thiếu `product-scope` (phạm vi 1) hoặc Discovery Note của feature (phạm vi 2, 3) → dừng, gợi ý skill tạo nguồn trước.
2. **Đề xuất bộ sơ đồ** — 1 tin nhắn, mở đầu "Đã chốt: … · Cần bạn quyết: …":

   | Sơ đồ | Skill | File | Lý do chọn (câu hỏi ở `diagram-selection.md` mục 1) | Nguồn |
   |---|---|---|---|---|

   Kèm danh sách luồng / đối tượng **không** vẽ và lý do (mục 2). Chế độ cập nhật: chỉ liệt kê sơ đồ lệch với nguồn. Chọn `[3]` → kèm luôn đề xuất danh sách màn hình + cách chia flow (BA phải chốt, xem `/user-flow`).
3. **Duyệt 1 lần** cho cả chuỗi: bảng file sẽ tạo / sửa (VI + EN, HTML sinh tự động), số sơ đồ mỗi file, số `Q-xx` mới. Chờ `Y`. `n` = sửa bộ sơ đồ (nói chỗ cần đổi), không phải huỷ cả bước.
4. **Chạy chuỗi** theo thứ tự: `/context-diagram` → `/usecase-diagram` → `/activity` / `/activity-swimlane` / `/sequence` → `/state` → `/erd` → `/user-flow`. Mỗi skill làm theo cột "Chạy chuỗi" ở `diagram-correctness.md` mục 3: không hỏi lại, thiếu thì ghi `Q-xx`, ghi bản đầu, kiểm tra ngay bằng script (tự sửa tối đa 2 lần).
5. **Báo kết quả** — 1 bảng:

   | File | Số sơ đồ | Mức 2 | Mức 3 | Mức 4 (AI đã đối chiếu gì) | HTML |
   |---|---|---|---|---|---|

   Kèm số `Q-xx` còn mở và gợi ý bước tiếp (`/srs`, hoặc `/wireframe` nếu đã có user flow).

## Sau khi ghi

- BA xem HTML. Muốn sửa sơ đồ nào → gọi lẻ skill của loại đó (vd `/state expense-tracking`).
- Sửa Discovery Note / Product Scope sau này **không** tự vẽ lại sơ đồ — chạy lại `/diagrams` (chế độ cập nhật) hoặc gọi lẻ.
- Không tự chạy bước tiếp theo của workflow.

## Ghi nguồn

Cách chạy chuỗi nhiều skill sơ đồ sau một menu phạm vi, duyệt gộp 1 lần, ghi bản đầu rồi kiểm bằng script và sửa bằng cách gọi lẻ có tham khảo tầng "Models" của skill `/srs` trong bộ AI4BA BA-Kit (bản thương mại). Nội dung viết mới, không sao chép từ bộ kit.
