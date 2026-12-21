---
type: diagram-states
feature: expense-tracking
status: approved
updated: 2026-12-21
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_product/srs/pfa-srs.md
  - docs/_product/diagrams/pfa-erd.md
---

# Expense Tracking — States

> Xem dạng hình: [expense-tracking-states.html](expense-tracking-states.html)

## 1. Lần định kỳ

- **Loại:** state — đối tượng có 5 trạng thái, có chuyển bị cấm cần ghi rõ (diagram-selection.md mục 2)
- **Phạm vi:** từ khi lần định kỳ được tính ra … tới khi "Đã ghi", "Bỏ qua" hoặc "Đã huỷ"
- **Liên quan:** F1.10, F1.11, FRD mục 4.4; FR-25 → FR-31; BR-13, BR-14, BR-18, BR-19

```mermaid
stateDiagram-v2
    state "Chưa đến hạn" as ChuaDenHan
    state "Chờ xác nhận" as ChoXacNhan
    state "Đã ghi" as DaGhi
    state "Bỏ qua" as BoQua
    state "Đã huỷ" as DaHuy
    [*] --> ChuaDenHan : Tính lần kế tiếp (FR-25)
    ChuaDenHan --> DaGhi : 8:00 hoặc lúc lưu mẫu, Tự động (FR-28)
    ChuaDenHan --> ChoXacNhan : 8:00 hoặc lúc lưu mẫu, Nhắc xác nhận (FR-29)
    ChuaDenHan --> [*] : Mẫu bị xoá (BR-18)
    ChoXacNhan --> DaGhi : Ghi nhận hoặc sửa rồi ghi (FR-30)
    ChoXacNhan --> BoQua : Bỏ qua (FR-30)
    ChoXacNhan --> DaHuy : Mẫu bị xoá (BR-18)
    DaGhi --> [*]
    BoQua --> [*]
    DaHuy --> [*]
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | → Chưa đến hạn | Hệ thống (lịch tự động) tính ngày đến hạn theo chu kỳ khi tạo mẫu và sau mỗi lần đến hạn; ngày 29–31 không có → ngày cuối tháng | FRD 3.10 A6, 3.11 A3 / B2; FR-25, BR-12 |
| 2 | Chưa đến hạn → Đã ghi | Hệ thống (lịch tự động), 8:00 ngày đến hạn, mẫu chế độ Tự động: tạo giao dịch ngày = ngày đến hạn. Mẫu bắt đầu hôm nay nhưng tạo sau 8:00: ghi ngay lúc lưu mẫu, không gửi MSG-23 | FRD 3.11 A, A1b; FR-28 (BA chốt 2026-12-21, Q-22) |
| 3 | Chưa đến hạn → Chờ xác nhận | Hệ thống (lịch tự động), 8:00 ngày đến hạn, mẫu chế độ Nhắc xác nhận; gửi MSG-22. Mẫu bắt đầu hôm nay nhưng tạo sau 8:00: chuyển ngay lúc lưu mẫu, không gửi MSG-22 | FRD 3.11 B, B1b; FR-29 (BA chốt 2026-12-21, Q-22) |
| 4 | Chưa đến hạn → kết thúc | Người dùng xoá mẫu: không còn lần nào sau đó | FRD 3.10 C4; FR-27, BR-18 |
| 5 | Chờ xác nhận → Đã ghi | Người dùng bấm [Ghi nhận] hoặc sửa rồi ghi, có mạng; giao dịch ngày = ngày đến hạn | FRD 3.11 C, C2b; FR-30, BR-14 |
| 6 | Chờ xác nhận → Bỏ qua | Người dùng bấm [Bỏ qua]; không tạo giao dịch | FRD 3.11 C2a; FR-30 |
| 7 | Chờ xác nhận → Đã huỷ | Người dùng xoá mẫu khi lần này đang chờ; biến khỏi SCR-09 | FRD 3.10 C4; BR-18 (BA chốt 2026-12-20) |
| 8 | Không đổi trạng thái | Sửa mẫu chọn "Chỉ lần này" → lưu thông tin riêng cho lần gần nhất chưa ghi (Chưa đến hạn hoặc Chờ xác nhận). Mất mạng khi Ghi nhận → vẫn Chờ xác nhận. Sửa / xoá giao dịch đã ghi → lần vẫn Đã ghi | FRD 3.10 B6a, 3.11 C3a, 3.4 6a, 3.5 4b; FR-26, BR-19 |

**Chuyển bị cấm**

| # | Không được | Lý do | Mã liên quan |
|---|---|---|---|
| 1 | Chờ xác nhận → tự huỷ / tự chuyển khi quá hạn hoặc khi lần sau đã tới | Lần chờ giữ nguyên tới khi người dùng xử lý | BR-14, FR-31 |
| 2 | Đã ghi → bất kỳ trạng thái nào | Lần đã ghi không sửa được khi sửa mẫu | BR-13 |
| 3 | Đã huỷ → bất kỳ trạng thái nào | Mẫu đã xoá | BR-18 |
| 4 | Bỏ qua → Đã ghi | `[giả định]` FRD không có chức năng hoàn tác bỏ qua; người dùng có thể thêm giao dịch tay (F1.01) | — |

## Câu hỏi mở
- Không có. Q-22 đã chốt 2026-12-21 (dòng 2, 3).
