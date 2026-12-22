---
type: screen-patterns
feature: _shared
status: draft
updated: 2026-12-22
sources:
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
---

# Screen patterns — Trạng thái màn hình dùng chung

Trạng thái lặp lại ở nhiều màn hình. Wireframe (`/wireframe`) ghi "theo mẫu P-xx" thay vì vẽ lại; màn nào khác mẫu thì vẽ riêng và nói lý do. Câu thông báo lấy đúng từ SRS mục "Thông báo".

## 1. Danh sách mẫu

| Mã | Trạng thái | Khi nào | Màn hiện gì | MSG | Căn cứ |
|---|---|---|---|---|---|
| P-01 | Đang tải | Mở màn, đổi tháng, lọc, tìm — đang chờ dữ liệu | Chỗ giữ xám đúng bố cục nội dung; nút vẫn hiện nhưng chưa bấm được | — | NFR-02 (≤ 2 giây); cách hiện: **giả định** |
| P-02 | Danh sách trống | Chưa có mục nào để hiện | Câu thông báo ở giữa vùng danh sách + nút thêm mục đầu tiên | MSG-29 (danh sách giao dịch); danh sách khác chưa có câu → `Q-xx` | FR-09 |
| P-03 | Không có kết quả | Lọc hoặc tìm không ra mục nào | Câu thông báo ở giữa vùng danh sách; điều kiện lọc / ô tìm vẫn giữ để người dùng đổi | MSG-27 | FR-10, FR-11; SRS lỗi dòng 18 |
| P-04 | Mất mạng khi mở | Mở danh sách, lọc, tìm khi không có mạng | Không hiện dữ liệu cũ; câu thông báo ở giữa + nút "Thử lại" | MSG-05 | SRS lỗi dòng 22; BA chốt 2026-12-20 |
| P-05 | Mất mạng khi lưu | Lưu / sửa / xoá / Ghi nhận khi không có mạng | Không thực hiện; giữ nguyên dữ liệu trên form; hiện câu thông báo | MSG-05 | BR-06; SRS lỗi dòng 5 |
| P-06 | Lỗi ô nhập | Bấm Lưu khi ô trống / sai giới hạn | Câu thông báo ngay dưới ô lỗi; giữ nguyên form | MSG-01 → 04, MSG-06, MSG-07 | FR-03 |
| P-07 | Thành công | Lưu / sửa / xoá xong | Câu thông báo ngắn ở cuối màn, tự ẩn — trừ MSG-10 là hộp có 2 nút [Về danh sách] [Thêm khoản khác] | MSG-10 → 13 | FR-05; cách hiện MSG-11 → 13: **giả định** |
| P-08 | Hộp xác nhận | Việc không hoàn tác được (xoá) hoặc cần chọn thêm | Hộp hiện đè giữa màn, nền phía sau mờ; nút huỷ bên trái, nút làm việc bên phải | MSG-20, MSG-24, MSG-26, MSG-28 | FR-13, FR-20, FR-27; vị trí nút: **giả định** |

## 2. Hình mẫu

### P-02 Danh sách trống

```text
┌──────────────────────────────────────┐
│ Giao dịch                            │
├──────────────────────────────────────┤
│                                      │
│   Chưa có giao dịch nào. Bấm + để    │
│   ghi khoản đầu tiên      (MSG-29)   │
│                                      │
│                                [ + ] │
└──────────────────────────────────────┘
```

### P-04 Mất mạng khi mở

```text
┌──────────────────────────────────────┐
│ Giao dịch                            │
├──────────────────────────────────────┤
│                                      │
│   Không có kết nối mạng. Vui lòng    │
│   thử lại                 (MSG-05)   │
│            [ Thử lại ]               │
│                                      │
└──────────────────────────────────────┘
```

### P-06 Lỗi ô nhập

```text
│ Số tiền *                            │
│ [ _____________________ đ ]          │
│ Vui lòng nhập số tiền     (MSG-01)   │
```

### P-08 Hộp xác nhận

```text
┌────────────────────────────────┐
│ Xoá giao dịch này? Bạn không   │
│ thể khôi phục lại   (MSG-20)   │
│                                │
│   [ Huỷ ]          [ Xoá ]     │
└────────────────────────────────┘
```

## 3. Câu hỏi mở

- [ ] Cách hiện thông báo thành công MSG-11 → 13 (dải ngắn tự ẩn) và vị trí nút trong hộp xác nhận đang là giả định — BA xác nhận khi duyệt wireframe đầu tiên.
