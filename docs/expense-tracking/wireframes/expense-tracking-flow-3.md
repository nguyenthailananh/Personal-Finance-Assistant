---
type: wireframe
feature: expense-tracking
status: draft
updated: 2026-12-23
sources:
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_shared/screen-patterns.md
---

# Expense Tracking — Wireframe Flow 3: Sửa, xoá giao dịch

- **Flow:** 3 — Sửa, xoá giao dịch, theo user flow mục 1.3; các màn: SCR-01 → SCR-02 (chế độ sửa) → SCR-03 → SCR-02 → SCR-01; hộp xác nhận MSG-20
- **Chức năng:** F1.04, F1.05 (kèm F1.06, F1.07, F2.01 trên form) · **FR:** FR-12, FR-13, FR-14, FR-16, FR-17, FR-33, FR-34
- **Mục lục wireframe:** [expense-tracking-wireframes.md](expense-tracking-wireframes.md)
- **Figma:** [Section Flow 3](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-267) — 5 frame

> Sơ đồ: [expense-tracking-userflow.html](../diagrams/expense-tracking-userflow.html)

Cách đọc: khung 40 ký tự = màn hình mobile · `(n)` = số phần tử, khớp cột `#` của bảng và huy hiệu số trên Figma · `[ Nút ]` · `[____]` ô nhập · `[ … ▾ ]` / `[ … › ]` ô chọn · `(•)` chọn một · `{o}` = biểu tượng danh mục · `[ảnh]` = ảnh hoá đơn thu nhỏ · `* ` = bắt buộc · `UF n` = dòng n bảng chuyển màn của user flow · dữ liệu trên hình là ví dụ.

## 1. SCR-01 Danh sách giao dịch

Xem [expense-tracking-flow-2.md](expense-tracking-flow-2.md) mục 1. Khác ở flow này:

- Bấm một dòng giao dịch SCR-01 (9) → SCR-02 chế độ sửa (UF 2).
- Sửa xong quay về SCR-01 kèm MSG-11 "Đã cập nhật giao dịch"; xoá xong kèm MSG-12 "Đã xoá giao dịch" — thông báo ngắn ở cuối màn, tự ẩn (mẫu P-07). Danh sách và tổng thu / chi tháng tính lại.

## 2. SCR-02 Thêm / sửa giao dịch

Một form cho 2 chế độ; mục này vẽ **chế độ sửa**: sửa một giao dịch đã ghi hoặc xoá hẳn nó. Vào từ: bấm một dòng giao dịch ở SCR-01 (UF 2). Chức năng: F1.04, F1.05, F1.06, F1.07; FR-12, FR-13, FR-14, FR-16. Chế độ thêm (Flow 1) khác ở: tiêu đề "Thêm giao dịch", loại = Chi, ngày = hôm nay, các ô khác trống, không có nút (9) — Flow 1 chỉ ghi phần khác.

> Figma: [SCR-02 Thêm / sửa giao dịch](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-2)

```text
┌──────────────────────────────────────┐
│ ← Sửa giao dịch (1)                  │
├──────────────────────────────────────┤
│ Loại *                               │
│ (•) Chi   ( ) Thu                (2) │
│ Số tiền *                            │
│ [ 85.000                     đ ] (3) │
│ Danh mục *                           │
│ [ {o} Ăn uống                › ] (4) │
│ Ngày *                               │
│ [ 22/12/2026                 ▾ ] (5) │
│ Ghi chú                              │
│ [ Phở sáng                     ] (6) │
│                            8/200     │
│ Ảnh hoá đơn                          │
│ [ảnh]   [ Đổi ảnh ]  [ Gỡ ảnh ]  (7) │
│                                      │
│ [            Lưu               ] (8) │
│ [        Xoá giao dịch         ] (9) │
└──────────────────────────────────────┘
```

