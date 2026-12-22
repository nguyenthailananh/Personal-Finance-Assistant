---
type: diagram-state
feature: expense-tracking
status: draft
updated: 2026-12-22
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_product/srs/pfa-srs.md
  - docs/_product/diagrams/pfa-erd.md
---

# Expense Tracking — State

> Xem dạng hình: [expense-tracking-state.html](expense-tracking-state.html)

Ký hiệu (UML 2.5): ● bắt đầu · ◉ kết thúc · ô bo góc = trạng thái · nhãn mũi tên = sự kiện [điều kiện] / việc làm.

## 1. Lần định kỳ

- **Loại:** state — đối tượng có 5 trạng thái, có chuyển bị cấm cần ghi rõ (diagram-selection.md mục 1, dòng 4)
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
    ChuaDenHan --> DaGhi : Đến hạn [Tự động] / tạo giao dịch (FR-28)
    ChuaDenHan --> ChoXacNhan : Đến hạn [Nhắc xác nhận] / gửi MSG-22 (FR-29)
    ChuaDenHan --> [*] : Xoá mẫu (BR-18)
    ChoXacNhan --> DaGhi : Bấm Ghi nhận [có mạng] / tạo giao dịch (FR-30)
    ChoXacNhan --> BoQua : Bấm Bỏ qua (FR-30)
    ChoXacNhan --> DaHuy : Xoá mẫu / ẩn khỏi SCR-09 (BR-18)
    DaGhi --> [*]
    BoQua --> [*]
    DaHuy --> [*]
```

| # | Chuyển | Sự kiện | Điều kiện | Việc làm | Ai gây ra | Mã liên quan |
|---|---|---|---|---|---|---|
| 1 | ● → Chưa đến hạn | Tính lần kế tiếp: khi tạo mẫu và sau mỗi lần đến hạn | — | Ngày đến hạn theo chu kỳ; ngày 29–31 không có → ngày cuối tháng | Hệ thống (lịch tự động) | FRD 3.10 A6, 3.11 A3 / B2; FR-25, BR-12 |
| 2 | Chưa đến hạn → Đã ghi | Đến hạn: 8:00 ngày đến hạn, hoặc lúc lưu mẫu bắt đầu hôm nay nhưng tạo sau 8:00 | Mẫu chế độ Tự động | Tạo giao dịch ngày = ngày đến hạn; gửi MSG-23 (trừ khi chuyển lúc lưu mẫu) | Hệ thống (lịch tự động) | FRD 3.11 A, A1b; FR-28 (BA chốt 2026-12-21, Q-22) |
| 3 | Chưa đến hạn → Chờ xác nhận | Đến hạn: như dòng 2 | Mẫu chế độ Nhắc xác nhận | Gửi MSG-22 (trừ khi chuyển lúc lưu mẫu) | Hệ thống (lịch tự động) | FRD 3.11 B, B1b; FR-29 (BA chốt 2026-12-21, Q-22) |
| 4 | Chưa đến hạn → ◉ | Xoá mẫu | — | Không còn lần nào sau đó | Người dùng | FRD 3.10 C4; FR-27, BR-18 |
| 5 | Chờ xác nhận → Đã ghi | Bấm [Ghi nhận] hoặc sửa rồi ghi | Có mạng | Tạo giao dịch ngày = ngày đến hạn | Người dùng | FRD 3.11 C, C2b; FR-30, BR-14 |
| 6 | Chờ xác nhận → Bỏ qua | Bấm [Bỏ qua] | — | Không tạo giao dịch | Người dùng | FRD 3.11 C2a; FR-30 |
| 7 | Chờ xác nhận → Đã huỷ | Xoá mẫu khi lần này đang chờ | — | Lần biến khỏi SCR-09 | Người dùng | FRD 3.10 C4; BR-18 (BA chốt 2026-12-20) |
| 8 | Đã ghi / Bỏ qua / Đã huỷ → ◉ | — | — | Trạng thái cuối | — | |

Không đổi trạng thái: sửa mẫu chọn "Chỉ lần này" → lưu thông tin riêng cho lần gần nhất chưa ghi (Chưa đến hạn hoặc Chờ xác nhận); mất mạng khi Ghi nhận → vẫn Chờ xác nhận; sửa / xoá giao dịch đã ghi → lần vẫn Đã ghi (FRD 3.10 B6a, 3.11 C3a, 3.4 6a, 3.5 4b; FR-26, BR-19).

**Chuyển bị cấm**

| # | Không được | Lý do | Mã liên quan |
|---|---|---|---|
| 1 | Chờ xác nhận → tự huỷ / tự chuyển khi quá hạn hoặc khi lần sau đã tới | Lần chờ giữ nguyên tới khi người dùng xử lý | BR-14, FR-31 |
| 2 | Đã ghi → bất kỳ trạng thái nào | Lần đã ghi không sửa được khi sửa mẫu | BR-13 |
| 3 | Đã huỷ → bất kỳ trạng thái nào | Mẫu đã xoá | BR-18 |
| 4 | Bỏ qua → Đã ghi | `[giả định]` FRD không có chức năng hoàn tác bỏ qua; người dùng có thể thêm giao dịch tay (F1.01) | — |

## Câu hỏi mở

- Không có. Q-22 đã chốt 2026-12-21 (dòng 2, 3).
