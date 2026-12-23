---
type: frd
feature: expense-tracking
status: draft
updated: 2026-12-23
sources:
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
  - docs/expense-tracking/wireframes/expense-tracking-wireframes.md
  - docs/_product/diagrams/pfa-erd.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
---

# Expense Tracking — Functional Requirements Document

## 1. Giới thiệu

- **Phạm vi:** 11 chức năng F1.01 → F1.11 của module Expense Tracking, cộng F2.01 (Đề xuất danh mục — module AI Categorization) vì màn chọn danh mục SCR-03 nằm trong user flow của Expense Tracking (như US-17).
- **Không gồm:** F1.12 (FR-32 `[chi tiết hoá sau]`, chờ Q-16), F2.02 (FR-35 `[chi tiết hoá sau]`), F1.13 → F1.15 (Won't); bảng phần tử từng màn hình (thuộc `/wireframe`); test case (thuộc `/test-cases`); nhóm thông tin Tài khoản (chờ Q-01).
- **Nguồn:** SRS mục 3.1, 3.2, 4, 7; user story US-01 → US-17; user flow (SCR-01 → SCR-09, bảng chuyển màn); ERD; Discovery mục 7–8.
- **Màn hình:** tên nút, ô trong luồng theo [wireframe](../wireframes/expense-tracking-wireframes.md) (SCR-01, SCR-05: Flow 2; SCR-02, SCR-03: Flow 3); màn chưa có wireframe theo user flow.
- **Cách đọc luồng:** bước chính đánh số `1, 2, 3…`; rẽ nhánh gắn vào bước nơi nó tách ra (`6a`, bước con `6a1`); `*a` là nhánh có thể xảy ra ở nhiều bước. Chức năng có nhiều luồng con dùng tiền tố chữ (`A1`, `B3a`). Nhắc ở tài liệu khác: `F1.01 bước 6a`.

## 2. Danh sách chức năng

| F | Chức năng | Tác nhân | Kích hoạt | FR | US | SCR | Sơ đồ |
|---|---|---|---|---|---|---|---|
| F1.01 | Thêm giao dịch | Người dùng | Bấm "+" | FR-01 → FR-08 | US-01 | SCR-01, SCR-02 | [Activity](../diagrams/expense-tracking-activity.md#1-f101-thêm-giao-dịch) |
| F1.02 | Xem danh sách giao dịch | Người dùng | Mở tab Giao dịch | FR-09 | US-04 | SCR-01 | — |
| F1.03 | Lọc, tìm giao dịch | Người dùng | Bấm "Lọc" / gõ ô tìm | FR-10, FR-11 | US-05, US-06 | SCR-01, SCR-05 | — |
| F1.04 | Sửa giao dịch | Người dùng | Bấm vào một giao dịch | FR-12 | US-07, US-04 | SCR-01, SCR-02, SCR-03 | — |
| F1.05 | Xoá giao dịch | Người dùng | Bấm "Xoá giao dịch" ở form sửa | FR-13 | US-08 | SCR-02, SCR-01 | — |
| F1.06 | Đính kèm ảnh hoá đơn | Người dùng | Chọn thêm ảnh ở form | FR-14 | US-03 | SCR-02 | — |
| F1.07 | Chọn danh mục | Người dùng | Mở ô danh mục | FR-15, FR-16, FR-17 | US-02 | SCR-02, SCR-03, SCR-08 | — |
| F1.08 | Danh mục tự tạo | Người dùng | Tạo / sửa / xoá ở SCR-06, tạo nhanh ở SCR-03 | FR-18, FR-19, FR-20 | US-09, US-10 | SCR-03, SCR-04, SCR-06 | — |
| F1.09 | Danh mục mặc định | App, Người dùng | Tạo tài khoản / mở danh mục mặc định ở SCR-06 | FR-21, FR-22 | US-02, US-11 | SCR-04, SCR-06 | — |
| F1.10 | Giao dịch định kỳ (tạo / sửa / xoá mẫu) | Người dùng | Bấm "Tạo mới" / bấm vào một mẫu ở SCR-07 | FR-23 → FR-27 | US-12, US-13, US-14 | SCR-07, SCR-08, SCR-03 | [State](../diagrams/expense-tracking-state.md#1-lần-định-kỳ) |
| F1.11 | Ghi / nhắc giao dịch định kỳ | Hệ thống (lịch tự động), Dịch vụ thông báo đẩy, Người dùng | 8:00 ngày đến hạn | FR-25, FR-28 → FR-31 | US-15, US-16 | SCR-01, SCR-09, SCR-02 | [Activity](../diagrams/expense-tracking-activity.md#2-f111-ghi--nhắc-giao-dịch-định-kỳ-lúc-800) · [Activity](../diagrams/expense-tracking-activity.md#3-f111-xử-lý-lần-chờ-xác-nhận) · [State](../diagrams/expense-tracking-state.md#1-lần-định-kỳ) |
| F2.01 | Đề xuất danh mục *(module AI Categorization)* | Người dùng, App, Dịch vụ AI | Mở ô danh mục đang trống | FR-33, FR-34 | US-17 | SCR-03 | [Sequence](../diagrams/expense-tracking-sequence.md#1-f201-đề-xuất-danh-mục) |

## 3. Đặc tả chức năng

### 3.1 F1.01 — Thêm giao dịch

| Mục | Nội dung |
|---|---|
| Mô tả | Người dùng ghi một khoản thu hoặc chi mới ngay khi phát sinh. |
| Tác nhân | Người dùng |
| Kích hoạt | Bấm "+" trên SCR-01, hoặc [Thêm khoản khác] sau khi lưu |
| Điều kiện trước | Người dùng đã đăng nhập (BR-01, Q-01) |
| Kết quả khi thành công | 1 giao dịch mới được lưu với đủ trường ở mục 4.1, kèm nguồn danh mục; danh sách và tổng tháng ở SCR-01 tính lại |
| Bảo đảm khi thất bại | Không có giao dịch nào được tạo, kể cả dở dang; dữ liệu trên form giữ nguyên (trừ khi thoát app — `*a`) |

**Luồng chính**

1. Người dùng bấm "+" trên SCR-01.
2. App mở SCR-02 ở chế độ thêm: loại = Chi, ngày = hôm nay, các trường khác trống (FR-01, FR-02).
3. Người dùng chọn loại, nhập số tiền, chọn ngày, nhập ghi chú (tuỳ chọn) và đính kèm ảnh (tuỳ chọn — F1.06).
4. Người dùng chọn danh mục (F1.07; đề xuất AI — F2.01).
5. Người dùng bấm "Lưu".
6. App kiểm tra số tiền, ngày và danh mục (FR-03, FR-04, FR-15).
7. App kiểm tra số giao dịch đã tạo trong ngày (FR-08, BR-17) và kết nối mạng (BR-06).
8. App lưu giao dịch kèm nguồn danh mục và thời điểm tạo (FR-05, BR-04).
9. App hiện MSG-10 cùng 2 nút [Về danh sách] [Thêm khoản khác].
10. Người dùng chọn [Về danh sách]; App mở SCR-01, giao dịch mới nằm trong nhóm ngày của nó, tổng thu / chi tháng được tính lại.

**Rẽ nhánh & ngoại lệ**

- **3a. Người dùng đổi loại Thu ↔ Chi sau khi đã chọn danh mục:**
  - 3a1. App bỏ chọn danh mục (FR-16, BR-08).
  - 3a2. Tiếp bước 4.
- **5a. Người dùng bấm "Lưu" nhiều lần liên tiếp:**
  - 5a1. App chỉ xử lý lần bấm đầu tiên, bỏ qua các lần sau cho tới khi có kết quả (FR-07, BR-07).
  - 5a2. Chỉ 1 giao dịch được tạo; tiếp bước 6.
- **6a. Số tiền trống:**
  - 6a1. App hiện MSG-01 tại ô số tiền, không lưu, giữ nguyên dữ liệu.
  - 6a2. Quay về bước 3.
- **6b. Số tiền ngoài 1.000 – 10.000.000.000 đ hoặc không phải số nguyên:**
  - 6b1. App hiện MSG-02 tại ô số tiền, không lưu, giữ nguyên dữ liệu.
  - 6b2. Quay về bước 3.
- **6c. Ngày ở tương lai:**
  - 6c1. App hiện MSG-04, không lưu (BR-05).
  - 6c2. Quay về bước 3.
- **6d. Chưa chọn danh mục:**
  - 6d1. App hiện MSG-03, không lưu (BR-02).
  - 6d2. Quay về bước 4.
- **7a. Hôm nay tài khoản đã tạo 200 giao dịch (không tính giao dịch do định kỳ ghi):**
  - 7a1. App hiện MSG-08 "Bạn đã đạt giới hạn 200 giao dịch", không lưu, giữ form.
  - 7a2. Kết thúc.
- **7b. Mất mạng:**
  - 7b1. App hiện MSG-05, không lưu, giữ nguyên dữ liệu trên form (BR-06).
  - 7b2. Quay về bước 5.
- **9a. Người dùng chọn [Thêm khoản khác]:**
  - 9a1. App mở lại SCR-02 trống như bước 2.
- **\*a. Người dùng thoát app ở bất kỳ bước 2–5:**
  - \*a1. App không lưu nháp; lần sau bấm "+" mở form trống như bước 2 (SRS dòng lỗi 11).
  - \*a2. Kết thúc.

**Quy tắc:** BR-02 — danh mục bắt buộc, cùng loại · BR-04 — ghi nguồn danh mục · BR-05 — ngày không ở tương lai · BR-06 — phải có mạng mới lưu · BR-07 — bấm Lưu nhiều lần chỉ tạo 1 · BR-08 — đổi loại bỏ chọn danh mục · BR-17 — 200 giao dịch / ngày

> Sơ đồ: [expense-tracking-activity.html](../diagrams/expense-tracking-activity.html) — mục 1

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| Luồng chính | FR-01, FR-02, FR-05 | US-01 AC-1, AC-2 |
| 3a | FR-16 | US-02 AC-4 |
| 5a | FR-07 | US-01 AC-6 |
| 6a, 6b | FR-03 | US-01 AC-3 |
| 6c | FR-04 | US-01 AC-4 |
| 6d | FR-15 | US-02 AC-3 |
| 7a | FR-08 | US-01 AC-7 |
| 7b | FR-06 | US-01 AC-5 |
| 9a | FR-05 | US-01 AC-2 |
| \*a | FR-01 | US-01 AC-8 |

### 3.2 F1.02 — Xem danh sách giao dịch

| Mục | Nội dung |
|---|---|
| Mô tả | Người dùng xem các giao dịch của tháng, mới nhất lên đầu, kèm tổng thu và tổng chi. |
| Tác nhân | Người dùng |
| Kích hoạt | Mở tab Giao dịch (màn hình chính) |
| Điều kiện trước | Người dùng đã đăng nhập (Q-01) |
| Kết quả khi thành công | SCR-01 hiện giao dịch của tháng đang xem (mặc định tháng hiện tại), nhóm theo ngày, kèm tổng thu / chi |
| Bảo đảm khi thất bại | Không hiện dữ liệu cũ hay sai; người dùng thử lại được |

**Luồng chính**

1. Người dùng mở tab Giao dịch (SCR-01).
2. App lấy giao dịch của tháng đang xem — mặc định tháng hiện tại.
3. App hiện giao dịch mới nhất lên đầu, nhóm theo ngày; đầu danh sách là tổng thu và tổng chi của tháng; số tiền dạng `1.000.000 đ` (FR-09, NFR-02, NFR-10).
4. Nếu có lần định kỳ đang "Chờ xác nhận", App hiện dải "Có n khoản chờ xác nhận" (FR-31; xem F1.11 luồng C).
5. Người dùng bấm vào một giao dịch → F1.04.

**Rẽ nhánh & ngoại lệ**

- **2a. Mất mạng (BA chốt 2026-12-20):**
  - 2a1. App hiện MSG-05 kèm nút "Thử lại", không hiện dữ liệu cũ.
  - 2a2. Người dùng bấm "Thử lại" → quay về bước 2.
- **3a. Tài khoản chưa có giao dịch nào (BA chốt 2026-12-20):**
  - 3a1. App hiện MSG-29 ở màn trống; tổng thu, tổng chi = 0 đ.
  - 3a2. Kết thúc.
- **3b. Tháng đang xem chưa có giao dịch nhưng tài khoản đã có giao dịch ở tháng khác (FR-09; BA chốt 2026-12-21, Q-21):**
  - 3b1. App hiện danh sách trống, tổng thu, tổng chi = 0 đ, không hiện thông báo (không dùng MSG-29).
  - 3b2. Người dùng vẫn chuyển tháng (chuyển ở đâu: Q-24) hoặc bấm "+" như bình thường.

**Quy tắc:** BR-06 — phải có mạng (áp cho cả xem — BA chốt 2026-12-20)

**Sơ đồ:** —

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| Luồng chính | FR-09 | US-04 AC-1 |
| Bước 4 | FR-31 | US-16 AC-1 |
| Bước 5 | FR-12 | US-04 AC-2 |
| 2a | FR-09 (BR-06, SRS dòng lỗi 22) | US-04 AC-4 |
| 3a | FR-09 | US-04 AC-3 |
| 3b | FR-09 | US-04 AC-5 |

### 3.3 F1.03 — Lọc, tìm giao dịch

| Mục | Nội dung |
|---|---|
| Mô tả | Người dùng lọc giao dịch theo tháng / loại / danh mục, hoặc tìm theo ghi chú. |
| Tác nhân | Người dùng |
| Kích hoạt | A: bấm "Lọc" trên SCR-01 · B: gõ từ khoá vào ô tìm trên SCR-01 |
| Điều kiện trước | Đang ở SCR-01 |
| Kết quả khi thành công | SCR-01 chỉ hiện giao dịch khớp điều kiện, mới nhất lên đầu, nhóm theo ngày |
| Bảo đảm khi thất bại | Danh sách và bộ lọc đang áp dụng không đổi |

**Luồng chính — A. Lọc**

1. Người dùng bấm "Lọc" trên SCR-01.
2. App mở SCR-05 với bộ lọc đang áp dụng (mặc định: tháng hiện tại, cả Thu và Chi, mọi danh mục).
3. Người dùng chọn tháng, loại, danh mục (chọn 1 hay nhiều danh mục: Q-25) rồi bấm "Áp dụng". Có nút "Xoá lọc" đưa về mặc định hay không: Q-27.
4. App hiện ở SCR-01 các giao dịch khớp mọi điều kiện; tổng thu / chi tính theo tháng đã chọn (FR-10, NFR-02).

**Luồng chính — B. Tìm theo ghi chú**

1. Người dùng gõ từ khoá vào ô tìm trên SCR-01.
2. App tìm trong ghi chú của giao dịch ở **mọi tháng**: khớp một phần, không phân biệt hoa thường, gõ có dấu hay không dấu đều khớp; nếu đang lọc theo loại / danh mục thì giữ các điều kiện đó (FR-11; BA chốt 2026-12-20).
3. App hiện kết quả, mới nhất lên đầu, nhóm theo ngày (NFR-02).

**Rẽ nhánh & ngoại lệ**

- **A2a. Người dùng bấm "Đóng" ở SCR-05 mà không áp dụng:**
  - A2a1. App giữ bộ lọc cũ, quay về SCR-01.
- **A4a, B3a. Không có giao dịch nào khớp:**
  - App hiện MSG-27 ở màn trống (FR-10, FR-11).
- **A4b, B2a. Mất mạng (BA chốt 2026-12-20):**
  - App hiện MSG-05 kèm nút "Thử lại"; bấm "Thử lại" → quay về A4 / B2.

**Quy tắc:** BR-06 — phải có mạng (BA chốt 2026-12-20)

**Sơ đồ:** —

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| A. Lọc | FR-10 | US-05 AC-1 |
| B. Tìm | FR-11 | US-06 AC-1, AC-4 |
| A4a, B3a | FR-10, FR-11 | US-05 AC-2, US-06 AC-2 |
| A4b, B2a | FR-10, FR-11 (BR-06, SRS dòng lỗi 22) | US-05 AC-3, US-06 AC-3 |

### 3.4 F1.04 — Sửa giao dịch

| Mục | Nội dung |
|---|---|
| Mô tả | Người dùng sửa một giao dịch đã ghi. |
| Tác nhân | Người dùng |
| Kích hoạt | Bấm vào một giao dịch trên SCR-01 |
| Điều kiện trước | Giao dịch tồn tại |
| Kết quả khi thành công | Giao dịch được cập nhật, ghi thời điểm sửa; hiện MSG-11; tổng tháng tính lại |
| Bảo đảm khi thất bại | Giao dịch giữ nguyên như trước khi sửa; dữ liệu trên form giữ nguyên |

**Luồng chính**

1. Người dùng bấm vào một giao dịch trên SCR-01.
2. App mở SCR-02 ở chế độ sửa, điền sẵn dữ liệu, có thêm nút "Xoá giao dịch" (F1.05). Giao dịch do định kỳ tạo có hiện dòng chữ phụ báo nguồn hay không: Q-28.
3. Người dùng sửa loại, số tiền, ngày, danh mục, ghi chú hoặc ảnh (F1.06, F1.07).
4. Người dùng bấm "Lưu".
5. App kiểm tra như F1.01 bước 6 và kết nối mạng (FR-12, BR-06). Giới hạn 200 giao dịch / ngày không áp dụng vì không tạo giao dịch mới.
6. App lưu thay đổi và thời điểm sửa.
7. App hiện MSG-11 và mở SCR-01.

**Rẽ nhánh & ngoại lệ**

- **3a. Đổi loại Thu ↔ Chi sau khi đã chọn danh mục:** như F1.01 bước 3a.
- **5a. Dữ liệu không hợp lệ:** như F1.01 bước 6a – 6d (MSG-01, MSG-02, MSG-04, MSG-03); quay về bước 3.
- **5b. Mất mạng:**
  - 5b1. App hiện MSG-05, giao dịch không đổi, dữ liệu trên form giữ nguyên.
  - 5b2. Quay về bước 4.
- **6a. Giao dịch do định kỳ tạo ra:**
  - 6a1. Chỉ giao dịch đó thay đổi; mẫu định kỳ và các lần sau giữ nguyên (BR-19).

**Quy tắc:** BR-05, BR-06, BR-08 (như F1.01) · BR-19 — sửa giao dịch do định kỳ tạo không đổi mẫu

**Sơ đồ:** —

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| Luồng chính | FR-12 | US-07 AC-1, US-04 AC-2 |
| Bước 5 (không áp giới hạn 200) | FR-12 | US-07 AC-4 |
| 3a, 5a, 5b | FR-12 (FR-03, FR-04, FR-06, FR-15, FR-16) | US-07 AC-3 |
| 6a | FR-12 | US-07 AC-2 |

### 3.5 F1.05 — Xoá giao dịch

| Mục | Nội dung |
|---|---|
| Mô tả | Người dùng xoá hẳn một giao dịch ghi nhầm, có hỏi xác nhận. |
| Tác nhân | Người dùng |
| Kích hoạt | Bấm "Xoá giao dịch" ở SCR-02 chế độ sửa |
| Điều kiện trước | Đang mở một giao dịch ở chế độ sửa (F1.04 bước 2) |
| Kết quả khi thành công | Giao dịch bị xoá hẳn (không có thùng rác); hiện MSG-12; tổng tháng tính lại |
| Bảo đảm khi thất bại | Giao dịch còn nguyên |

**Luồng chính**

1. Người dùng bấm "Xoá giao dịch" ở SCR-02.
2. App hiện hộp MSG-20 với [Huỷ] [Xoá].
3. Người dùng chọn [Xoá].
4. App kiểm tra kết nối mạng rồi xoá hẳn giao dịch (FR-13, BR-09).
5. App hiện MSG-12, mở SCR-01, tổng tháng được tính lại.

**Rẽ nhánh & ngoại lệ**

- **3a. Người dùng chọn [Huỷ]:**
  - 3a1. App đóng hộp, giữ giao dịch, người dùng ở lại SCR-02.
- **4a. Mất mạng:**
  - 4a1. App hiện MSG-05, không xoá; người dùng ở lại SCR-02 (BR-06).
- **4b. Giao dịch do định kỳ tạo ra:**
  - 4b1. Chỉ giao dịch đó bị xoá; mẫu định kỳ và các lần sau giữ nguyên (BR-19).

**Quy tắc:** BR-06 · BR-09 — xoá hẳn, luôn hỏi xác nhận · BR-19

**Sơ đồ:** —

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| Luồng chính | FR-13 | US-08 AC-1 |
| 3a | FR-13 | US-08 AC-2 |
| 4a | FR-13 | US-08 AC-4 |
| 4b | FR-13 | US-08 AC-3 |

### 3.6 F1.06 — Đính kèm ảnh hoá đơn

| Mục | Nội dung |
|---|---|
| Mô tả | Người dùng đính kèm, thay hoặc gỡ 1 ảnh hoá đơn của giao dịch. |
| Tác nhân | Người dùng |
| Kích hoạt | Chọn thêm ảnh ở SCR-02 (chế độ thêm hoặc sửa) |
| Điều kiện trước | Đang ở SCR-02 |
| Kết quả khi thành công | Ảnh được gắn vào form; lưu cùng giao dịch khi bấm "Lưu" (F1.01 bước 8, F1.04 bước 6) |
| Bảo đảm khi thất bại | Ảnh cũ (nếu có) giữ nguyên |

**Luồng chính**

1. Người dùng chọn thêm ảnh ở SCR-02.
2. Người dùng chọn 1 ảnh.
3. App kiểm tra ảnh là JPG hoặc PNG và không quá 5MB (FR-14).
4. App gắn ảnh vào form. Ảnh chỉ được lưu, không gửi cho dịch vụ AI (NFR-07).

**Rẽ nhánh & ngoại lệ**

- **1a. Giao dịch đã có ảnh, người dùng bấm "Đổi ảnh" và chọn ảnh khác (BA chốt 2026-12-20):**
  - 1a1. Như bước 2–3; ảnh mới thay ảnh cũ ở bước 4.
- **1b. Người dùng bấm "Gỡ ảnh" (BA chốt 2026-12-20):**
  - 1b1. App bỏ ảnh khỏi form; sau khi lưu, giao dịch không còn ảnh.
- **3a. Ảnh sai định dạng hoặc quá 5MB:**
  - 3a1. App hiện MSG-06, không đính kèm.
  - 3a2. Quay về bước 1.

**Quy tắc:** mỗi giao dịch tối đa 1 ảnh (FR-14)

**Sơ đồ:** —

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| Luồng chính | FR-14 | US-03 AC-1 |
| 1a, 1b | FR-14 | US-03 AC-2 |
| 3a | FR-14 | US-03 AC-3 |

### 3.7 F1.07 — Chọn danh mục

| Mục | Nội dung |
|---|---|
| Mô tả | Người dùng chọn danh mục cùng loại cho giao dịch hoặc mẫu định kỳ. |
| Tác nhân | Người dùng |
| Kích hoạt | Mở ô danh mục ở SCR-02 hoặc SCR-08 |
| Điều kiện trước | Form đã có loại Thu / Chi |
| Kết quả khi thành công | Ô danh mục hiện danh mục đã chọn; nguồn danh mục được ghi nhận khi lưu (BR-04) |
| Bảo đảm khi thất bại | Ô danh mục giữ giá trị trước đó |

**Luồng chính**

1. Người dùng mở ô danh mục ở SCR-02 (hoặc SCR-08).
2. App mở SCR-03: đề xuất AI ở đầu khi ô đang trống (F2.01), các danh mục cùng loại **đang hiện** (danh mục mặc định đã ẩn không có), và "+ Tạo danh mục mới" (FR-17, FR-22).
3. Người dùng chọn một danh mục có sẵn.
4. App đóng SCR-03; ô danh mục hiện danh mục đã chọn; nguồn danh mục = "Tự chọn".

**Rẽ nhánh & ngoại lệ**

- **3a. Người dùng giữ đề xuất AI:** xem F2.01 bước 6; nguồn danh mục = "Giữ đề xuất".
- **3b. Người dùng chọn "+ Tạo danh mục mới":**
  - 3b1. App mở SCR-04 → F1.08 luồng A.
  - 3b2. Lưu xong, App quay về form, danh mục mới được chọn luôn; nguồn danh mục = "Tạo mới".
- **\*a. Ở form, người dùng đổi loại Thu ↔ Chi sau khi đã chọn danh mục:** App bỏ chọn danh mục (FR-16, BR-08).
- **\*b. Bấm "Lưu" khi chưa chọn danh mục:** xem F1.01 bước 6d (MSG-03).

**Quy tắc:** BR-02 — danh mục bắt buộc, cùng loại · BR-04 — nguồn danh mục · BR-08 · BR-15 — danh mục ẩn không hiện khi chọn mới

**Sơ đồ:** —

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| Luồng chính | FR-17 | US-02 AC-1, AC-2 |
| 3a | FR-17, FR-33 | US-17 AC-2 |
| 3b | FR-17, FR-18 | US-09 AC-2 |
| \*a | FR-16 | US-02 AC-4 |
| \*b | FR-15 | US-02 AC-3 |

### 3.8 F1.08 — Danh mục tự tạo

| Mục | Nội dung |
|---|---|
| Mô tả | Người dùng tạo, sửa (tên, biểu tượng) và xoá danh mục riêng của mình. |
| Tác nhân | Người dùng |
| Kích hoạt | A: bấm tạo mới / bấm vào danh mục tự tạo ở SCR-06, hoặc "+ Tạo danh mục mới" ở SCR-03 · B: chọn xoá danh mục tự tạo ở SCR-06 |
| Điều kiện trước | — |
| Kết quả khi thành công | A: danh mục được lưu, hiện trong danh sách của loại đó · B: danh mục bị xoá, mọi giao dịch / mẫu định kỳ đang dùng đã chuyển sang danh mục khác |
| Bảo đảm khi thất bại | Không có danh mục nào được tạo / sửa / xoá dở; không giao dịch nào mất danh mục |

**Luồng chính — A. Tạo / sửa**

1. Người dùng bấm tạo mới ở SCR-06, chọn "+ Tạo danh mục mới" ở SCR-03, hoặc bấm vào một danh mục tự tạo ở SCR-06.
2. App mở SCR-04. Tạo mới: loại theo form đang mở (khi đi từ SCR-03) hoặc người dùng chọn (khi đi từ SCR-06). Sửa: điền sẵn; **loại không đổi được** (BA chốt 2026-12-20).
3. Người dùng nhập tên và chọn biểu tượng trong bộ biểu tượng có sẵn; không chọn thì dùng biểu tượng chung (BA chốt 2026-12-20).
4. Người dùng bấm "Lưu".
5. App kiểm tra: tên 2–30 ký tự, không trùng tên danh mục cùng loại (FR-18); khi tạo mới: tài khoản chưa có 50 danh mục tự tạo (FR-19); có mạng (BR-06).
6. App lưu danh mục. Đi từ SCR-06 → quay về SCR-06. Đi từ SCR-03 → quay về form, danh mục mới được chọn luôn. Tên / biểu tượng mới hiện ở mọi giao dịch và mẫu đang dùng danh mục.

Cách so trùng tên: không phân biệt chữ hoa / thường, bỏ khoảng trắng đầu và cuối, **có** phân biệt dấu — "Cà phê" trùng "cà phê ", "Ca phe" không trùng (BA chốt 2026-12-20).

**Luồng chính — B. Xoá**

1. Người dùng chọn xoá một danh mục tự tạo ở SCR-06.
2. App kiểm tra danh mục có giao dịch hoặc mẫu định kỳ nào đang dùng không.
3. Chưa được dùng: App hiện hộp MSG-28 với [Huỷ] [Xoá].
4. Người dùng chọn [Xoá].
5. App kiểm tra kết nối mạng, xoá danh mục và cập nhật SCR-06 (FR-20).

**Rẽ nhánh & ngoại lệ**

- **A5a. Tên dưới 2 hoặc trên 30 ký tự, hoặc trùng tên cùng loại:**
  - A5a1. App hiện MSG-07, không lưu.
  - A5a2. Quay về bước A3.
- **A5b. Tạo mới khi đã có 50 danh mục tự tạo:**
  - A5b1. App hiện MSG-08 "Bạn đã đạt giới hạn 50 danh mục", không tạo.
  - A5b2. Kết thúc.
- **A5c. Mất mạng:**
  - A5c1. App hiện MSG-05, không lưu, giữ dữ liệu vừa nhập (BR-06).
  - A5c2. Quay về bước A4.
- **B3a. Danh mục đang được dùng:**
  - B3a1. App hiện MSG-24 với số giao dịch đang dùng và ô chọn danh mục thay thế cùng loại, mặc định "Khác".
  - B3a2. Người dùng chọn danh mục thay thế và xác nhận.
  - B3a3. App chuyển mọi giao dịch và mẫu định kỳ sang danh mục đã chọn rồi xoá danh mục (BR-16); tiếp bước B5.
- **B4a. Người dùng chọn [Huỷ] ở MSG-28 hoặc MSG-24:**
  - B4a1. App đóng hộp, không xoá, không chuyển.
- **B5a. Mất mạng:**
  - B5a1. App hiện MSG-05; danh mục và các giao dịch không thay đổi (BR-06).

**Quy tắc:** BR-06 · BR-16 — xoá danh mục đang dùng phải chuyển giao dịch và mẫu sang danh mục khác · BR-17 — 50 danh mục tự tạo

**Sơ đồ:** —

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| A. Tạo / sửa | FR-17, FR-18 | US-09 AC-1, AC-2, AC-6 |
| A5a | FR-18 | US-09 AC-3 |
| A5b | FR-19 | US-09 AC-4 |
| A5c | FR-18 | US-09 AC-5 |
| B. Xoá (chưa dùng) | FR-20 | US-10 AC-1 |
| B3a | FR-20 | US-10 AC-2 |
| B4a | FR-20 | US-10 AC-3 |
| B5a | FR-20 | US-10 AC-4 |

### 3.9 F1.09 — Danh mục mặc định

| Mục | Nội dung |
|---|---|
| Mô tả | Mỗi tài khoản có sẵn bộ danh mục mặc định; người dùng đổi tên, đổi biểu tượng, ẩn / hiện lại, không xoá được. |
| Tác nhân | App (tạo sẵn), Người dùng |
| Kích hoạt | A: tài khoản được tạo (Q-01) · B: bấm vào một danh mục mặc định ở SCR-06 · C: ẩn / hiện một danh mục mặc định ở SCR-06 |
| Điều kiện trước | — |
| Kết quả khi thành công | A: tài khoản có 10 danh mục Chi và 5 danh mục Thu · B: tên / biểu tượng mới hiện ở mọi nơi · C: danh mục ẩn không còn trong danh sách chọn cho giao dịch / mẫu mới |
| Bảo đảm khi thất bại | Danh mục không thay đổi |

**Luồng chính — A. Tạo sẵn**

1. Khi tài khoản được tạo (Q-01), App tạo cho riêng tài khoản đó bộ danh mục mặc định (FR-21, DEC-09):
   - Chi (10): Ăn uống, Di chuyển, Mua sắm, Hoá đơn & tiện ích, Nhà ở, Sức khoẻ, Giáo dục, Giải trí, Gia đình & quà tặng, Khác.
   - Thu (5): Lương, Thưởng, Kinh doanh, Được tặng, Khác.

**Luồng chính — B. Đổi tên / biểu tượng**

1. Người dùng bấm vào một danh mục mặc định ở SCR-06.
2. App mở SCR-04, chỉ cho đổi tên và biểu tượng; không có xoá, không đổi loại (BR-15).
3. Người dùng sửa rồi bấm "Lưu".
4. App kiểm tra tên như F1.08 bước A5 (FR-22; BA chốt 2026-12-20) và kết nối mạng.
5. App lưu; tên / biểu tượng mới hiện ở SCR-06 và ở mọi giao dịch, mẫu đang dùng.

**Luồng chính — C. Ẩn / hiện**

1. Người dùng ẩn (hoặc hiện lại) một danh mục mặc định ở SCR-06.
2. App kiểm tra kết nối mạng và lưu trạng thái hiển thị.
3. Danh mục ẩn không hiện ở SCR-03 khi chọn cho giao dịch / mẫu mới; vẫn hiện ở giao dịch và mẫu đã có; mẫu đang dùng vẫn ghi / nhắc bình thường (FR-22; SRS dòng lỗi 21).

**Rẽ nhánh & ngoại lệ**

- **B4a. Tên không hợp lệ:** như F1.08 bước A5a (MSG-07).
- **B4b, C2a. Mất mạng:** App hiện MSG-05; danh mục không thay đổi (BR-06).
- **\*a. Người dùng tìm cách xoá danh mục mặc định:** không có lựa chọn xoá (BR-15).

**Quy tắc:** BR-06 · BR-15 — danh mục mặc định chỉ đổi tên / biểu tượng / ẩn, không xoá

**Sơ đồ:** —

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| A. Tạo sẵn | FR-21 | US-02 AC-1 |
| B. Đổi tên / biểu tượng | FR-22 | US-11 AC-1 |
| C. Ẩn / hiện | FR-22 | US-11 AC-2 |
| B4a | FR-22 | US-11 AC-4 |
| B4b, C2a | FR-22 | US-11 AC-5 |
| \*a | FR-22 | US-11 AC-3 |

### 3.10 F1.10 — Giao dịch định kỳ (tạo / sửa / xoá mẫu)

| Mục | Nội dung |
|---|---|
| Mô tả | Người dùng khai báo khoản lặp lại một lần (mẫu định kỳ), sửa hoặc xoá mẫu. |
| Tác nhân | Người dùng |
| Kích hoạt | A: bấm "Tạo mới" ở SCR-07 · B: bấm vào một mẫu ở SCR-07 · C: bấm "Xoá mẫu" ở SCR-08 |
| Điều kiện trước | — |
| Kết quả khi thành công | A: mẫu được lưu, có ngày đến hạn tiếp theo · B: mẫu / lần được cập nhật theo lựa chọn BR-13 · C: mẫu bị xoá, giao dịch đã ghi còn nguyên |
| Bảo đảm khi thất bại | Mẫu và các lần đã ghi không thay đổi |

**Luồng chính — A. Tạo mẫu**

1. Người dùng bấm "Tạo mới" ở SCR-07.
2. App kiểm tra tài khoản chưa có 20 mẫu (FR-24), mở SCR-08: loại = Chi, ngày bắt đầu = hôm nay, chế độ = Nhắc xác nhận (FR-23, DEC-05).
3. Người dùng nhập loại, số tiền, danh mục (F1.07 / F2.01), ghi chú, chu kỳ, ngày bắt đầu và chế độ Tự động / Nhắc xác nhận.
4. Người dùng bấm "Lưu".
5. App kiểm tra số tiền và danh mục như F1.01 bước 6 — không kiểm ngày tương lai — và kết nối mạng.
6. App lưu mẫu và tính ngày đến hạn đầu tiên: là ngày bắt đầu nếu ngày đó là hôm nay hoặc ở tương lai; nếu ngày bắt đầu ở quá khứ thì là kỳ kế tiếp sau hôm nay (kỳ rơi đúng hôm nay không tính; BA chốt 2026-12-21), không ghi bù các kỳ đã qua (FR-23; BA chốt 2026-12-20). Mẫu bắt đầu hôm nay nhưng tạo sau 8:00: lần hôm nay xử lý ngay lúc lưu — xem F1.11 nhánh A1b, B1b (BA chốt 2026-12-21, Q-22).
7. App hiện MSG-13 và mở SCR-07, mẫu mới có ngày đến hạn tiếp theo.

Chu kỳ chỉ có kiểu **mỗi 1** ngày / tuần / tháng / năm; không có ngày kết thúc — mẫu chạy tới khi xoá. Tuần: lặp đúng thứ của ngày bắt đầu. Tháng: lặp đúng ngày trong tháng (ngày 29–31 không có thì lấy ngày cuối tháng — FR-25). Năm: lặp đúng ngày và tháng (29/02 năm không nhuận → 28/02). Mẫu không có ảnh (BA chốt 2026-12-20).

**Luồng chính — B. Sửa mẫu**

1. Người dùng bấm vào một mẫu ở SCR-07.
2. App mở SCR-08 ở chế độ sửa, điền sẵn, có nút "Xoá mẫu".
3. Người dùng sửa rồi bấm "Lưu".
4. App kiểm tra như bước A5.
5. App hỏi "Chỉ lần này / Lần này và các lần sau" (FR-26, BR-13).
6. Người dùng chọn "Lần này và các lần sau"; App cập nhật mẫu, lần này và mọi lần sau dùng thông tin mới.
7. App mở SCR-07.

"Lần này" = lần đến hạn gần nhất chưa ghi; nếu đang có một lần "Chờ xác nhận" thì là lần đó (FR-26). Các lần đã ghi và giao dịch đã tạo không bao giờ đổi (BR-13).

**Luồng chính — C. Xoá mẫu**

1. Người dùng bấm "Xoá mẫu" ở SCR-08.
2. App hiện hộp MSG-26 với [Huỷ] [Xoá].
3. Người dùng chọn [Xoá].
4. App kiểm tra kết nối mạng, xoá mẫu; giữ nguyên các giao dịch đã ghi; lần đang "Chờ xác nhận" chuyển sang "Đã huỷ" và biến khỏi SCR-09; không còn lần nào sau đó (FR-27, BR-18; trạng thái "Đã huỷ": BA chốt 2026-12-20).
5. App mở SCR-07.

**Rẽ nhánh & ngoại lệ**

- **A2a. Đã có 20 mẫu:**
  - A2a1. App hiện MSG-08 "Bạn đã đạt giới hạn 20 giao dịch định kỳ", không mở SCR-08; người dùng ở lại SCR-07.
- **A5a, B4a. Dữ liệu không hợp lệ:** App hiện MSG-01 / MSG-02 / MSG-03 như F1.01 bước 6a, 6b, 6d; không lưu; quay về bước A3 / B3.
- **A5b, B4b. Mất mạng:** App hiện MSG-05, không lưu, giữ dữ liệu trên form (BR-06); quay về bước A4 / B3.
- **B5a. Thay đổi có chu kỳ, chế độ hoặc ngày bắt đầu (FR-26, BR-13; BA chốt 2026-12-21, Q-20):**
  - B5a1. App không hỏi "Chỉ lần này / Lần này và các lần sau"; cập nhật mẫu, mọi thay đổi (kể cả số tiền, danh mục sửa cùng lúc) áp dụng cho các lần chưa đến hạn.
  - B5a2. Lần đang "Chờ xác nhận" (nếu có) giữ nguyên ngày đến hạn và thông tin, vẫn chờ người dùng xử lý — kể cả khi đổi sang Tự động.
  - B5a3. App tính lại lần đến hạn tiếp theo từ ngày bắt đầu theo chu kỳ mới: ngày bắt đầu nếu ở tương lai, nếu không thì kỳ kế tiếp sau hôm nay; không ghi bù; trùng ngày lần đã ghi / đang chờ thì lấy kỳ sau.
  - B5a4. Tiếp bước B7.
- **B6a. Người dùng chọn "Chỉ lần này":**
  - B6a1. App lưu thông tin mới làm thông tin riêng của lần này; mẫu và các lần sau giữ nguyên.
  - B6a2. Tiếp bước B7.
- **C3a. Người dùng chọn [Huỷ]:**
  - C3a1. App đóng hộp, mẫu giữ nguyên, người dùng ở lại SCR-08.
- **C4a. Mất mạng:**
  - C4a1. App hiện MSG-05, không xoá (BR-06).

**Quy tắc:** BR-06 · BR-10 — chu kỳ, chế độ · BR-12 — ngày 29–31 · BR-13 — sửa chỉ lần này / các lần sau, không sửa lần đã ghi · BR-17 — 20 mẫu · BR-18 — xoá mẫu giữ giao dịch đã ghi, huỷ lần đang chờ

> Sơ đồ: [expense-tracking-state.html](../diagrams/expense-tracking-state.html) — mục 1

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| A. Tạo mẫu | FR-23 | US-12 AC-1, AC-2, AC-5 |
| A2a | FR-24 | US-12 AC-3 |
| A5a, A5b | FR-23 | US-12 AC-2, AC-4 |
| B. Sửa mẫu ("Lần này và các lần sau") | FR-26 | US-13 AC-2, AC-3 |
| B6a | FR-26 | US-13 AC-1 |
| B4b | FR-26 | US-13 AC-4 |
| B5a | FR-26 | US-13 AC-5, AC-6 |
| C. Xoá mẫu | FR-27 | US-14 AC-1 |
| C3a | FR-27 | US-14 AC-2 |
| C4a | FR-27 | US-14 AC-3 |

### 3.11 F1.11 — Ghi / nhắc giao dịch định kỳ

| Mục | Nội dung |
|---|---|
| Mô tả | Đến ngày đến hạn, hệ thống tự ghi (chế độ Tự động) hoặc nhắc người dùng xác nhận (chế độ Nhắc xác nhận). |
| Tác nhân | Hệ thống (lịch tự động), Dịch vụ thông báo đẩy, Người dùng |
| Kích hoạt | A, B: 8:00 sáng ngày đến hạn (hoặc lúc lưu mẫu bắt đầu hôm nay, tạo sau 8:00 — A1b, B1b) · C: người dùng bấm thông báo MSG-22 hoặc dải "Có n khoản chờ xác nhận" |
| Điều kiện trước | Có mẫu định kỳ với lần đến hạn hôm nay |
| Kết quả khi thành công | A: giao dịch được ghi, lần "Đã ghi", đã gửi MSG-23 · B: lần "Chờ xác nhận", đã gửi MSG-22 · C: lần "Đã ghi" (có giao dịch) hoặc "Bỏ qua" |
| Bảo đảm khi thất bại | Không lần nào bị mất: Tự động vẫn ghi đúng ngày đến hạn; Nhắc xác nhận vẫn ở "Chờ xác nhận" |

Chỗ `{tên}` trong MSG-22 / MSG-23 là ghi chú của mẫu (hoặc của lần, nếu sửa "Chỉ lần này"); ghi chú trống thì là tên danh mục (BA chốt 2026-12-20). Ngày đến hạn tính theo F1.10 (FR-25, BR-12).

**Luồng chính — A. Chế độ Tự động**

1. 8:00 ngày đến hạn, Hệ thống (lịch tự động) lấy các lần đến hạn hôm nay của mẫu chế độ Tự động.
2. Hệ thống tạo giao dịch theo thông tin của lần (thông tin riêng nếu có, không thì theo mẫu), ngày = ngày đến hạn; giao dịch này không tính vào giới hạn 200 / ngày (FR-28, FR-08).
3. Hệ thống chuyển lần sang "Đã ghi" và tính lần đến hạn tiếp theo.
4. Dịch vụ thông báo đẩy gửi MSG-23 tới điện thoại người dùng, trong khoảng 8:00–8:15 (FR-28, BR-11, NFR-05).
5. Người dùng bấm thông báo; App mở SCR-01, thấy giao dịch vừa ghi.

**Luồng chính — B. Chế độ Nhắc xác nhận**

1. 8:00 ngày đến hạn, Hệ thống (lịch tự động) lấy các lần đến hạn hôm nay của mẫu chế độ Nhắc xác nhận.
2. Hệ thống chuyển lần sang "Chờ xác nhận" và tính lần đến hạn tiếp theo (FR-29).
3. Dịch vụ thông báo đẩy gửi MSG-22 kèm [Bỏ qua] [Ghi nhận], trong khoảng 8:00–8:15 (BR-11, NFR-05).
4. App hiện dải "Có n khoản chờ xác nhận" trên SCR-01 (FR-31).
5. Người dùng bấm thông báo hoặc dải; App mở SCR-09 → luồng C.

**Luồng chính — C. Xử lý lần đang chờ**

1. App hiện ở SCR-09 các lần "Chờ xác nhận": tên, số tiền, ngày đến hạn, [Ghi nhận] [Bỏ qua], và cách sửa trước khi ghi (C2b).
2. Người dùng bấm [Ghi nhận] ở SCR-09 (hoặc trên thông báo MSG-22).
3. App kiểm tra kết nối mạng rồi tạo giao dịch theo thông tin của lần, ngày = ngày đến hạn, kể cả khi ghi muộn; không tính vào giới hạn 200 / ngày (FR-30, BR-14).
4. App chuyển lần sang "Đã ghi"; dòng biến khỏi SCR-09, dải trên SCR-01 giảm số đếm.

**Rẽ nhánh & ngoại lệ**

- **A1a, B1a. Lúc 8:00 máy người dùng tắt hoặc mất mạng:** Hệ thống vẫn ghi (A) / vẫn chuyển "Chờ xác nhận" (B); người dùng thấy kết quả khi mở app (SRS dòng lỗi 12).
- **A1b, B1b. Mẫu có ngày bắt đầu là hôm nay nhưng tạo sau 8:00 (FR-23, FR-28, FR-29; BA chốt 2026-12-21, Q-22):**
  - A1b1. Chế độ Tự động: ngay lúc lưu mẫu, App ghi giao dịch của lần hôm nay như bước A2–A3; không gửi MSG-23 (người dùng đã thấy MSG-13).
  - B1b1. Chế độ Nhắc xác nhận: ngay lúc lưu mẫu, App chuyển lần hôm nay sang "Chờ xác nhận" như bước B2, hiện ở SCR-09 và dải trên SCR-01; không gửi MSG-22.
  - A1b2, B1b2. Các lần sau chạy lúc 8:00 như luồng chính.
- **A2a. Mẫu dùng danh mục mặc định đã bị ẩn:** vẫn ghi với danh mục đó (dòng lỗi 21).
- **A2b. Hôm nay người dùng đã tạo 200 giao dịch:** vẫn ghi (dòng lỗi 20).
- **A4a, B3a. Dịch vụ thông báo đẩy lỗi:** không gửi được thông báo; giao dịch / lần chờ vẫn có, người dùng thấy khi mở app (dòng lỗi 13).
- **C2a. Người dùng bấm [Bỏ qua]:**
  - C2a1. App không tạo giao dịch, chuyển lần sang "Bỏ qua"; dòng biến khỏi SCR-09.
- **C2b. Người dùng chọn sửa trước khi ghi (BA chốt 2026-12-20):**
  - C2b1. App mở SCR-02 điền sẵn thông tin của lần; ngày = ngày đến hạn, không đổi được (BR-14).
  - C2b2. Người dùng sửa loại, số tiền, danh mục hoặc ghi chú rồi bấm "Lưu".
  - C2b3. App kiểm tra như F1.01 bước 6 (không áp giới hạn 200 / ngày) và kết nối mạng.
  - C2b4. Tiếp bước C3 với thông tin đã sửa; xong quay về SCR-09.
- **C2c. Người dùng chưa xử lý:** lần ở "Chờ xác nhận" mãi, kể cả khi lần đến hạn tiếp theo đã tới; không tự huỷ (FR-31, BR-14).
- **C2d. Người dùng chọn [Ghi nhận] với danh mục đã ẩn hoặc khi đã có 200 giao dịch hôm nay:** vẫn tạo giao dịch (dòng lỗi 20, 21).
- **C3a. Mất mạng (BA chốt 2026-12-20):**
  - C3a1. App hiện MSG-05; lần vẫn "Chờ xác nhận", không tạo giao dịch (BR-06).
- **\*a. Mẫu bị xoá khi có lần đang chờ:** xem F1.10 bước C4 (lần → "Đã huỷ").

**Quy tắc:** BR-06 · BR-11 — 8:00 qua thông báo đẩy · BR-12 · BR-14 — lần chờ không tự huỷ, ghi muộn vẫn theo ngày đến hạn · BR-17 — giao dịch do định kỳ ghi không tính giới hạn 200 · BR-18

> Sơ đồ: [expense-tracking-activity.html](../diagrams/expense-tracking-activity.html) — mục 2

> Sơ đồ: [expense-tracking-activity.html](../diagrams/expense-tracking-activity.html) — mục 3

> Sơ đồ: [expense-tracking-state.html](../diagrams/expense-tracking-state.html) — mục 1

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| A. Tự động | FR-28 | US-15 AC-1, AC-2 |
| Ngày đến hạn 29–31 | FR-25 | US-15 AC-3, US-16 AC-5 |
| A1a, A4a | FR-28 | US-15 AC-4 |
| A1b, B1b | FR-23, FR-28, FR-29 | US-12 AC-6 |
| A2a | FR-22, FR-28 | US-15 AC-6 |
| A2b | FR-28 | US-15 AC-5 |
| B. Nhắc xác nhận | FR-29 | US-16 AC-1 |
| B1a, B3a | FR-29, FR-31 | US-16 AC-6 |
| C. Ghi nhận | FR-30 | US-16 AC-2 |
| C2a | FR-30 | US-16 AC-3 |
| C2b | FR-44 | US-16 AC-10, AC-11 |
| C2c | FR-31 | US-16 AC-4 |
| C2d | FR-30 | US-16 AC-7, AC-8 |
| C3a | FR-30 | US-16 AC-9 |

### 3.12 F2.01 — Đề xuất danh mục *(module AI Categorization)*

| Mục | Nội dung |
|---|---|
| Mô tả | Khi ô danh mục đang trống, app hỏi dịch vụ AI và hiện 1 danh mục đề xuất ở đầu danh sách. |
| Tác nhân | Người dùng, App, Dịch vụ AI |
| Kích hoạt | Người dùng mở ô danh mục đang trống ở SCR-02 hoặc SCR-08 |
| Điều kiện trước | Form đã có loại Thu / Chi |
| Kết quả khi thành công | 1 danh mục đề xuất hợp lệ hiện ở đầu SCR-03 trong ≤ 3 giây; khi lưu giao dịch, nguồn danh mục phản ánh lựa chọn của người dùng |
| Bảo đảm khi thất bại | Người dùng vẫn chọn danh mục và lưu bình thường |

**Luồng chính**

1. Người dùng mở ô danh mục đang trống (kể cả khi chưa có ghi chú).
2. App gửi cho Dịch vụ AI loại, số tiền và ghi chú của giao dịch — không gửi ảnh, tên, email, số điện thoại (FR-33, NFR-07).
3. App mở SCR-03 với danh sách danh mục (F1.07 bước 2) và chờ đề xuất tối đa 3 giây (BR-03).
4. Dịch vụ AI trả về 1 danh mục.
5. App kiểm tra danh mục đó đang hiện và cùng loại với form (BA chốt 2026-12-20), rồi hiện ở đầu danh sách, đánh dấu là đề xuất.
6. Người dùng giữ đề xuất; App đóng SCR-03, ô danh mục hiện danh mục đề xuất; nguồn danh mục = "Giữ đề xuất" (BR-04).

**Rẽ nhánh & ngoại lệ**

- **1a. Ô danh mục đã có danh mục:**
  - 1a1. App không hỏi Dịch vụ AI; SCR-03 chỉ có danh sách danh mục (BR-03). Tiếp F1.07 bước 3.
- **4a. Dịch vụ AI không trả lời trong 3 giây hoặc báo lỗi:**
  - 4a1. App hiện danh sách kèm MSG-21; câu trả lời đến muộn bị bỏ qua (FR-34).
  - 4a2. Người dùng tự chọn → F1.07 bước 3; vẫn lưu được bình thường.
- **5a. Danh mục đề xuất không hợp lệ (đã ẩn, khác loại, hoặc không có trong bộ danh mục của tài khoản) (BA chốt 2026-12-20):**
  - 5a1. Như 4a.
- **6a. Người dùng chọn danh mục khác có sẵn:** nguồn danh mục = "Tự chọn" (F1.07 bước 3–4).
- **6b. Người dùng tạo danh mục mới:** nguồn danh mục = "Tạo mới" (F1.07 bước 3b).

**Quy tắc:** BR-03 — đề xuất khi ô trống, 1 đề xuất, chờ tối đa 3 giây · BR-04 — nguồn danh mục

> Sơ đồ: [expense-tracking-sequence.html](../diagrams/expense-tracking-sequence.html) — mục 1

**Truy vết**

| Phần | FR | AC |
|---|---|---|
| Luồng chính | FR-33 | US-17 AC-1, AC-2 |
| 1a | FR-33 | US-17 AC-3 |
| 4a | FR-34 | US-17 AC-4 |
| 5a | FR-33, FR-34 | US-17 AC-4 |
| 6a, 6b | FR-33 | US-17 AC-2 |

## 4. Dữ liệu

Chi tiết hoá các nhóm thông tin của [ERD](../../_product/diagrams/pfa-erd.md). Nhóm Tài khoản chờ Q-01.

### 4.1 Giao dịch

| Trường | Ý nghĩa | Bắt buộc | Giới hạn / định dạng | Mặc định | Nguồn |
|---|---|---|---|---|---|
| Loại | Thu hay Chi | Có | Thu / Chi | Chi | FR-01, BR-02 |
| Số tiền | Giá trị khoản thu / chi | Có | Số nguyên, 1.000 – 10.000.000.000 đ; hiện dạng `1.000.000 đ` | — | FR-03, NFR-10 |
| Ngày | Ngày phát sinh | Có | Không ở tương lai; giao dịch do định kỳ ghi = ngày đến hạn | Hôm nay | FR-04, BR-05, BR-14 |
| Danh mục | Phân loại | Có | Cùng loại với giao dịch; khi chọn mới chỉ thấy danh mục đang hiện | — | BR-02, FR-22 |
| Ghi chú | Mô tả thêm | Không | Tối đa 200 ký tự | Trống | FR-02 |
| Ảnh hoá đơn | Ảnh chứng từ | Không | Tối đa 1 ảnh, JPG / PNG, ≤ 5MB; thay được, gỡ được; không gửi cho dịch vụ AI | Không có | FR-14, NFR-07 |
| Nguồn danh mục | Danh mục được chọn thế nào | App tự ghi | Giữ đề xuất / Tự chọn / Tạo mới | — | BR-04 |
| Thuộc lần định kỳ | Lần định kỳ đã tạo ra giao dịch | App tự ghi | Trống nếu nhập tay | Trống | BR-19, ERD |
| Thời điểm tạo | Lúc giao dịch được tạo | App tự ghi | Dùng để đếm giới hạn 200 giao dịch / ngày | — | FR-08, BR-17 |
| Thời điểm sửa gần nhất | Lúc sửa lần cuối | App tự ghi | — | Trống | Discovery mục 7 |

### 4.2 Danh mục

| Trường | Ý nghĩa | Bắt buộc | Giới hạn / định dạng | Mặc định | Nguồn |
|---|---|---|---|---|---|
| Tên | Tên hiển thị | Có | 2–30 ký tự; không trùng tên cùng loại (không phân biệt hoa thường, bỏ khoảng trắng đầu / cuối, có phân biệt dấu) | Bộ mặc định: theo F1.09 | FR-18, FR-22; BA chốt 2026-12-20 |
| Biểu tượng | Hình nhận diện | Có | Chọn trong bộ biểu tượng có sẵn; không tải ảnh lên | Biểu tượng chung | FR-18, FR-22; BA chốt 2026-12-20 |
| Loại | Thu hay Chi | Có | Thu / Chi; chỉ chọn lúc tạo, không đổi sau | Theo form đang mở | BR-02; BA chốt 2026-12-20 |
| Kiểu | Mặc định hay tự tạo | App tự ghi | Mặc định / Tự tạo; tối đa 50 danh mục tự tạo / tài khoản | — | BR-15, BR-17 |
| Hiển thị | Có hiện khi chọn cho giao dịch mới không | App tự ghi | Hiện / Ẩn; chỉ danh mục mặc định ẩn được | Hiện | FR-22, BR-15 |

### 4.3 Mẫu giao dịch định kỳ

| Trường | Ý nghĩa | Bắt buộc | Giới hạn / định dạng | Mặc định | Nguồn |
|---|---|---|---|---|---|
| Loại | Thu hay Chi | Có | Như giao dịch | Chi | FR-23 |
| Số tiền | Giá trị mỗi kỳ | Có | Như giao dịch | — | FR-23 |
| Danh mục | Phân loại | Có | Như giao dịch | — | FR-23, BR-02 |
| Ghi chú | Mô tả; dùng làm `{tên}` trong MSG-22 / MSG-23 | Không | Tối đa 200 ký tự | Trống | FR-23; BA chốt 2026-12-20 |
| Chu kỳ | Lặp bao lâu một lần | Có | Mỗi 1 ngày / tuần / tháng / năm | — | BR-10; BA chốt 2026-12-20 |
| Ngày bắt đầu | Mốc tính các kỳ | Có | Được ở tương lai; ở quá khứ thì bắt đầu từ kỳ kế tiếp sau hôm nay, không ghi bù | Hôm nay | FR-23 |
| Chế độ | Tự ghi hay nhắc xác nhận | Có | Tự động / Nhắc xác nhận | Nhắc xác nhận | BR-10, DEC-05 |
| Ngày đến hạn tiếp theo | Lần tới sẽ ghi / nhắc | App tính | Theo chu kỳ; ngày 29–31 không có → ngày cuối tháng; 29/02 năm không nhuận → 28/02 | — | FR-25, BR-12 |

Mẫu không có ảnh, không có ngày kết thúc; tối đa 20 mẫu / tài khoản (BR-17).

### 4.4 Lần định kỳ

| Trường | Ý nghĩa | Bắt buộc | Giới hạn / định dạng | Mặc định | Nguồn |
|---|---|---|---|---|---|
| Ngày đến hạn | Ngày lần này đến hạn | App tự ghi | Theo mẫu (mục 4.3) | — | FR-25, BR-12 |
| Trạng thái | Lần này đang ở đâu | App tự ghi | Chưa đến hạn / Chờ xác nhận / Đã ghi / Bỏ qua / Đã huỷ | Chưa đến hạn | BR-14, BR-18; "Đã huỷ": BA chốt 2026-12-20 |
| Thông tin riêng | Loại, số tiền, danh mục, ghi chú khác mẫu | Không | Chỉ có khi sửa mẫu chọn "Chỉ lần này" | Theo mẫu | FR-26 |
| Giao dịch đã ghi | Giao dịch được tạo từ lần này | App tự ghi | Chỉ có khi "Đã ghi" | Trống | FR-28, FR-30 |

| Trạng thái từ | Sang | Khi nào |
|---|---|---|
| Chưa đến hạn | Đã ghi | 8:00 ngày đến hạn, chế độ Tự động (F1.11 A); hoặc lúc lưu mẫu bắt đầu hôm nay, tạo sau 8:00 (A1b) |
| Chưa đến hạn | Chờ xác nhận | 8:00 ngày đến hạn, chế độ Nhắc xác nhận (F1.11 B); hoặc lúc lưu mẫu bắt đầu hôm nay, tạo sau 8:00 (B1b) |
| Chờ xác nhận | Đã ghi | Người dùng [Ghi nhận] hoặc sửa rồi ghi (F1.11 C, C2b) |
| Chờ xác nhận | Bỏ qua | Người dùng [Bỏ qua] (F1.11 C2a) |
| Chờ xác nhận | Đã huỷ | Mẫu bị xoá (F1.10 C4) |

## 5. Thông báo

| Mã | Câu hiển thị (nguyên văn SRS) | Cách hiện | Chức năng · bước |
|---|---|---|---|
| MSG-01 | "Vui lòng nhập số tiền" | Tại ô số tiền | F1.01 6a · F1.04 5a · F1.10 A5a · F1.11 C2b3 |
| MSG-02 | "Số tiền phải từ 1.000 đến 10.000.000.000 đ" | Tại ô số tiền | F1.01 6b · F1.04 5a · F1.10 A5a · F1.11 C2b3 |
| MSG-03 | "Vui lòng chọn danh mục" | Ngay dưới ô danh mục (mẫu P-06) | F1.01 6d · F1.04 5a · F1.07 \*b · F1.10 A5a |
| MSG-04 | "Không thể chọn ngày trong tương lai" | Ngay dưới ô ngày (mẫu P-06) | F1.01 6c · F1.04 5a |
| MSG-05 | "Không có kết nối mạng. Vui lòng thử lại" | Trên màn đang mở; ở SCR-01 kèm nút "Thử lại" | F1.01 7b · F1.02 2a · F1.03 A4b, B2a · F1.04 5b · F1.05 4a · F1.08 A5c, B5a · F1.09 B4b, C2a · F1.10 A5b, B4b, C4a · F1.11 C3a |
| MSG-06 | "Ảnh phải là JPG/PNG và không quá 5MB" | Ngay dưới ô ảnh, giữ ảnh cũ (mẫu P-06) | F1.06 3a |
| MSG-07 | "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" | Tại ô tên ở SCR-04 | F1.08 A5a · F1.09 B4a |
| MSG-08 | "Bạn đã đạt giới hạn {số} {loại}" | Trên màn đang mở | F1.01 7a (200 giao dịch) · F1.08 A5b (50 danh mục) · F1.10 A2a (20 giao dịch định kỳ) |
| MSG-10 | "Đã lưu giao dịch thành công" + [Về danh sách] [Thêm khoản khác] | Hộp thông báo kèm 2 nút | F1.01 9 |
| MSG-11 | "Đã cập nhật giao dịch" | Thông báo ngắn cuối màn, tự ẩn (mẫu P-07) | F1.04 7 |
| MSG-12 | "Đã xoá giao dịch" | Thông báo ngắn cuối màn, tự ẩn (mẫu P-07) | F1.05 5 |
| MSG-13 | "Đã tạo giao dịch định kỳ" | Thông báo ngắn cuối màn, tự ẩn (mẫu P-07) | F1.10 A7 |
| MSG-20 | "Xoá giao dịch này? Bạn không thể khôi phục lại" [Huỷ] [Xoá] | Hộp xác nhận | F1.05 2 |
| MSG-21 | "Chưa có gợi ý, vui lòng chọn danh mục" | Dòng trên SCR-03 | F2.01 4a, 5a |
| MSG-22 | "Hôm nay có khoản {tên} {số tiền} đ. Xác nhận ghi?" [Bỏ qua] [Ghi nhận] | Thông báo đẩy | F1.11 B3 |
| MSG-23 | "Đã tự ghi {tên} {số tiền} đ" | Thông báo đẩy | F1.11 A4 |
| MSG-24 | "Danh mục có {n} giao dịch. Chuyển sang danh mục:" [chọn, mặc định "Khác"] | Hộp xác nhận | F1.08 B3a |
| MSG-26 | "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" [Huỷ] [Xoá] | Hộp xác nhận | F1.10 C2 |
| MSG-27 | "Không tìm thấy giao dịch phù hợp" | Màn trống | F1.03 A4a, B3a |
| MSG-28 | "Xoá danh mục này?" [Huỷ] [Xoá] | Hộp xác nhận | F1.08 B3 |
| MSG-29 | "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên" | Màn trống | F1.02 3a |

MSG-09 thuộc AI Chatbot; MSG-25 chờ Q-01 — không dùng trong FRD này.

## 6. Ma trận truy vết

| FR | Chức năng · phần | US · AC | SCR | Ghi chú |
|---|---|---|---|---|
| FR-01 | F1.01 luồng chính, \*a | US-01 AC-1, AC-8 | SCR-01, SCR-02 | |
| FR-02 | F1.01 bước 2–3 | US-01 AC-1 | SCR-02 | |
| FR-03 | F1.01 6a, 6b · F1.04 5a · F1.10 A5a | US-01 AC-3, US-07 AC-3, US-12 AC-2 | SCR-02, SCR-08 | |
| FR-04 | F1.01 6c · F1.04 5a | US-01 AC-4, US-07 AC-3 | SCR-02 | |
| FR-05 | F1.01 bước 8–10, 9a | US-01 AC-2 | SCR-02, SCR-01 | |
| FR-06 | F1.01 7b · F1.04 5b | US-01 AC-5, US-07 AC-3 | SCR-02 | |
| FR-07 | F1.01 5a | US-01 AC-6 | SCR-02 | |
| FR-08 | F1.01 7a · F1.11 A2, A2b, C3 | US-01 AC-7, US-15 AC-5, US-16 AC-7 | SCR-02 | |
| FR-09 | F1.02 | US-04 AC-1, AC-3 → AC-5 | SCR-01 | |
| FR-10 | F1.03 A | US-05 AC-1 → AC-3 | SCR-01, SCR-05 | |
| FR-11 | F1.03 B | US-06 AC-1 → AC-4 | SCR-01 | |
| FR-12 | F1.04 · F1.02 bước 5 | US-07 AC-1 → AC-3, US-04 AC-2 | SCR-01, SCR-02, SCR-03 | |
| FR-13 | F1.05 | US-08 AC-1 → AC-4 | SCR-02, SCR-01 | |
| FR-14 | F1.06 | US-03 AC-1 → AC-3 | SCR-02 | |
| FR-15 | F1.01 6d · F1.07 \*b | US-02 AC-3 | SCR-02 | |
| FR-16 | F1.01 3a · F1.07 \*a | US-02 AC-4 | SCR-02 | |
| FR-17 | F1.07 · F1.08 A | US-02 AC-1, AC-2, US-09 AC-2 | SCR-03, SCR-04 | |
| FR-18 | F1.08 A, A5a, A5c | US-09 AC-1 → AC-3, AC-5, AC-6 | SCR-04, SCR-06 | |
| FR-19 | F1.08 A5b | US-09 AC-4 | SCR-04 | |
| FR-20 | F1.08 B | US-10 AC-1 → AC-4 | SCR-06 | |
| FR-21 | F1.09 A | US-02 AC-1 | SCR-03 | |
| FR-22 | F1.09 B, C · F1.07 bước 2 · F1.11 A2a | US-11 AC-1 → AC-5, US-15 AC-6, US-16 AC-8 | SCR-04, SCR-06, SCR-03 | |
| FR-23 | F1.10 A · F1.11 A1b, B1b | US-12 AC-1, AC-2, AC-4 → AC-6 | SCR-07, SCR-08 | |
| FR-24 | F1.10 A2a | US-12 AC-3 | SCR-07 | |
| FR-25 | F1.10 A6 · F1.11 | US-15 AC-3, US-16 AC-5 | — | |
| FR-26 | F1.10 B, B5a | US-13 AC-1 → AC-6 | SCR-07, SCR-08 | |
| FR-27 | F1.10 C | US-14 AC-1 → AC-3 | SCR-08, SCR-07 | |
| FR-28 | F1.11 A, A1b | US-15 AC-1 → AC-6, US-12 AC-6 | SCR-01 | |
| FR-29 | F1.11 B, B1b | US-16 AC-1, AC-6, US-12 AC-6 | SCR-01, SCR-09 | |
| FR-30 | F1.11 C | US-16 AC-2, AC-3, AC-7 → AC-9 | SCR-09 | |
| FR-31 | F1.11 C2c · F1.02 bước 4 | US-16 AC-4 | SCR-01, SCR-09 | |
| FR-32 | — | — | — | `[chi tiết hoá sau]` — chờ Q-16 |
| FR-33 | F2.01 | US-17 AC-1 → AC-3 | SCR-03 | |
| FR-34 | F2.01 4a | US-17 AC-4 | SCR-03 | |
| FR-35 | — | — | — | F2.02 `[chi tiết hoá sau]` |
| FR-44 | F1.11 C2b | US-16 AC-10, AC-11 | SCR-09, SCR-02 | |

Mọi SCR của user flow (SCR-01 → SCR-09) xuất hiện ở ≥ 1 bước. SRS mục 3.1 dòng lỗi 14 (MSG-25) không có nhánh — chờ Q-01.

## 7. Câu hỏi mở

| Mã | Câu hỏi | Chức năng bị ảnh hưởng | Ai trả lời |
|---|---|---|---|
| Q-01 | Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? | F1.09 A (tạo bộ danh mục khi tạo tài khoản); dòng lỗi 14 | BA / PO |
| Q-16 | Thế nào là "khoản chi lặp lại" để gợi ý tạo giao dịch định kỳ? | F1.12 (chưa đặc tả) | BA / PO |
| Q-24 | Đổi tháng đang xem chỉ trong Bộ lọc hay thêm nút ‹ › trên SCR-01? (từ wireframe Flow 2) | F1.02 bước 3b2, F1.03 A | BA |
| Q-25 | Lọc theo danh mục chọn 1 hay nhiều? Danh sách danh mục đổi theo loại Thu / Chi? (từ wireframe Flow 2) | F1.03 bước A3 — chặn | BA / PO |
| Q-27 | Bộ lọc có nút "Xoá lọc" đưa về mặc định không? (từ wireframe Flow 2) | F1.03 bước A3 — chặn | BA / PO |
| Q-28 | Giao dịch do định kỳ tạo có hiện dòng chữ phụ khi mở sửa không? (từ wireframe Flow 3) | F1.04 bước 2 — không chặn | BA |

Đã chốt (BA chốt 2026-12-21): Q-20 — xem F1.10 bước B5a · Q-21 — F1.02 bước 3b · Q-22 — F1.11 nhánh A1b, B1b.

**Cần cập nhật tài liệu khác** (BA chốt khi viết FRD 2026-12-20; cập nhật ở lần chạy skill tương ứng):

| # | Nội dung | Đã cập nhật | Còn phải cập nhật | Chức năng |
|---|---|---|---|---|
| 1 | Mất mạng khi mở danh sách / lọc / tìm → MSG-05 kèm "Thử lại", không hiện dữ liệu cũ | SRS BR-06, dòng lỗi 22; US-04 AC-4, US-05 AC-3, US-06 AC-3 | — | F1.02, F1.03 |
| 2 | Tìm theo ghi chú trên mọi tháng, giữ điều kiện loại / danh mục đang lọc | SRS FR-11; US-06 AC-4 | — | F1.03 |
| 3 | Loại của danh mục chỉ chọn lúc tạo; so trùng tên không phân biệt hoa thường, bỏ khoảng trắng đầu / cuối, có phân biệt dấu; biểu tượng chọn trong bộ có sẵn, mặc định biểu tượng chung | SRS FR-18; US-09 AC-1, AC-3, AC-6 | — | F1.08, F1.09 |
| 4 | Đề xuất AI chỉ là danh mục đang hiện, cùng loại; không hợp lệ → xử lý như lỗi (MSG-21) | SRS FR-33, FR-34, dòng lỗi 9; US-17 AC-1, AC-4 | — | F2.01 |
| 5 | Lần định kỳ thêm trạng thái "Đã huỷ" (BR-18) | ERD, SRS mục 1.4, 5, BR-18, FR-27 | — | F1.10, F1.11 |
| 6 | `{tên}` trong MSG-22 / MSG-23 = ghi chú của mẫu, trống thì tên danh mục | SRS mục 7 | — | F1.11 |
| 7 | Ở SCR-09 có cách sửa thông tin rồi mới ghi (ngày giữ = ngày đến hạn) | SRS FR-44; user flow dòng 54, 55; US-16 AC-10, AC-11 | — | F1.11 |
| 8 | Chu kỳ chỉ "mỗi 1" ngày / tuần / tháng / năm, không có ngày kết thúc; tuần theo thứ, tháng theo ngày của ngày bắt đầu; mẫu không có ảnh | SRS FR-23, BR-10, mục 5; ERD; US-12 AC-1, AC-5 | — | F1.10 |
| 9 | Q-20: đổi chu kỳ, chế độ hoặc ngày bắt đầu thì không hỏi, áp dụng cho các lần chưa đến hạn; lần đang chờ giữ nguyên; lần tới tính lại (BA chốt 2026-12-21) | SRS FR-26, BR-13; US-13 AC-5, AC-6 | — | F1.10 |
| 10 | Q-21: tháng đang xem trống → danh sách trống, 0 đ, không thông báo. Q-22: mẫu bắt đầu hôm nay, tạo sau 8:00 → xử lý lần hôm nay ngay lúc lưu, không gửi thông báo đẩy (BA chốt 2026-12-21) | SRS FR-09, FR-23, FR-28, FR-29; US-04 AC-5, US-12 AC-6; sơ đồ trạng thái, swimlane F1.11 | — | F1.02, F1.10, F1.11 |
| 11 | Sửa giao dịch không áp giới hạn 200 giao dịch / ngày (F1.04 bước 5) | US-07 AC-4; TC-044 | User flow Flow 3 bước 4a và bảng chuyển màn dòng 13: bỏ MSG-08; dòng 18 đổi "Xoá" → "Xoá giao dịch" (`/diagram-userflow`). Ma trận test case dòng 69: trỏ US-07 AC-4 (`/test-cases`) | F1.04, F1.05 |