| # | Phần tử | Loại | Bắt buộc | Kiểm tra / giới hạn | Hiển thị / mặc định | Khi bấm / nhập | Lỗi | Mã |
|---|---|---|---|---|---|---|---|---|
| 1 | Tiêu đề "Sửa giao dịch", nút ← | Tiêu đề | — | — | Luôn hiện | ← → SCR-01, không lưu thay đổi | — | F1.04 |
| 2 | Loại | Chọn một | Có | Thu / Chi | Điền sẵn theo giao dịch | Đổi Thu ↔ Chi khi đã có danh mục → bỏ chọn danh mục (4) | — | FR-16, BR-08 |
| 3 | Số tiền | Ô nhập số | Có | Số nguyên 1.000 – 10.000.000.000 đ; hiện dạng `1.000.000 đ` | Điền sẵn | — | Trống → MSG-01, ngoài khoảng → MSG-02, dưới ô (P-06) | FR-03, FR-12 |
| 4 | Danh mục | Ô chọn | Có | Cùng loại với (2) | Biểu tượng + tên danh mục đang chọn | → SCR-03 (UF 6) | Chưa chọn → MSG-03 dưới ô (P-06) | FR-15, FR-17, BR-02 |
| 5 | Ngày | Ô chọn ngày | Có | Không ở tương lai | Điền sẵn, dạng dd/mm/yyyy | Mở lịch chọn ngày | Ngày tương lai → MSG-04 dưới ô (P-06) | FR-04, BR-05 |
| 6 | Ghi chú | Ô nhập chữ | Không | Tối đa 200 ký tự | Điền sẵn (nếu có); bộ đếm "n/200" dưới ô | — | — | FR-02 |
| 7 | Ảnh hoá đơn | Ảnh | Không | 1 ảnh JPG / PNG ≤ 5MB | Có ảnh: ảnh thu nhỏ + "Đổi ảnh", "Gỡ ảnh"; chưa có: nút "Thêm ảnh" [giả định] | Đổi ảnh → chọn ảnh mới thay ảnh cũ; Gỡ ảnh → bỏ ảnh khỏi form | Sai định dạng / quá 5MB → MSG-06 dưới ô, giữ ảnh cũ | FR-14 |
| 8 | Nút "Lưu" | Nút chính | — | Bấm nhiều lần chỉ xử lý lần đầu | Luôn hiện | Hợp lệ → SCR-01 + MSG-11 (UF 17); lỗi → giữ form (UF 13). Không áp giới hạn 200 giao dịch / ngày | Mất mạng → MSG-05, giữ form (P-05) | FR-12, BR-06, BR-07 |
| 9 | Nút "Xoá giao dịch" | Nút | — | — | Chỉ có ở chế độ sửa; nút viền, dưới nút Lưu | → hộp MSG-20 (UF 18) | — | FR-13, BR-09 |

**Trạng thái của màn**

| Trạng thái | Khi nào | Màn hiện gì | MSG |
|---|---|---|---|
| Có dữ liệu | Mở giao dịch để sửa | Như hình trên, điền sẵn dữ liệu của dòng đã bấm | — |
| Đang tải | — | Không áp dụng vì form dùng dữ liệu của dòng đã bấm ở SCR-01, không tải lại | — |
| Trống | — | Không áp dụng vì giao dịch luôn có đủ trường bắt buộc | — |
| Lỗi ô nhập | Bấm "Lưu" khi số tiền trống / sai, chưa chọn danh mục, ngày tương lai, ảnh sai | Theo mẫu P-06, câu ngay dưới ô lỗi; giữ form | MSG-01 → 04, MSG-06 |
| Đã bỏ chọn danh mục | Đổi Thu ↔ Chi khi đã có danh mục | Ô (4) trống, chữ gợi ý "Chọn danh mục"; mở (4) thì app hỏi đề xuất AI (mục 3) | — |
| Giao dịch do định kỳ tạo | Mở sửa một giao dịch do mẫu định kỳ ghi | Như hình trên, thêm dòng chữ phụ dưới tiêu đề: "Tạo từ giao dịch định kỳ "Tiền nhà" — sửa / xoá chỉ áp dụng cho giao dịch này" [giả định] (Q-28) | — |
| Đang lưu / xoá | Đã bấm "Lưu" hoặc [Xoá], chờ kết quả | Nút (8) mờ, không bấm được tới khi có kết quả [giả định] | — |
| Mất mạng | Bấm "Lưu" hoặc [Xoá] khi không có mạng | Theo mẫu P-05: không lưu / không xoá, giữ form | MSG-05 |

