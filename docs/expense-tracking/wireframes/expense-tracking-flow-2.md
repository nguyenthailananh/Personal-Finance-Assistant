---
type: wireframe
feature: expense-tracking
status: draft
updated: 2026-12-22
sources:
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_shared/screen-patterns.md
---

# Expense Tracking — Wireframe Flow 2: Xem, lọc, tìm

- **Flow:** 2 — Xem, lọc, tìm, theo user flow mục 1.2; các màn: SCR-01 → SCR-05 → SCR-01
- **Chức năng:** F1.02, F1.03 · **FR:** FR-09, FR-10, FR-11
- **Mục lục wireframe:** [expense-tracking-wireframes.md](expense-tracking-wireframes.md)
- **Figma:** [Flow 2 — Xem, lọc, tìm](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-218) (file "PFA Wireframe", page `expense-tracking`)

> Sơ đồ: [expense-tracking-userflow.html](../diagrams/expense-tracking-userflow.html)

Cách đọc: khung 40 ký tự = màn hình mobile · `(n)` = số phần tử, khớp cột `#` của bảng và huy hiệu số trên Figma · `[ Nút ]` · `[____]` ô nhập · `(•)` chọn một · `[x]` chọn nhiều · `{o}` = biểu tượng danh mục · `═══` thanh tab · `UF n` = dòng n bảng chuyển màn của user flow · dữ liệu trên hình là ví dụ.

## 1. SCR-01 Danh sách giao dịch

Màn hình chính của tab Giao dịch: xem giao dịch mới nhất theo ngày, tổng thu / chi của tháng; từ đây tìm, lọc, thêm, sửa. Vào từ: mở app / tab "Giao dịch", hoặc quay về từ SCR-05. Chức năng: F1.02, F1.03; FR-09, FR-10, FR-11. Màn này vẽ đầy đủ ở đây; flow khác trỏ về mục này.

> Figma: [SCR-01 Danh sách giao dịch](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-3)

```text
┌──────────────────────────────────────┐
│ Giao dịch (1)                        │
│ Tháng 12/2026 (2)                    │
│ ┌──────────────────────────────────┐ │
│ │ Tổng thu         Tổng chi    (3) │ │
│ │ +15.000.000 đ    -4.250.000 đ    │ │
│ └──────────────────────────────────┘ │
│ [ Tìm theo ghi chú ___ ](4) [Lọc](5) │
│ [ Có 2 khoản chờ xác nhận     › ](6) │
│ [ Gợi ý: định kỳ "Tiền nhà"?  › ](7) │
│ Hôm nay · 22/12/2026 (8)             │
│ {o} Ăn uống              -85.000 đ   │
│     Phở sáng                     (9) │
│ {o} Di chuyển            -62.000 đ   │
│     Grab đi làm                      │
│ 21/12/2026                           │
│ {o} Lương            +15.000.000 đ   │
│     Lương tháng 12                   │
│ {o} Mua sắm             -450.000 đ   │
│     Áo khoác                         │
│                            (10)[ + ] │
│══════════════════════════════════════│
│ Giao dịch  Báo cáo  Trợ lý AI  Khác  │
│                                 (11) │
└──────────────────────────────────────┘
```

