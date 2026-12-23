---
type: testcases-index
feature: expense-tracking
status: draft
updated: 2026-12-23
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/diagrams/expense-tracking-state.md
---

# Expense Tracking — Test Cases

> Xem dạng bảng để review: [expense-tracking-testcases.html](expense-tracking-testcases.html) — sinh bằng `node _scripts/render-testcases.js docs/expense-tracking/test/testcases`.
> Nguồn: FRD cập nhật 2026-12-21 · user story cập nhật 2026-12-21.
> Viết ngày 2026-12-21, chia 2 lần để dễ duyệt: lần 1 F1.01 → F1.07, F2.01 (TC-001 → TC-067); lần 2 F1.08 → F1.11 (TC-068 → TC-149).

**Điều kiện chung cho mọi TC:** đã đăng nhập (cách đăng nhập chờ Q-01); thiết bị có mạng (trừ bước tắt mạng ghi trong TC); tài khoản có bộ danh mục mặc định 10 Chi / 5 Thu (FR-21); môi trường test đặt được ngày giờ và giả lập dịch vụ AI / dịch vụ thông báo đẩy khi TC cần (Q-23). Số tiền nhập không có "đ", hiện trên app dạng `1.000.000 đ` (NFR-10).

## 1. Tổng quan

| F | Chức năng | File | TC | Chính | Lỗi | Biên | Trạng thái | Phi chức năng | Cao / TB / Thấp | Tay / Tự động được | Chưa sẵn sàng |
|---|---|---|---|---|---|---|---|---|---|---|---|
| F1.01 | Thêm giao dịch | [expense-tracking-testcases-f1-01.md](expense-tracking-testcases-f1-01.md) | 21 | 4 | 9 | 6 | 0 | 2 | 15 / 4 / 2 | 5 / 16 | TC-019 |
| F1.02 | Xem danh sách giao dịch | [expense-tracking-testcases-f1-02.md](expense-tracking-testcases-f1-02.md) | 7 | 4 | 2 | 0 | 0 | 1 | 6 / 1 / 0 | 3 / 4 | 0 |
| F1.03 | Lọc, tìm giao dịch | [expense-tracking-testcases-f1-03.md](expense-tracking-testcases-f1-03.md) | 10 | 5 | 4 | 0 | 0 | 1 | 0 / 10 / 0 | 3 / 7 | TC-030 |
| F1.04 | Sửa giao dịch | [expense-tracking-testcases-f1-04.md](expense-tracking-testcases-f1-04.md) | 7 | 2 | 3 | 1 | 0 | 1 | 5 / 2 / 0 | 3 / 4 | 0 |
| F1.05 | Xoá giao dịch | [expense-tracking-testcases-f1-05.md](expense-tracking-testcases-f1-05.md) | 5 | 3 | 1 | 0 | 0 | 1 | 4 / 1 / 0 | 3 / 2 | 0 |
| F1.06 | Đính kèm ảnh hoá đơn | [expense-tracking-testcases-f1-06.md](expense-tracking-testcases-f1-06.md) | 6 | 3 | 1 | 2 | 0 | 0 | 0 / 0 / 6 | 0 / 6 | 0 |
| F1.07 | Chọn danh mục | [expense-tracking-testcases-f1-07.md](expense-tracking-testcases-f1-07.md) | 3 | 3 | 0 | 0 | 0 | 0 | 3 / 0 / 0 | 0 / 3 | 0 |
| F1.08 | Danh mục tự tạo | [expense-tracking-testcases-f1-08.md](expense-tracking-testcases-f1-08.md) | 18 | 11 | 4 | 3 | 0 | 0 | 1 / 15 / 2 | 2 / 16 | TC-078 |
| F1.09 | Danh mục mặc định | [expense-tracking-testcases-f1-09.md](expense-tracking-testcases-f1-09.md) | 9 | 5 | 4 | 0 | 0 | 0 | 1 / 8 / 0 | 2 / 7 | TC-086 |
| F1.10 | Giao dịch định kỳ (tạo / sửa / xoá mẫu) | [expense-tracking-testcases-f1-10.md](expense-tracking-testcases-f1-10.md) | 27 | 14 | 7 | 3 | 3 | 0 | 3 / 23 / 1 | 6 / 21 | 0 |
| F1.11 | Ghi / nhắc giao dịch định kỳ | [expense-tracking-testcases-f1-11.md](expense-tracking-testcases-f1-11.md) | 28 | 14 | 9 | 4 | 1 | 0 | 3 / 24 / 1 | 23 / 5 | 0 |
| F2.01 | Đề xuất danh mục | [expense-tracking-testcases-f2-01.md](expense-tracking-testcases-f2-01.md) | 8 | 5 | 3 | 0 | 0 | 0 | 8 / 0 / 0 | 7 / 1 | TC-061, TC-062, TC-063 |
| | **Tổng** | | **149** | **73** | **47** | **19** | **4** | **6** | **49 / 88 / 12** | **57 / 92** | **7** |