**Hộp xác nhận xoá** (theo mẫu P-08)

```text
┌────────────────────────────────┐
│ Xoá giao dịch này? Bạn không   │
│ thể khôi phục lại   (MSG-20)   │
│                                │
│   [ Huỷ ]          [ Xoá ]     │
└────────────────────────────────┘
```

| Nút | Kết quả | Mã |
|---|---|---|
| [Huỷ] | Đóng hộp, giữ giao dịch, ở lại SCR-02 | UF 20, FR-13 |
| [Xoá] | Xoá hẳn giao dịch (không có thùng rác) → SCR-01 + MSG-12; giao dịch do định kỳ tạo: chỉ xoá giao dịch đó. Figma: [SCR-02 — Xoá giao dịch](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-69) | UF 19, FR-13, BR-09, BR-19 |
| [Xoá] khi mất mạng | Không xoá, đóng hộp, ở lại SCR-02 + MSG-05 | UF 21, BR-06 |

## 3. SCR-03 Chọn danh mục

Chọn danh mục cùng loại cho giao dịch. Vào từ: ô danh mục SCR-02 (4) (UF 6). Chức năng: F1.07, F2.01; FR-17, FR-33, FR-34. Ở Flow 3 ô danh mục thường đã có giá trị nên app **không** hỏi đề xuất AI (BR-03) — hình dưới là trạng thái chính đó.

> Figma: [SCR-03 Chọn danh mục](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-128)

```text
┌──────────────────────────────────────┐
│ ← Chọn danh mục (1)                  │
├──────────────────────────────────────┤
│ Danh mục Chi (2)                     │
│ (•) {o} Ăn uống                  (3) │
│ ( ) {o} Di chuyển                    │
│ ( ) {o} Mua sắm                      │
│ ( ) {o} Hoá đơn & tiện ích           │
│ ( ) {o} Nhà ở                        │
│ ( ) {o} Sức khoẻ                     │
│ ⋮ (cuộn)                             │
│ ( ) {o} Khác                         │
│                                      │
│ [ + Tạo danh mục mới           ] (4) │
└──────────────────────────────────────┘
```

| # | Phần tử | Loại | Bắt buộc | Kiểm tra / giới hạn | Hiển thị / mặc định | Khi bấm / nhập | Lỗi | Mã |
|---|---|---|---|---|---|---|---|---|
| 1 | Tiêu đề "Chọn danh mục", nút ← | Tiêu đề | — | — | Luôn hiện | ← → SCR-02, giữ danh mục cũ | — | F1.07 |
| 2 | Tiêu đề nhóm | Chữ hiển thị | — | — | "Danh mục Chi" hoặc "Danh mục Thu" theo loại trên form | — | — | BR-02 |
| 3 | Dòng danh mục | Dòng danh sách | — | Chỉ danh mục cùng loại, đang hiện (danh mục mặc định đã ẩn không có) | Biểu tượng + tên; danh mục đang chọn được đánh dấu (•); danh mục mặc định trước, danh mục tự tạo sau [giả định] | Chọn → SCR-02, ô (4) hiện danh mục đã chọn, nguồn danh mục = "Tự chọn" (UF 8) | — | FR-17, FR-22, BR-04, BR-15 |
| 4 | "+ Tạo danh mục mới" | Nút | — | — | Luôn hiện, cuối danh sách | → SCR-04 (UF 9 — vẽ ở Flow 1 / Flow 4) | — | FR-17, FR-18 |

**Trạng thái của màn**