| # | Phần tử | Loại | Bắt buộc | Kiểm tra / giới hạn | Hiển thị / mặc định | Khi bấm / nhập | Lỗi | Mã |
|---|---|---|---|---|---|---|---|---|
| 1 | Tiêu đề "Giao dịch" | Tiêu đề | — | — | Luôn hiện | — | — | F1.02 |
| 2 | Tháng đang xem | Chữ hiển thị | — | — | Mặc định tháng hiện tại, dạng "Tháng MM/YYYY" [giả định]; đổi tháng trong SCR-05 (3) — có thêm nút chuyển tháng ngay trên màn không: Q-24 | — | — | FR-09, FR-10 |
| 3 | Tổng thu / tổng chi | Chữ hiển thị | — | — | Của tháng đang xem, dạng `1.000.000 đ`; thu có "+", chi có "-" [giả định]; tháng trống hoặc chưa có giao dịch = 0 đ | — | — | FR-09, NFR-10 |
| 4 | Ô tìm theo ghi chú | Ô nhập chữ | Không | — | Gợi ý "Tìm theo ghi chú" | Gõ → tìm ghi chú ở **mọi tháng**, khớp một phần, không phân biệt hoa thường, có dấu / không dấu đều khớp; giữ điều kiện loại / danh mục đang lọc (UF 5) | Không có kết quả → MSG-27 giữa vùng danh sách; mất mạng → MSG-05 + "Thử lại" (UF 56) | FR-11 |
| 5 | Nút "Lọc" | Nút | — | — | "Lọc"; khi đang lọc hiện "Lọc (n)" = số điều kiện khác mặc định [giả định] (Q-26) | → SCR-05 (UF 3) | — | FR-10 |
| 6 | Dải "Có n khoản chờ xác nhận" | Dải thông báo | — | — | Chỉ hiện khi có lần định kỳ đang "Chờ xác nhận" | → SCR-09 (UF 47, Flow 6) | — | FR-29, FR-31 |
| 7 | Dải gợi ý tạo định kỳ | Dải thông báo | — | — | Chỉ hiện khi nhận ra khoản chi lặp lại — cách nhận ra chờ Q-16; câu chữ trên hình là ví dụ | → SCR-08 điền sẵn (UF 46, Flow 5) | — | FR-32, Q-16 |
| 8 | Tiêu đề nhóm ngày | Chữ hiển thị | — | — | Nhóm giao dịch theo ngày, ngày mới nhất lên đầu; hôm nay ghi "Hôm nay · dd/mm/yyyy" [giả định] | — | — | FR-09 |
| 9 | Dòng giao dịch | Dòng danh sách | — | — | Biểu tượng + tên danh mục, ghi chú (nếu có), số tiền (thu "+", chi "-" [giả định]); giao dịch mới nhất lên đầu | → SCR-02 chế độ sửa (UF 2, Flow 3) | — | FR-09, FR-12 |
| 10 | Nút "+" | Nút | — | — | Luôn hiện, nổi ở góc dưới phải | → SCR-02 chế độ thêm, loại = Chi, ngày = hôm nay (UF 1, Flow 1) | — | FR-01 |
| 11 | Thanh tab | Tab | — | — | Giao dịch (đang chọn) · Báo cáo · Trợ lý AI · Khác | Báo cáo (UF 51), Trợ lý AI (UF 52), Khác (UF 22) | — | — |

**Trạng thái của màn**

| Trạng thái | Khi nào | Màn hiện gì | MSG |
|---|---|---|---|
| Có dữ liệu | Tháng đang xem có giao dịch | Như hình trên | — |
| Đang tải | Mở màn, áp dụng lọc, tìm | Theo mẫu P-01 | — |
| Trống — chưa có giao dịch nào | Tài khoản chưa có giao dịch nào | Theo mẫu P-02; (3) = 0 đ, vẫn có (4), (5), (10). Figma: [SCR-01 — Trống](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-86) | MSG-29 |
| Trống — tháng không có giao dịch | Tháng đang xem trống nhưng tài khoản có giao dịch ở tháng khác | Danh sách trống, (3) = 0 đ, **không** hiện thông báo (Q-21 đã chốt) | — |
| Không có kết quả | Tìm hoặc lọc không ra giao dịch nào | Theo mẫu P-03; giữ chữ đang tìm và điều kiện lọc. Figma: [SCR-01 — Không có kết quả](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-114) | MSG-27 |
| Mất mạng | Mở danh sách, lọc, tìm khi không có mạng | Theo mẫu P-04: không hiện dữ liệu cũ (ẩn (3) → (9)), MSG-05 + nút "Thử lại"; bấm "Thử lại" → tải lại. Figma: [SCR-01 — Mất mạng](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-142) | MSG-05 |

## 2. SCR-05 Bộ lọc

Chọn tháng, loại Thu / Chi, danh mục để lọc danh sách SCR-01. Hiện thành bảng trượt lên từ đáy, đè lên SCR-01 [giả định]. Vào từ: nút "Lọc" SCR-01 (5). Chức năng: F1.03; FR-10.

> Figma: [SCR-05 Bộ lọc](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-156)

Hình vẽ ví dụ lúc người dùng đã chọn loại Chi và 2 danh mục. Mở lần đầu, bộ lọc ở mặc định: tháng hiện tại, Tất cả, mọi danh mục (FRD F1.03 bước A2).

```text
┌──────────────────────────────────────┐
│ (SCR-01 mờ phía sau)                 │
├──────────────────────────────────────┤
│ Bộ lọc (1)                 Đóng (2)  │
│ Tháng (3)                            │
│ [ Tháng 12/2026                 › ]  │
│ Loại (4)                             │
│ ( ) Tất cả   (•) Chi   ( ) Thu       │
│ Danh mục (5)                         │
│ [x] Ăn uống     [x] Di chuyển        │
│ [ ] Mua sắm     [ ] Hoá đơn          │
│ [ ] Giải trí    [ ] Khác             │
│                                      │
│ [  Xoá lọc  ](6)   [  Áp dụng  ](7)  │
└──────────────────────────────────────┘
```

