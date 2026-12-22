---
type: diagram-sequence
feature: expense-tracking
status: draft
updated: 2026-12-22
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_product/srs/pfa-srs.md
---

# Expense Tracking — Sequence

> Xem dạng hình: [expense-tracking-sequence.html](expense-tracking-sequence.html)

Ký hiệu (UML 2.5): hình người = người dùng · mũi tên đặc `→` = gọi có chờ · mũi tên hở = gửi không chờ (app làm tiếp ngay) · nét đứt = trả lời · khung `alt` = các trường hợp, điều kiện hiện trong [ ] · số đầu tin nhắn = thứ tự.

## 1. F2.01 Đề xuất danh mục

- **Loại:** sequence — gọi Dịch vụ AI, chờ tối đa 3 giây, có hết giờ và trả lời không hợp lệ (diagram-selection.md mục 1, dòng 5)
- **Phạm vi:** bắt đầu khi người dùng mở ô danh mục ở SCR-02 / SCR-08 … kết thúc khi danh mục được chọn và ghi nguồn danh mục
- **Liên quan:** F2.01, F1.07, FRD mục 3.12; FR-33, FR-34; BR-03, BR-04; MSG-21; NFR-07

```mermaid
sequenceDiagram
    autonumber
    actor U as Người dùng
    participant A as App
    participant AI as Dịch vụ AI
    U->>A: Mở ô danh mục
    alt Ô đã có danh mục (BR-03)
        A-->>U: SCR-03 chỉ có danh sách
    else Ô đang trống
        A-)AI: Gửi loại, số tiền, ghi chú (NFR-07)
        A-->>U: Mở SCR-03 với danh sách, chờ đề xuất
        alt Trả lời trong 3 giây (BR-03)
            AI-->>A: 1 danh mục đề xuất
            alt Đang hiện và cùng loại
                A-->>U: Hiện đề xuất ở đầu danh sách
            else Không hợp lệ
                A-->>U: Hiện MSG-21
            end
        else Quá 3 giây hoặc lỗi (FR-34)
            A-->>U: Hiện MSG-21, bỏ qua trả lời đến muộn
        end
    end
    alt Giữ đề xuất
        U->>A: Chọn danh mục đề xuất
        A-->>U: Điền ô, nguồn "Giữ đề xuất"
    else Chọn danh mục có sẵn khác
        U->>A: Chọn danh mục
        A-->>U: Điền ô, nguồn "Tự chọn"
    else Tạo danh mục mới (F1.08)
        U->>A: Tạo và lưu danh mục mới
        A-->>U: Điền ô, nguồn "Tạo mới"
    end
```

| # | Tin nhắn / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Mở ô danh mục | Ở SCR-02 (giao dịch) hoặc SCR-08 (mẫu định kỳ); kể cả khi chưa có ghi chú | FRD 3.12 bước 1 |
| 2 | Ô đã có danh mục | Không hỏi Dịch vụ AI | FRD 3.12 bước 1a; BR-03 |
| 3 | Gửi cho Dịch vụ AI | Gửi không chờ — danh sách hiện ngay. Chỉ loại, số tiền, ghi chú — không gửi ảnh, tên, email, số điện thoại | FRD 3.12 bước 2; FR-33, NFR-07 |
| 4 | Chờ tối đa 3 giây | Danh sách hiện ngay; đề xuất đến trong 3 giây thì chèn lên đầu | FRD 3.12 bước 3–4; BR-03 |
| 5–7 | Kiểm tra đề xuất | Phải là danh mục đang hiện, cùng loại với form, có trong bộ danh mục của tài khoản; không hợp lệ → như hết giờ | FRD 3.12 bước 5, 5a (BA chốt 2026-12-20) |
| 8 | Quá 3 giây hoặc lỗi | Hiện MSG-21; trả lời đến muộn bị bỏ qua; người dùng vẫn chọn và lưu bình thường | FRD 3.12 bước 4a; FR-34 |
| 9–14 | Nguồn danh mục | Giữ đề xuất / Tự chọn / Tạo mới — ghi khi lưu giao dịch | FRD 3.12 bước 6, 6a, 6b; BR-04 |

## Câu hỏi mở

- Không có.