## 2. Ma trận phủ

### 2.1 FR → US AC → TC

| FR | US AC | TC | Ghi chú |
|---|---|---|---|
| FR-01 | US-01 AC-1 | TC-001 | |
| FR-01 | US-01 AC-8 | TC-013 | |
| FR-02 | US-01 AC-1 | TC-001, TC-018, TC-019 | TC-019 chưa sẵn sàng |
| FR-03 | US-01 AC-3 | TC-005, TC-006, TC-014, TC-015 | |
| FR-04 | US-01 AC-4 | TC-007 | |
| FR-05 | US-01 AC-2 | TC-002, TC-003, TC-004 | |
| FR-06 | US-01 AC-5 | TC-012 | |
| FR-07 | US-01 AC-6 | TC-010 | |
| FR-08 | US-01 AC-7 | TC-011, TC-016, TC-017 | |
| FR-09 | US-04 AC-1 | TC-022, TC-028 | |
| FR-09 | US-04 AC-3 | TC-024 | |
| FR-09 | US-04 AC-4 | TC-026, TC-027 | |
| FR-09 | US-04 AC-5 | TC-025 | |
| FR-10 | US-05 AC-1 | TC-029, TC-030, TC-033, TC-038 | TC-030 chưa sẵn sàng; chọn nhiều danh mục và nút "Xoá lọc" chưa có TC — chờ Q-25, Q-27 |
| FR-10 | US-05 AC-2 | TC-034 | |
| FR-10 | US-05 AC-3 | TC-036 | |
| FR-11 | US-06 AC-1 | TC-031, TC-038 | |
| FR-11 | US-06 AC-2 | TC-035 | |
| FR-11 | US-06 AC-3 | TC-037 | |
| FR-11 | US-06 AC-4 | TC-032 | |
| FR-12 | US-04 AC-2 | TC-023 | |
| FR-12 | US-07 AC-1 | TC-039, TC-045 | |
| FR-12 | US-07 AC-2 | TC-040 | |
| FR-12 | US-07 AC-3 | TC-041, TC-042, TC-043 | Dùng chung TC-005 (MSG-01), TC-007 (MSG-04), TC-009 (đổi loại) |
| FR-12 | US-07 AC-4 | TC-044 | Sửa không tính giới hạn 200 |
| FR-13 | US-08 AC-1 | TC-046, TC-050 | |
| FR-13 | US-08 AC-2 | TC-047 | |
| FR-13 | US-08 AC-3 | TC-048 | |
| FR-13 | US-08 AC-4 | TC-049 | |
| FR-14 | US-03 AC-1 | TC-051, TC-055 | |
| FR-14 | US-03 AC-2 | TC-052, TC-053 | |
| FR-14 | US-03 AC-3 | TC-054, TC-056 | |
| FR-15 | US-02 AC-3 | TC-008, TC-042 | |
| FR-16 | US-02 AC-4 | TC-009, TC-042 | |
| FR-17 | US-02 AC-1 | TC-057 | |
| FR-17 | US-02 AC-2 | TC-058 | |
| FR-17 | US-09 AC-2 | TC-059 | |
| FR-18 | US-09 AC-2 | TC-059 | |
| FR-18 | US-09 AC-1 | TC-068, TC-069, TC-071 |  |
| FR-18 | US-09 AC-3 | TC-070, TC-079, TC-083, TC-084 |  |
| FR-18 | US-09 AC-5 | TC-081 |  |
| FR-18 | US-09 AC-6 | TC-072 |  |
| FR-19 | US-09 AC-4 | TC-080, TC-085 |  |
| FR-20 | US-10 AC-1 | TC-073 |  |
| FR-20 | US-10 AC-2 | TC-074, TC-075 |  |
| FR-20 | US-10 AC-3 | TC-076, TC-077 |  |
| FR-20 | US-10 AC-4 | TC-082 |  |
| FR-20 | — (FRD F1.08 bước B2, B3a) | TC-078 | TC-078 chưa sẵn sàng — MSG-24 khi chỉ mẫu định kỳ dùng |
| FR-21 | US-02 AC-1 | TC-057, TC-086 | TC-086 chưa sẵn sàng (Q-01) |
| FR-22 | US-11 AC-1 | TC-087 |  |
| FR-22 | US-11 AC-2 | TC-088, TC-089, TC-090 |  |
| FR-22 | US-11 AC-3 | TC-091 |  |
| FR-22 | US-11 AC-4 | TC-092 |  |
| FR-22 | US-11 AC-5 | TC-093, TC-094 |  |
| FR-22 | US-15 AC-6 | TC-139 |  |
| FR-22 | US-16 AC-8 | TC-141 |  |
| FR-23 | US-12 AC-1 | TC-095, TC-096 |  |
| FR-23 | US-12 AC-2 | TC-097, TC-098, TC-109, TC-110, TC-111, TC-117 | |
| FR-23 | US-12 AC-4 | TC-113 |  |
| FR-23 | US-12 AC-5 | TC-099, TC-100 |  |
| FR-23 | US-12 AC-6 | TC-126, TC-129 |  |
| FR-24 | US-12 AC-3 | TC-112, TC-118 |  |
| FR-25 | US-15 AC-3 | TC-145, TC-146, TC-147 |  |
| FR-25 | US-16 AC-5 | TC-148 |  |
| FR-25 | — (FRD F1.10 bước A6) | TC-116 | Mẫu hằng năm bắt đầu 29/02 |
| FR-26 | US-13 AC-1 | TC-102, TC-103 |  |
| FR-26 | US-13 AC-2 | TC-101 |  |
| FR-26 | US-13 AC-3 | TC-119 |  |
| FR-26 | US-13 AC-4 | TC-114 |  |
| FR-26 | US-13 AC-5 | TC-104 |  |
| FR-26 | US-13 AC-6 | TC-105, TC-106 |  |
| FR-27 | US-14 AC-1 | TC-107, TC-120, TC-121 |  |
| FR-27 | US-14 AC-2 | TC-108 |  |
| FR-27 | US-14 AC-3 | TC-115 |  |
| FR-28 | US-15 AC-1 | TC-122, TC-123 |  |
| FR-28 | US-15 AC-2 | TC-125 |  |
| FR-28 | US-15 AC-4 | TC-136 |  |
| FR-28 | US-15 AC-5 | TC-138 |  |
| FR-28 | — (FRD F1.11 mục Thông báo) | TC-124 | Ghi chú mẫu trống → dùng tên danh mục |
| FR-29 | US-16 AC-1 | TC-127, TC-128 |  |
| FR-29 | US-16 AC-6 | TC-137 |  |
| FR-30 | US-16 AC-2 | TC-130, TC-131, TC-135 |  |
| FR-30 | US-16 AC-3 | TC-132 |  |
| FR-30 | US-16 AC-7 | TC-140 |  |
| FR-30 | US-16 AC-9 | TC-142 |  |
| FR-31 | US-16 AC-4 | TC-149 |  |
| FR-33 | US-17 AC-1 | TC-060 | |
| FR-33 | US-17 AC-2 | TC-061, TC-062, TC-063 | Chưa sẵn sàng — nguồn danh mục |
| FR-33 | US-17 AC-3 | TC-064 | |
| FR-34 | US-17 AC-4 | TC-065, TC-066, TC-067 | |
| FR-44 | US-16 AC-10 | TC-133, TC-134 |  |
| FR-44 | US-16 AC-11 | TC-143, TC-144 |  |
| FR-32, FR-35 | — | — | `[chi tiết hoá sau]` — không viết TC |

