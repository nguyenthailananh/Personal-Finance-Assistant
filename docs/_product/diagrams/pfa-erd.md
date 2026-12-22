---
type: diagram-erd
feature: _product
status: draft
updated: 2026-12-22
sources:
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_product/product-scope.md
  - docs/_product/feature-list.md
---

# Personal Finance Assistant — ERD

> Xem dạng hình: [pfa-erd.html](pfa-erd.html)

ERD chung cho cả sản phẩm, đặt trong SRS mục 5 "Yêu cầu dữ liệu". Mỗi nhóm thông tin xuất hiện 1 lần dù nhiều module cùng dùng. Danh sách trường chi tiết (bắt buộc, giới hạn, định dạng) thuộc FRD.

Không vẽ, kèm lý do:

- **Báo cáo (F3.01, F3.02):** tính ra từ giao dịch, không lưu riêng.
- **File xuất dữ liệu (F3.03):** không lưu.
- **Đề xuất của AI (F2.01):** không lưu riêng; chỉ lưu "nguồn danh mục" trên giao dịch — đủ cho F2.02 học.
- **Hình riêng theo module:** chưa cần — ERD tổng đủ chỗ cho thông tin chính của mọi nhóm.
Ký hiệu (crow's foot): `‖` đúng 1 · `o|` 0 hoặc 1 · `o<` 0 hoặc nhiều · nét liền = quan hệ phụ thuộc (bên con không tồn tại riêng được, chỉ có Mẫu định kỳ — Lần định kỳ) · nét đứt = quan hệ độc lập.

## 1. ERD tổng

- **Loại:** ERD — các nhóm thông tin cả sản phẩm lưu và quan hệ (diagram-selection.md mục 1, dòng 7)
- **Phạm vi:** 4 module F1–F4 và tài khoản
- **Liên quan:** F1.01–F1.12, F2.02, F3.04, F4.01, F4.02; BR-01, BR-02, BR-04, BR-10 → BR-19; FR-43; NFR-06, NFR-09; DEC-08; Q-01, Q-05, Q-11; SRS mục 5

```mermaid
erDiagram
    TAI_KHOAN ||..o{ GIAO_DICH : "ghi"
    TAI_KHOAN ||..o{ DANH_MUC : "có bộ riêng"
    TAI_KHOAN ||..o{ MAU_DINH_KY : "tạo"
    TAI_KHOAN ||..o{ NGAN_SACH : "đặt (Q-05)"
    TAI_KHOAN ||..o{ TIN_NHAN_CHAT : "hỏi đáp"
    DANH_MUC ||..o{ GIAO_DICH : "phân loại"
    DANH_MUC ||..o{ MAU_DINH_KY : "dùng cho"
    DANH_MUC ||..o{ NGAN_SACH : "giới hạn (Q-05)"
    MAU_DINH_KY ||--o{ LAN_DINH_KY : "sinh ra"
    LAN_DINH_KY |o..o| GIAO_DICH : "ghi thành"

    TAI_KHOAN {
        string thiet_bi "1 thiết bị / tài khoản (BR-01)"
        date ngay_tao
    }
    GIAO_DICH {
        string loai "Thu hoặc Chi"
        int so_tien "1.000 đến 10 tỷ đồng"
        date ngay "không ở tương lai (BR-05)"
        string nguon_danh_muc "giữ đề xuất, tự chọn, tạo mới (BR-04)"
        string ghi_chu "tối đa 200 ký tự"
    }
    DANH_MUC {
        string ten "2 đến 30 ký tự"
        string loai "Thu hoặc Chi"
        string kieu "mặc định hoặc tự tạo (BR-15)"
        string hien_thi "ẩn hoặc hiện"
    }
    MAU_DINH_KY {
        string chu_ky "mỗi 1 ngày, tuần, tháng, năm"
        string che_do "Tự động hoặc Nhắc xác nhận (BR-10)"
        date ngay_bat_dau
        int so_tien
    }
    LAN_DINH_KY {
        date ngay_den_han "29 đến 31 lùi về cuối tháng (BR-12)"
        string trang_thai "Chưa đến hạn, Chờ xác nhận, Đã ghi, Bỏ qua, Đã huỷ"
    }
    NGAN_SACH {
        string thang "giả định, chờ Q-05"
        int han_muc
    }
    TIN_NHAN_CHAT {
        string cau_hoi
        string cau_tra_loi
        datetime thoi_diem
    }
```

| # | Nhóm thông tin | Ý nghĩa | Module ghi | Module đọc | Mã liên quan |
|---|---|---|---|---|---|
| 1 | Tài khoản | Người dùng đã đăng ký; mọi thông tin khác thuộc 1 tài khoản; các giới hạn tính theo tài khoản | Đăng nhập (Q-01) | Mọi module | BR-01, BR-17, DEC-08, Q-01 |
| 2 | Giao dịch | 1 khoản thu / chi; có đúng 1 danh mục cùng loại; kèm nguồn danh mục; ảnh hoá đơn (≤ 1) | F1 | F2 (học), F3 (báo cáo), F4 (trả lời) | BR-02, BR-04, BR-05, BR-07, BR-17 |
| 3 | Danh mục | Mỗi tài khoản có bộ riêng: bộ mặc định (10 Chi, 5 Thu) tạo sẵn khi đăng ký + tối đa 50 danh mục tự tạo | F1 | F2, F3 | BR-15, BR-16, BR-17, DEC-09 |
| 4 | Mẫu giao dịch định kỳ | Thông tin giao dịch mẫu (không có ảnh) + chu kỳ mỗi 1 ngày / tuần / tháng / năm, không có ngày kết thúc + chế độ; tối đa 20 / tài khoản | F1 | F1 | BR-10, BR-12, BR-13, BR-17, BR-18 |
| 5 | Lần định kỳ | Mỗi lần đến hạn của 1 mẫu; "Đã ghi" tạo ra 1 giao dịch; lần đang "Chờ xác nhận" chuyển sang "Đã huỷ" khi mẫu bị xoá | F1 | F1 | BR-11, BR-14, BR-18, BR-19 |
| 6 | Ngân sách | Hạn mức chi theo danh mục / tháng `[giả định]` | F3 | F3, F4 | F3.04, Q-05 |
| 7 | Tin nhắn chat | Câu hỏi và câu trả lời của chatbot, lưu theo tài khoản để xem lại; giữ tới khi xoá tài khoản (NFR-09) | F4 | F4 | F4.01, F4.02, FR-43, NFR-09 |

| Quan hệ | Bội số | Lý do |
|---|---|---|
| Danh mục — Giao dịch | Mỗi giao dịch đúng 1 danh mục; 1 danh mục nhiều giao dịch | Danh mục bắt buộc (BR-02); xoá danh mục tự tạo phải chuyển giao dịch sang danh mục khác (BR-16) |
| Danh mục — Mẫu định kỳ | Mỗi mẫu đúng 1 danh mục | Như giao dịch; xoá danh mục cũng chuyển mẫu (BR-16) |
| Mẫu định kỳ — Lần định kỳ | 1 mẫu nhiều lần | Mỗi ngày đến hạn 1 lần |
| Lần định kỳ — Giao dịch | Mỗi lần 0 hoặc 1 giao dịch; mỗi giao dịch thuộc tối đa 1 lần | Chỉ lần "Đã ghi" tạo giao dịch; giao dịch nhập tay không thuộc lần nào. Sửa / xoá giao dịch không đổi mẫu (BR-19) |
| Tài khoản — Danh mục | 1 tài khoản nhiều danh mục, kể cả bộ mặc định | Đã chốt: danh mục mặc định thuộc từng tài khoản, vì mỗi người đổi tên / ẩn riêng (BR-15) |

## Câu hỏi mở

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? (nhóm Tài khoản)
- [ ] Q-05: Finance Analytics có chức năng đặt ngân sách không? (nhóm Ngân sách)
- [ ] Q-11: Quy định bảo vệ dữ liệu cá nhân nào của Việt Nam áp dụng? Đã chốt: dữ liệu giữ tới khi xoá tài khoản, xoá tài khoản thì xoá hết dữ liệu trong ≤ 30 ngày (NFR-09). (áp cho mọi nhóm)
