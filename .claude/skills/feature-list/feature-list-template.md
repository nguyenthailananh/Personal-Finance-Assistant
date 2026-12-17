---
type: feature-list
feature: _product
status: draft
updated: {YYYY-MM-DD}
sources:
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/{feature}/discovery/{feature}-discovery.md
---

# Feature List — {Tên sản phẩm}

## 1. Tóm tắt

| Module | Số chức năng | Must | Should | Could | Won't |
|---|---|---|---|---|---|
| F1 {Module} | {n} | {n} | {n} | {n} | {n} |
| **Tổng** | {n} | {n} | {n} | {n} | {n} |

## 2. Cây chức năng

> Xem dạng hình: [feature-list.html](feature-list.html)

```mermaid
mindmap
  root["{Tên sản phẩm}"]
    m1["F1 {Module}"]
      g1["{Nhóm}"]
        f101["F1.01 {Chức năng}"]
        f102["F1.02 {Chức năng}"]
    m2["F2 {Module} [giả định]"]
```

## 3. Bảng chức năng

| Mã | Chức năng | Mô tả ngắn | Nhóm | Ưu tiên | Phụ thuộc | Căn cứ | Trạng thái |
|---|---|---|---|---|---|---|---|
| F1.01 | {…} | {người dùng làm được gì} | {…} | Must / Should / Could / Won't | {mã khác / —} | {Discovery mục 4 / BR-xx / DEC-xx / `[giả định]`} | Đang dùng / Đã bỏ ({lý do}) |

## 4. Tiến độ tài liệu

| Mã | Discovery | SRS | Wireframe | User Story | FRD | Test case |
|---|---|---|---|---|---|---|
| F1.01 | ✅ | | | | | |

## 5. Hành trình người dùng

| Bước | Người dùng làm gì | Chức năng |
|---|---|---|
| 1 | {…} | F1.01 |

## 6. Giả định & câu hỏi mở

**Giả định:**
- {… (**giả định**)}

Danh sách đầy đủ câu hỏi của dự án: [project-profile.md](project-profile.md), mục 9.

- [ ] Q-xx: …
- [x] Q-xx: … → Đã chốt: {DEC-xx / mục}