### 2.2 Nhánh FRD, dòng lỗi SRS, thông báo → TC

| Nguồn | Mục | TC |
|---|---|---|
| FRD | F1.01 luồng chính 1–10 | TC-001, TC-002, TC-003 |
| FRD | F1.01 bước 3a | TC-009 |
| FRD | F1.01 bước 5a | TC-010 |
| FRD | F1.01 bước 6a | TC-005 |
| FRD | F1.01 bước 6b | TC-006, TC-014, TC-015 |
| FRD | F1.01 bước 6c | TC-007 |
| FRD | F1.01 bước 6d | TC-008 |
| FRD | F1.01 bước 7 (giới hạn 200) | TC-016, TC-017 |
| FRD | F1.01 bước 7a | TC-011 |
| FRD | F1.01 bước 7b | TC-012 |
| FRD | F1.01 bước 9a | TC-004 |
| FRD | F1.01 bước \*a | TC-013 |
| FRD | F1.02 luồng chính | TC-022, TC-028 |
| FRD | F1.02 bước 4 | TC-128, TC-135 |
| FRD | F1.02 bước 5 | TC-023 |
| FRD | F1.02 bước 2a | TC-026, TC-027 |
| FRD | F1.02 bước 3a | TC-024 |
| FRD | F1.02 bước 3b | TC-025 |
| FRD | F1.03 luồng A | TC-029, TC-030 |
| FRD | F1.03 luồng B | TC-031, TC-032 |
| FRD | F1.03 bước A2a | TC-033 |
| FRD | F1.03 bước A4a | TC-034 |
| FRD | F1.03 bước B3a | TC-035 |
| FRD | F1.03 bước A4b | TC-036 |
| FRD | F1.03 bước B2a | TC-037 |
| FRD | F1.04 luồng chính | TC-039 |
| FRD | F1.04 bước 3a, 5a | TC-041, TC-042 (dùng chung TC-005, TC-007, TC-009) |
| FRD | F1.04 bước 5 (không áp giới hạn 200) | TC-044 |
| FRD | F1.04 bước 5b | TC-043 |
| FRD | F1.04 bước 6a | TC-040 |
| FRD | F1.05 luồng chính | TC-046 |
| FRD | F1.05 bước 3a | TC-047 |
| FRD | F1.05 bước 4a | TC-049 |
| FRD | F1.05 bước 4b | TC-048 |
| FRD | F1.06 luồng chính | TC-051, TC-055 |
| FRD | F1.06 bước 1a | TC-052 |
| FRD | F1.06 bước 1b | TC-053 |
| FRD | F1.06 bước 3a | TC-054, TC-056 |
| FRD | F1.07 luồng chính | TC-057, TC-058 |
| FRD | F1.07 bước 3a | TC-061 |
| FRD | F1.07 bước 3b | TC-059, TC-063 |
| FRD | F1.07 bước \*a | TC-009 |
| FRD | F1.07 bước \*b | TC-008 |
| FRD | F1.08 luồng A | TC-068, TC-071 |
| FRD | F1.08 bước A2 | TC-072 |
| FRD | F1.08 bước A3 | TC-069 |
| FRD | F1.08 bước A5 | TC-070, TC-083, TC-085 |
| FRD | F1.08 bước A5a | TC-079, TC-084 |
| FRD | F1.08 bước A5b | TC-080 |
| FRD | F1.08 bước A5c | TC-081 |
| FRD | F1.08 luồng B | TC-073 |
| FRD | F1.08 bước B3a | TC-074, TC-075, TC-078 |
| FRD | F1.08 bước B4a | TC-076, TC-077 |
| FRD | F1.08 bước B5a | TC-082 |
| FRD | F1.09 luồng A | TC-086 |
| FRD | F1.09 luồng B | TC-087 |
| FRD | F1.09 luồng C | TC-088, TC-089, TC-090 |
| FRD | F1.09 bước B4a | TC-092 |
| FRD | F1.09 bước B4b | TC-093 |
| FRD | F1.09 bước C2a | TC-094 |
| FRD | F1.09 bước \*a | TC-091 |
| FRD | F1.10 luồng A | TC-095 |
| FRD | F1.10 bước A2 | TC-096, TC-118 |
| FRD | F1.10 bước A2a | TC-112 |
| FRD | F1.10 bước A5a | TC-109, TC-110, TC-111 |
| FRD | F1.10 bước A5b | TC-113 |
| FRD | F1.10 bước A6 | TC-097, TC-098, TC-099, TC-100, TC-116, TC-117 |
| FRD | F1.10 luồng B | TC-101, TC-119 |
| FRD | F1.10 bước B4b | TC-114 |
| FRD | F1.10 bước B5a | TC-104 |
| FRD | F1.10 bước B5a1, B5a2 | TC-105, TC-106 |
| FRD | F1.10 bước B6a | TC-102, TC-103 |
| FRD | F1.10 luồng C | TC-107, TC-120, TC-121 |
| FRD | F1.10 bước C3a | TC-108 |
| FRD | F1.10 bước C4a | TC-115 |
| FRD | F1.11 luồng A | TC-122, TC-123, TC-125 |
| FRD | F1.11 bước A1a, A4a | TC-136 |
| FRD | F1.11 bước A1b | TC-126 |
| FRD | F1.11 bước A2a | TC-139 |
| FRD | F1.11 bước A2b | TC-138 |
| FRD | F1.11 luồng B | TC-127, TC-128 |
| FRD | F1.11 bước B1a, B3a | TC-137 |
| FRD | F1.11 bước B1b | TC-129 |
| FRD | F1.11 luồng C | TC-130, TC-131, TC-135 |
| FRD | F1.11 bước C2a | TC-132 |
| FRD | F1.11 bước C2b | TC-133, TC-134 |
| FRD | F1.11 bước C2b3 | TC-143, TC-144 |
| FRD | F1.11 bước C2c | TC-149 |
| FRD | F1.11 bước C2d | TC-140, TC-141 |
| FRD | F1.11 bước C3a | TC-142 |
| FRD | F1.11 ngày 29–31 không có (FR-25) | TC-145, TC-146, TC-147, TC-148 |
| FRD | F1.11 mục Thông báo (ghi chú trống) | TC-124 |
| FRD | F2.01 luồng chính | TC-060, TC-061 |
| FRD | F2.01 bước 1a | TC-064 |
| FRD | F2.01 bước 4a | TC-065, TC-067 |
| FRD | F2.01 bước 5a | TC-066 |
| FRD | F2.01 bước 6a | TC-062 |
| FRD | F2.01 bước 6b | TC-063 |
| SRS dòng lỗi | 1 | TC-005, TC-109, TC-143 |
| SRS dòng lỗi | 2 | TC-006, TC-015, TC-041, TC-110 |
| SRS dòng lỗi | 3 | TC-008, TC-042, TC-111 |
| SRS dòng lỗi | 4 | TC-007 |
| SRS dòng lỗi | 5 | TC-012, TC-043, TC-049, TC-081, TC-082, TC-093, TC-094, TC-113, TC-114, TC-115, TC-142, TC-144 |
| SRS dòng lỗi | 6 | TC-054, TC-056 |
| SRS dòng lỗi | 7 | TC-079, TC-084, TC-092 |
| SRS dòng lỗi | 8 | TC-011, TC-080, TC-112 |
| SRS dòng lỗi | 9 | TC-065, TC-066 |
| SRS dòng lỗi | 10 | TC-010 |
| SRS dòng lỗi | 11 | TC-013 |
| SRS dòng lỗi | 12 | TC-136, TC-137 |
| SRS dòng lỗi | 13 | TC-136, TC-137 |
| SRS dòng lỗi | 15 | TC-074 |
| SRS dòng lỗi | 16 | TC-073 |
| SRS dòng lỗi | 17 | TC-120 |
| SRS dòng lỗi | 18 | TC-034, TC-035 |
| SRS dòng lỗi | 19 | TC-009 |
| SRS dòng lỗi | 20 | TC-138, TC-140 |
| SRS dòng lỗi | 21 | TC-089, TC-139, TC-141 |
| SRS dòng lỗi | 22 | TC-026, TC-036, TC-037 |
| SRS dòng lỗi | 14 | Không viết TC — chờ Q-01 |
| MSG | MSG-01 | TC-005, TC-109, TC-143 |
| MSG | MSG-02 | TC-006, TC-015, TC-041, TC-110 |
| MSG | MSG-03 | TC-008, TC-042, TC-111 |
| MSG | MSG-04 | TC-007 |
| MSG | MSG-05 | TC-012, TC-026, TC-027, TC-036, TC-037, TC-043, TC-049, TC-081, TC-082, TC-093, TC-094, TC-113, TC-114, TC-115, TC-142, TC-144 |
| MSG | MSG-06 | TC-054, TC-056 |
| MSG | MSG-07 | TC-079, TC-084, TC-092 |
| MSG | MSG-08 | TC-011, TC-080, TC-112 |
| MSG | MSG-10 | TC-002, TC-003, TC-004, TC-014, TC-016, TC-017, TC-018, TC-020, TC-021 |
| MSG | MSG-11 | TC-039, TC-040, TC-044, TC-045, TC-052, TC-053 |
| MSG | MSG-12 | TC-046, TC-048, TC-050 |
| MSG | MSG-13 | TC-095, TC-097, TC-098, TC-099, TC-100, TC-116, TC-118, TC-126, TC-129 |
| MSG | MSG-20 | TC-046, TC-047, TC-049 |
| MSG | MSG-21 | TC-065, TC-066, TC-067 |
| MSG | MSG-22 | TC-127, TC-131, TC-141 |
| MSG | MSG-23 | TC-123, TC-124, TC-125, TC-139 |
| MSG | MSG-24 | TC-074, TC-075, TC-077, TC-078 |
| MSG | MSG-26 | TC-107, TC-108, TC-115, TC-120 |
| MSG | MSG-27 | TC-034, TC-035 |
| MSG | MSG-28 | TC-073, TC-076, TC-082 |
| MSG | MSG-29 | TC-024 |
| NFR | NFR-02 | TC-028, TC-038 |
| NFR | NFR-03 | TC-020, TC-045, TC-050 |
| NFR | NFR-08 | TC-021 |
| NFR | NFR-10 | TC-022 |
| NFR | NFR-05 | TC-122, TC-123, TC-127, TC-136, TC-137 |
| NFR | NFR-01 | Không viết TC — SRS ghi cách kiểm "Đo với người dùng thử" |
| NFR | NFR-06 | Không viết TC — cần 2 tài khoản, chờ Q-01 |
| NFR | NFR-07 | Không viết TC — cách kiểm "Xem xét", không quan sát được trên màn hình |