| # | Phần tử | Loại | Bắt buộc | Kiểm tra / giới hạn | Hiển thị / mặc định | Khi bấm / nhập | Lỗi | Mã |
|---|---|---|---|---|---|---|---|---|
| 1 | Tiêu đề "Bộ lọc" | Tiêu đề | — | — | Luôn hiện | — | — | F1.03 |
| 2 | Nút "Đóng" | Nút | — | — | Luôn hiện | → SCR-01, giữ bộ lọc cũ, không áp dụng thay đổi (UF 4; FRD A2a) | — | FR-10 |
| 3 | Tháng | Ô chọn | Có | Không chọn được tháng tương lai [giả định] | Bộ lọc đang áp dụng; mặc định tháng hiện tại | Mở danh sách tháng để chọn | — | FR-10 |
| 4 | Loại | Chọn một | Có | — | Bộ lọc đang áp dụng; mặc định "Tất cả" | Chọn Tất cả / Chi / Thu | — | FR-10 |
| 5 | Danh mục | Chọn nhiều (Q-25) | Không | Chỉ hiện danh mục đang hiện, theo loại đã chọn ở (4) [giả định] (Q-25) | Mặc định mọi danh mục (không ô nào được chọn = mọi danh mục) [giả định] | Bấm để chọn / bỏ chọn | — | FR-10 |
| 6 | Nút "Xoá lọc" | Nút | — | — | Luôn hiện [giả định] (Q-27) | Đưa (3) (4) (5) về mặc định, chưa áp dụng cho tới khi bấm (7) [giả định] | — | FR-10 |
| 7 | Nút "Áp dụng" | Nút chính | — | — | Luôn hiện | → SCR-01, hiện giao dịch khớp mọi điều kiện; tổng thu / chi theo tháng đã chọn (UF 4) | Không có kết quả → SCR-01 MSG-27; mất mạng → SCR-01 MSG-05 (UF 56) | FR-10, NFR-02 |

**Trạng thái của màn**

| Trạng thái | Khi nào | Màn hiện gì | MSG |
|---|---|---|---|
| Có dữ liệu | Mở bộ lọc | Như hình trên, chọn sẵn bộ lọc đang áp dụng | — |
| Đang tải | — | Không áp dụng vì danh sách tháng, loại, danh mục có sẵn trên máy [giả định] | — |
| Trống | — | Không áp dụng vì luôn có danh mục mặc định (FR-21) | — |
| Mất mạng | Bấm "Áp dụng" khi mất mạng | Đóng bộ lọc, SCR-01 theo mẫu P-04 (UF 56) | MSG-05 |

## Câu hỏi mở

- [ ] Q-24: Đổi tháng đang xem ở đâu — chỉ trong Bộ lọc (như wireframe), hay thêm nút ‹ › chuyển tháng ngay trên SCR-01? FRD F1.02 bước 3b2 ghi "người dùng vẫn chuyển tháng" nhưng user flow chưa có bước chuyển tháng trên SCR-01. (đề xuất: chỉ trong Bộ lọc)
- [ ] Q-25: Lọc theo danh mục chọn 1 hay nhiều danh mục? Danh sách danh mục có thay đổi theo loại Thu / Chi đang chọn không? (đề xuất: chọn nhiều; chỉ hiện danh mục cùng loại, "Tất cả" thì hiện cả hai nhóm)
- [ ] Q-26: Nút "Lọc" có hiện số điều kiện đang lọc, vd "Lọc (2)", không? (đề xuất: có)
- [ ] Q-27: Bộ lọc có nút "Xoá lọc" đưa về mặc định không? (đề xuất: có, chưa áp dụng cho tới khi bấm "Áp dụng")

## Cần cập nhật tài liệu khác

| Tài liệu | Chỗ | Lệch gì | Sửa bằng |
|---|---|---|---|
| `docs/expense-tracking/frd/expense-tracking-frd.md` | F1.02 bước 3b2 "chuyển tháng" | Chưa rõ chuyển tháng ở đâu — chờ Q-24 | `/frd expense-tracking` sau khi chốt Q-24 |
| `docs/expense-tracking/frd/expense-tracking-frd.md` | F1.03 luồng A | Chưa có "Xoá lọc", chọn nhiều danh mục — chờ Q-25, Q-27 | `/frd expense-tracking` sau khi chốt |
| `docs/expense-tracking/diagrams/expense-tracking-userflow.md` | Flow 2 | Nếu Q-24 chọn thêm nút ‹ › trên SCR-01 → cần thêm dòng chuyển màn | `/diagram-userflow expense-tracking` |