| Trạng thái | Khi nào | Màn hiện gì | MSG |
|---|---|---|---|
| Có dữ liệu | Mở khi ô danh mục đã có giá trị | Như hình trên, không có dòng đề xuất | — |
| Có đề xuất AI | Mở khi ô danh mục trống (sau khi đổi Thu ↔ Chi), dịch vụ AI trả đề xuất hợp lệ trong ≤ 3 giây | Nhóm "Đề xuất" ở đầu: 1 dòng danh mục kèm nhãn "Đề xuất AI" — hình dưới; giữ đề xuất → nguồn danh mục = "Giữ đề xuất". Figma: [SCR-03 — Có đề xuất AI](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-177) | — |
| Đang chờ đề xuất | Trong 3 giây chờ dịch vụ AI | Danh sách hiện ngay, chọn được; chỗ đề xuất là ô xám giữ chỗ (P-01) [giả định] | — |
| Không có gợi ý | Dịch vụ AI quá 3 giây, lỗi, hoặc đề xuất không hợp lệ (đã ẩn, khác loại) | Dải thông báo ở đầu, danh sách vẫn chọn được, vẫn lưu được bình thường — hình dưới (UF 7). Figma: [SCR-03 — Không có gợi ý](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-225) | MSG-21 |
| Trống | — | Không áp dụng vì luôn có danh mục mặc định "Khác" của mỗi loại (FR-21) | — |
| Mất mạng | Mở khi không có mạng | Danh sách danh mục vẫn hiện [giả định]; không có đề xuất → như "Không có gợi ý" | MSG-21 |

Có đề xuất AI:

```text
┌──────────────────────────────────────┐
│ ← Chọn danh mục                      │
├──────────────────────────────────────┤
│ Đề xuất                              │
│ ( ) {o} Ăn uống        [ Đề xuất AI ]│
│ Danh mục Chi                         │
│ ( ) {o} Ăn uống                      │
│ ( ) {o} Di chuyển                    │
│ ⋮ (cuộn)                             │
│ [ + Tạo danh mục mới           ]     │
└──────────────────────────────────────┘
```

Không có gợi ý:

```text
┌──────────────────────────────────────┐
│ ← Chọn danh mục                      │
├──────────────────────────────────────┤
│ [ Chưa có gợi ý, vui lòng chọn     ] │
│ [ danh mục              (MSG-21)   ] │
│ Danh mục Chi                         │
│ ( ) {o} Ăn uống                      │
│ ( ) {o} Di chuyển                    │
│ ⋮ (cuộn)                             │
│ [ + Tạo danh mục mới           ]     │
└──────────────────────────────────────┘
```

## Câu hỏi mở

- [ ] Q-28: Giao dịch do định kỳ tạo, khi mở sửa có hiện dòng chữ phụ "Tạo từ giao dịch định kỳ "{tên}" — sửa / xoá chỉ áp dụng cho giao dịch này" không? SRS chưa có câu này — cần thêm MSG (mã 20–29) nếu giữ. (đề xuất: có, để người dùng biết sửa không đổi mẫu — BR-19)

## Cần cập nhật tài liệu khác

| Tài liệu | Chỗ | Lệch gì | Sửa bằng |
|---|---|---|---|
| `docs/expense-tracking/diagrams/expense-tracking-userflow.md` | Mục 1.3 Flow 3, mũi tên "4a. Lỗi MSG-01 đến 06, đủ 200 MSG-08"; bảng chuyển màn dòng 13 cột "Flow · bước" có `3 · 4a` | Ghi MSG-08 (đủ 200 giao dịch / ngày) cho cả khi sửa, trái với FR-12 và FRD F1.04 bước 5 (sửa không áp giới hạn 200). Wireframe vẽ theo FRD | `/diagram-userflow expense-tracking` |
| `docs/expense-tracking/wireframes/expense-tracking-flow-2.md` | SCR-05 (5) danh mục "Hoá đơn" | Tên danh mục mặc định đúng là "Hoá đơn & tiện ích" (FRD F1.09) | `/wireframe expense-tracking 2` |
| `docs/_product/srs/pfa-srs.md` | Mục 7 Thông báo | Chưa có câu cho giao dịch do định kỳ tạo khi mở sửa — chờ Q-28 | `/srs` sau khi chốt Q-28 |