## 3. Cần bổ sung

> Một chỗ để BA xem mọi chỗ thiếu. Dấu "Cần BA cấp" vẫn nằm trong TC; cấp xong → `/test-cases expense-tracking` (chế độ Bổ sung).

| TC | Mục / bước | Loại thiếu | Thiếu gì | Cấp vào đâu |
|---|---|---|---|---|
| TC-019 | Bước 1 | quy tắc, câu thông báo | Ghi chú quá 200 ký tự: app chặn không cho gõ, hay cho gõ rồi báo lỗi khi lưu (câu thông báo nào) | SRS FR-02 · FRD mục 4.1, mục 5 |
| TC-030 | Bước 2 | quy tắc | Khi đang lọc loại / danh mục, tổng thu / tổng chi là của cả tháng hay chỉ phần đã lọc | SRS FR-10 · FRD F1.03 bước A4 |
| TC-061, TC-062, TC-063 | Bước 3 | trạng thái | Nguồn danh mục (Giữ đề xuất / Tự chọn / Tạo mới) không hiện trên màn hình nào — QA xem ở đâu | FRD F2.01, mục 4.1 (hoặc công cụ cho QA) |
| TC-054, TC-055, TC-056 | Dữ liệu | con số | 1MB = 1.000.000 hay 1.048.576 byte — TC dùng 4,9MB / 5,1MB nên vẫn chạy được; cần để chọn file test sát ngưỡng | SRS FR-14 |
| TC-078 | Bước 1 | câu thông báo | Xoá danh mục chỉ có mẫu định kỳ dùng, chưa có giao dịch: hiện MSG-24 với số giao dịch = 0, hay câu khác nói rõ có mẫu định kỳ đang dùng | SRS FR-20, mục 7 MSG-24 · FRD F1.08 bước B3a |
| TC-086 | Điều kiện trước | trạng thái | Cách tạo tài khoản mới để kiểm bộ danh mục mặc định — chờ Q-01 | Q-01 |

