---
type: glossary
status: draft
updated: 2026-12-20
links: []
---

# Glossary — Thuật ngữ

> Dùng làm chuẩn dịch cho bản tiếng Anh (`.claude/rules/bilingual-docs.md`). Thuật ngữ mới → thêm vào cả 2 bản.

| Thuật ngữ (VI) | Thuật ngữ (EN) | Định nghĩa | Ghi chú |
|---|---|---|---|
| Giao dịch | Transaction | Một khoản thu hoặc chi được ghi nhận | |
| Khoản thu | Income | Tiền vào: lương, thưởng... | |
| Khoản chi | Expense | Tiền ra | |
| Danh mục | Category | Nhóm phân loại giao dịch (Ăn uống, Di chuyển, Lương...) | |
| Danh mục mặc định | Default category | Danh mục hệ thống tạo sẵn | |
| Danh mục tự tạo | Custom category | Danh mục do user tạo | |
| Ví / nguồn tiền | Wallet / Payment source | Tiền mặt, thẻ, ví điện tử | |
| Giao dịch định kỳ | Recurring transaction | Giao dịch lặp lại theo chu kỳ | |
| Đề xuất danh mục (AI) | AI category suggestion | Danh mục AI gợi ý cho giao dịch | |
| Tài khoản | Account | Người dùng đã đăng ký; mọi thông tin thuộc 1 tài khoản | ERD: `TAI_KHOAN` |
| Mẫu giao dịch định kỳ | Recurring template | Thông tin giao dịch mẫu + chu kỳ + chế độ, dùng để tạo giao dịch định kỳ | ERD: `MAU_DINH_KY` |
| Lần định kỳ | Recurring occurrence | Một lần đến hạn của mẫu định kỳ, có trạng thái | ERD: `LAN_DINH_KY` |
| Nguồn danh mục | Category source | Danh mục của giao dịch được chọn thế nào: giữ đề xuất AI / tự chọn / tạo mới | BR-04 |
| Ngân sách | Budget | Hạn mức chi theo danh mục / tháng | Chờ Q-05; ERD: `NGAN_SACH` |
| Tin nhắn chat | Chat message | Một câu hỏi và câu trả lời của chatbot, lưu theo tài khoản | ERD: `TIN_NHAN_CHAT` |
| BA | Business Analyst | Chuyên viên phân tích nghiệp vụ | |
| SRS | Software Requirements Specification | Đặc tả yêu cầu phần mềm | |
| FRD | Functional Requirements Document | Tài liệu yêu cầu chức năng | |
| CR | Change Request | Yêu cầu thay đổi sau khi tài liệu đã chốt | |
| User story | User story | Mô tả một kết quả người dùng muốn: "Là … tôi muốn … để …" | Mã `US-xx` |
| Tiêu chí chấp nhận | Acceptance criteria | Điều kiện để chấp nhận một story là xong, viết Given / When / Then | Mã `AC-n` |
| Chờ xác nhận | Awaiting confirmation | Trạng thái lần định kỳ chế độ Nhắc xác nhận đã đến hạn, chờ người dùng Ghi nhận / Bỏ qua | BR-14 |
| Đã huỷ (lần định kỳ) | Cancelled (recurring occurrence) | Trạng thái của lần đang "Chờ xác nhận" khi mẫu định kỳ bị xoá; không tạo giao dịch | BR-18 |

## Mã định danh

Mã giữ nguyên qua mọi tài liệu (Discovery, SRS, User Story, Test case, CR) để truy vết. Đánh số tiếp nối trong toàn dự án.

| Mã | Ý nghĩa | Ví dụ |
|---|---|---|
| F{m}.{nn} | Mã chức năng trong Feature List: số module + số thứ tự; đã cấp không đánh lại | F1.01: Thêm giao dịch |
| BR-xx | Quy tắc nghiệp vụ (Business Rule) | BR-02: Danh mục bắt buộc và phải cùng loại với giao dịch (Thu/Chi) |
| MSG-xx | Thông báo hiển thị trên app: 01–09 lỗi, 10–19 thành công, 20–29 thông tin | MSG-10: "Đã lưu giao dịch thành công" |
| Q-xx | Câu hỏi mở — điều chưa biết, chưa chốt; trả lời xong thường thành DEC hoặc BR | Q-01: Đăng nhập thuộc module nào? |
| DEC-xx | Quyết định đã chốt, kèm lý do và phương án đã bỏ | DEC-04: Xoá giao dịch là xoá hẳn, có hỏi xác nhận |
| FR-xx | Yêu cầu chức năng (SRS); đánh số liên tục toàn sản phẩm, mỗi FR trỏ 1 chức năng F | FR-05: Lưu giao dịch hợp lệ và hiện MSG-10 |
| NFR-xx | Yêu cầu phi chức năng (SRS), đo / kiểm được; đánh số liên tục | NFR-01: Thêm xong 1 giao dịch trong ≤ 15 giây |
| SCR-xx | Mã màn hình (Screen), cấp ở user flow (`/diagram-userflow`), đánh số theo feature; wireframe, FRD, test case dùng lại | SCR-02: Thêm / sửa giao dịch |
| US-xx | User story (`/user-story`); đánh số liên tục toàn sản phẩm, mỗi story trỏ ≥ 1 FR | US-01: Ghi một khoản thu / chi |
| AC-n | Tiêu chí chấp nhận của một story, đánh số trong từng story; nhắc ở tài liệu khác viết kèm story | US-01 AC-3: Số tiền trống / ngoài khoảng → MSG-01, MSG-02 |
| TC-xxx | Test case (`/test-cases`); 3 chữ số, đánh số liên tục toàn sản phẩm, đã cấp không đánh lại / dùng lại | TC-005: Báo lỗi khi để trống số tiền |