## 4. Câu hỏi mở

| Mã | Câu hỏi | TC bị ảnh hưởng | Ai trả lời |
|---|---|---|---|
| Q-01 | Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? | Điều kiện chung; TC-086; NFR-06 và SRS dòng lỗi 14 chưa có TC | BA / PO |
| Q-23 | Môi trường test có đặt được ngày giờ hệ thống, giả lập dịch vụ AI (trả lời chậm, báo lỗi, trả danh mục chỉ định) và giả lập dịch vụ thông báo đẩy lỗi không? | TC-001, TC-003, TC-007, TC-010, TC-022, TC-025, TC-029, TC-032 (ngày); TC-060, TC-065, TC-066, TC-067 (dịch vụ AI); TC-102, TC-104, TC-106, TC-107, TC-121 và các TC F1.11 chờ / đặt ngày giờ (ngày); TC-136, TC-137 (dịch vụ thông báo đẩy) | Dev / QA |
| Q-25 | Lọc theo danh mục chọn 1 hay nhiều? Danh sách danh mục đổi theo loại Thu / Chi? | Chưa viết TC chọn nhiều danh mục cho F1.03 (US-05) | BA / PO |
| Q-27 | Bộ lọc có nút "Xoá lọc" đưa về mặc định không? | Chưa viết TC "Xoá lọc" cho F1.03 (US-05) | BA / PO |
| Q-28 | Giao dịch do định kỳ tạo có hiện dòng chữ phụ khi mở sửa không? | TC-040 — nếu "có" thì thêm kiểm dòng chữ phụ | BA / PO |
