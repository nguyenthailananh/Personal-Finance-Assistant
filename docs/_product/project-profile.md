---
type: project-profile
feature: _shared
status: draft
updated: 2026-12-22
sources:
  - docs/_product/product-scope.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
---

# Project Profile — Personal Finance Assistant

## 1. Tổng quan sản phẩm

| | |
|---|---|
| **Tên** | Personal Finance Assistant |
| **Loại** | Ứng dụng quản lý tài chính cá nhân có AI hỗ trợ |
| **Nền tảng** | App mobile |
| **Thị trường** | Việt Nam |
| **Tiền tệ** | Chỉ VND |
| **Ngôn ngữ giao diện** | Tiếng Việt |

## 2. Vấn đề thị trường

- Người dùng cá nhân không quản lý được các khoản chi; cuối tháng không biết tiền đã đi đâu.
- Ghi chép thủ công (sổ tay, Excel) tốn công, dễ quên, nên thường bỏ dở sau vài ngày — dữ liệu không đủ để nhìn ra thói quen chi tiêu.
- Phân loại từng khoản chi bằng tay là bước gây ngại nhất khi nhập.

## 3. Người dùng mục tiêu

| Nhóm người dùng | Gọi trong tài liệu | Đặc điểm | Nhu cầu chính |
|---|---|---|---|
| Người dùng cá nhân | "người dùng" / "user" | Đi làm, có thu nhập hằng tháng, chi tiêu lặt vặt hằng ngày; không phải hộ kinh doanh hay doanh nghiệp | Ghi thu chi nhanh, biết tiền đi đâu, được gợi ý để chi tiêu hợp lý hơn |

- **Quy mô dự kiến:** khoảng 1.000 user (giả định).
- Không có vai trò quản trị trong phạm vi hiện tại.

## 4. Điểm khác biệt

- **AI đề xuất danh mục ngay khi nhập** — giảm bước gây ngại nhất; người dùng chỉ cần giữ hoặc đổi đề xuất.
- **Chatbot hỏi đáp tài chính bằng tiếng Việt** — hỏi bằng lời thay vì tự đọc báo cáo.
- **Nhập nhanh:** mục tiêu ≤ 15 giây cho 1 giao dịch; giao dịch định kỳ tự ghi.

## 5. Các module

| Module | Mô tả |
|---|---|
| Expense Tracking | Ghi, xem, sửa, xoá giao dịch thu/chi; giao dịch định kỳ; quản lý danh mục |
| AI Categorization | Đề xuất danh mục cho giao dịch khi ô danh mục trống |
| Finance Analytics | Báo cáo thu/chi theo kỳ, theo danh mục; xuất dữ liệu |
| AI Chatbot | Trả lời câu hỏi của người dùng về tài chính của họ |

Luồng tổng giữa các module: [product-scope.md](product-scope.md).

## 6. Ràng buộc chung

| Ràng buộc | Nguồn |
|---|---|
| Bắt buộc đăng nhập; mỗi tài khoản chỉ dùng trên 1 thiết bị | DEC-08, BR-01 (Expense Tracking) |
| Chỉ dùng khi có mạng, không có chế độ offline | DEC-08 |
| Chỉ VND, không nhiều loại tiền tệ | Discovery Expense Tracking |
| Chỉ app mobile | Discovery Expense Tracking |

## 7. Dịch vụ bên ngoài

| Dịch vụ | Mục đích |
|---|---|
| Dịch vụ AI | Đề xuất danh mục giao dịch (AI Categorization); trả lời câu hỏi (AI Chatbot) |
| Dịch vụ thông báo đẩy | Nhắc / báo giao dịch định kỳ lúc 8:00 |

## 8. Đối thủ

Giá tham khảo tại ngày tra cứu (2026-12-13), có thể khác theo khu vực và khuyến mãi.

| Sản phẩm | Thị trường | Mạnh về | Mô hình thu phí | Nguồn |
|---|---|---|---|---|
| Sổ Thu Chi MISA (MISA MoneyKeeper) | Việt Nam | App nội địa, giao diện tiếng Việt, đồng bộ số dư ngân hàng | Miễn phí + Premium: 25.000đ/tháng, 149.000đ/năm, 699.000đ trọn đời | [App Store VN](https://apps.apple.com/vn/app/s%E1%BB%95-thu-chi-misa-qu%E1%BA%A3n-l%C3%BD-ti%E1%BB%81n/id865818973?l=vi), [moneykeeper.misa.vn](https://moneykeeper.misa.vn/) |
| Money Lover | Việt Nam + quốc tế | Giao dịch định kỳ tự ghi; tạo danh mục ngay khi nhập; xoá có xác nhận | Miễn phí + Premium (gói trọn đời 19,99 USD trên App Store Mỹ; dùng thử 14 ngày) | [App Store](https://apps.apple.com/us/app/id486312413?l=en-us), [Help Center](https://moneylover.zendesk.com/hc/en-us/articles/35836986998809-Premium-Main-features-and-purchase-instructions) |
| Wallet by BudgetBakers | Quốc tế | Định kỳ Tự động / Thủ công; tự nhận ra khoản lặp lại | Miễn phí (giới hạn) + Premium theo tháng / năm / trọn đời; giá khác nhau theo khu vực — chưa xác minh giá hiện hành | [Support](https://support.budgetbakers.com/hc/en-us/articles/7151349344018), [TechRadar](https://www.techradar.com/reviews/wallet-finance-management) |
| YNAB | Quốc tế (chủ yếu Mỹ) | Phương pháp lập ngân sách; sửa định kỳ chỉ ảnh hưởng các lần sau | Thuê bao: 14,99 USD/tháng hoặc 109 USD/năm; dùng thử 34 ngày | [Penny Hoarder](https://www.thepennyhoarder.com/budgeting/ynab-review/), [Costbench](https://costbench.com/software/personal-finance/ynab/) |
| Quicken | Quốc tế (chủ yếu Mỹ) | Sửa định kỳ "chỉ lần này / lần này và các lần sau" | Thuê bao: Classic 47,88–131,88 USD/năm theo gói (bảng giá 2024); Simplifi 71,88 USD/năm giá gốc | [Quicken 2024 Price Change](https://quicken.com/support/2024-quicken-price-change), [Capterra](https://capterra.com/p/151854/Quicken/pricing/) |
| Copilot Money | Mỹ (iOS) | AI phân loại, học từ lần user sửa danh mục | Thuê bao; nguồn mâu thuẫn (95 USD/năm trên App Store, 109 USD/năm ở một số bài 2026) — chưa xác minh | [App Store](https://apps.apple.com/us/app/id1447330651), [Penny Hoarder](https://www.thepennyhoarder.com/budgeting/budgeting-copilot-money-review/) |
| Monarch Money | Mỹ | AI đọc hoá đơn / đơn hàng để gán danh mục; 1 gói dùng chung cho 2 người | Thuê bao: 14,99 USD/tháng hoặc 99,99 USD/năm | [monarch.com/pricing](https://monarch.com/pricing), [Costbench](https://costbench.com/compare/monarch-money-vs-copilot-money/) |

**Nhận xét:**
- App Việt Nam (MISA, Money Lover) dùng mô hình **miễn phí + Premium**, giá thấp (MISA 149.000đ/năm). App Mỹ chủ yếu **chỉ thu phí thuê bao**, khoảng 95–110 USD/năm.
- AI phân loại giao dịch hiện chủ yếu có ở app Mỹ (Copilot, Monarch); hai app Việt Nam trong bảng chưa thấy nhấn mạnh tính năng này (chưa xác minh đầy đủ).

## 9. Câu hỏi mở cấp dự án

Bảng theo dõi mọi câu hỏi mở của dự án (mã đánh số liên tục). Chi tiết nằm ở tài liệu ghi trong cột "Nằm ở tài liệu".

| Mã | Câu hỏi | Trạng thái | Nằm ở tài liệu | Kết quả |
|---|---|---|---|---|
| Q-01 | Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? | Mở | [Discovery Expense Tracking](../expense-tracking/discovery/expense-tracking-discovery.md) | |
| Q-02 | Bộ danh mục mặc định gồm những gì? | Đã đóng | [Discovery Expense Tracking](../expense-tracking/discovery/expense-tracking-discovery.md) | DEC-09 |
| Q-03 | Ngưỡng tỷ lệ giữ đề xuất AI là bao nhiêu? | Đã đóng | [Discovery Expense Tracking](../expense-tracking/discovery/expense-tracking-discovery.md) | ≥ 70% (chỉ số thành công) |
| Q-04 | Có giới hạn số giao dịch mỗi ngày không? | Đã đóng | [Discovery Expense Tracking](../expense-tracking/discovery/expense-tracking-discovery.md) | DEC-10, BR-17 |
| Q-05 | Finance Analytics có chức năng đặt ngân sách theo danh mục / theo tháng không? | Mở | [Product Scope](product-scope.md) | |
| Q-06 | AI Chatbot có cho phép thêm giao dịch bằng cách chat không, hay chỉ hỏi đáp? | Mở | [Product Scope](product-scope.md) | |
| Q-07 | App thu phí theo mô hình nào (miễn phí hoàn toàn / miễn phí + Premium / thuê bao)? | Mở | Project Profile | |
| Q-08 | Con số hiệu năng (danh sách / lọc / tìm ≤ 2 giây, báo kết quả lưu ≤ 2 giây, xử lý định kỳ trong 8:00–8:15) có đồng ý không? | Đã đóng | [SRS](srs/pfa-srs.md) | Đồng ý cả 3 con số — NFR-02, NFR-03, NFR-05 (BA chốt 2026-12-17) |
| Q-09 | App cần dùng được 24/7 không; bảo trì phải báo trước bao lâu? | Đã đóng | [SRS](srs/pfa-srs.md) | 24/7, báo trước bảo trì ≥ 24 giờ — NFR-04 (BA chốt 2026-12-17) |
| Q-10 | Thông tin nào được gửi cho dịch vụ AI (đề xuất: loại, số tiền, ghi chú; không gửi ảnh và thông tin cá nhân)? | Đã đóng | [SRS](srs/pfa-srs.md) | Loại, số tiền, ghi chú; câu hỏi chat + số liệu cần trả lời; không gửi ảnh, thông tin cá nhân — NFR-07 (BA chốt 2026-12-17) |
| Q-11 | Giữ dữ liệu bao lâu, xoá tài khoản thì xoá dữ liệu trong bao lâu; quy định bảo vệ dữ liệu cá nhân nào của Việt Nam áp dụng? | Mở | [SRS](srs/pfa-srs.md) | Đã chốt một phần: xoá tài khoản thì xoá hết dữ liệu trong ≤ 30 ngày (NFR-09); còn mở phần quy định pháp luật áp dụng |
| Q-12 | App chạy trên nền tảng nào (iOS / Android) và từ phiên bản hệ điều hành nào? | Đã đóng | [SRS](srs/pfa-srs.md) | iOS và Android, 3 phiên bản hệ điều hành gần nhất — NFR-11 (BA chốt 2026-12-17) |
| Q-13 | Giao dịch do định kỳ ghi có tính vào giới hạn 200 giao dịch / ngày (BR-17) không? | Đã đóng | [SRS](srs/pfa-srs.md) | Không tính — BR-17, FR-08 (BA chốt 2026-12-17) |
| Q-14 | Mẫu định kỳ dùng danh mục mặc định đã bị ẩn — đến hạn có vẫn ghi với danh mục đó không? | Đã đóng | [SRS](srs/pfa-srs.md) | Vẫn ghi với danh mục đó — FR-22 (BA chốt 2026-12-17) |
| Q-15 | Lọc không có kết quả thì hiện thông báo gì — dùng chung MSG-27 không? | Đã đóng | [SRS](srs/pfa-srs.md) | Dùng chung MSG-27 — FR-10 (BA chốt 2026-12-17) |
| Q-16 | Thế nào là "khoản chi lặp lại" để gợi ý tạo giao dịch định kỳ? | Mở | [SRS](srs/pfa-srs.md) | |
| Q-17 | Xoá danh mục tự tạo chưa có giao dịch / mẫu định kỳ có hỏi xác nhận không? (đề xuất: có, như MSG-20) | Đã đóng | [User flow Expense Tracking](../expense-tracking/diagrams/expense-tracking-userflow.md) | Có, hỏi bằng MSG-28 — FR-20 (BA chốt 2026-12-17) |
| Q-18 | Chatbot không nhận được câu trả lời từ dịch vụ AI thì app làm gì? | Đã đóng | [SRS](srs/pfa-srs.md) (FR-42, MSG-09) | Báo "chưa trả lời được, vui lòng thử lại", giữ câu hỏi để gửi lại (BA chốt 2026-12-17) |
| Q-19 | Chatbot có lưu lịch sử hỏi đáp không? | Đã đóng | [SRS](srs/pfa-srs.md) (FR-43) | Có, lưu theo tài khoản để xem lại; thời gian giữ theo Q-11 (BA chốt 2026-12-17) |
| Q-20 | Sửa mẫu định kỳ mà đổi chu kỳ, chế độ hoặc ngày bắt đầu thì có hỏi "Chỉ lần này / Lần này và các lần sau" không? (đề xuất: không hỏi, áp dụng từ lần tới) | Đã đóng | [FRD Expense Tracking](../expense-tracking/frd/expense-tracking-frd.md) (F1.10) | Không hỏi; áp dụng cho các lần chưa đến hạn, lần đang chờ giữ nguyên, lần tới tính lại theo chu kỳ mới — FR-26, BR-13 (BA chốt 2026-12-21) |
| Q-21 | Tháng đang xem chưa có giao dịch nhưng tài khoản đã có giao dịch ở tháng khác thì danh sách hiện gì? (đề xuất: danh sách trống, tổng 0 đ, không thông báo) | Đã đóng | [FRD Expense Tracking](../expense-tracking/frd/expense-tracking-frd.md) (F1.02) | Danh sách trống, tổng thu / chi 0 đ, không thông báo — FR-09 (BA chốt 2026-12-21) |
| Q-22 | Mẫu định kỳ có ngày bắt đầu là hôm nay nhưng tạo sau 8:00 thì lần đầu là hôm nay hay kỳ kế tiếp? | Đã đóng | [FRD Expense Tracking](../expense-tracking/frd/expense-tracking-frd.md) (F1.10, F1.11) | Lần đầu là hôm nay, xử lý ngay lúc lưu mẫu (Tự động: ghi; Nhắc xác nhận: vào "Chờ xác nhận"), không gửi thông báo đẩy — FR-23, FR-28, FR-29 (BA chốt 2026-12-21) |
| Q-24 | Đổi tháng đang xem ở đâu — chỉ trong Bộ lọc (SCR-05), hay thêm nút ‹ › chuyển tháng ngay trên SCR-01? (đề xuất: chỉ trong Bộ lọc) | Mở | [Wireframe Expense Tracking](../expense-tracking/wireframes/expense-tracking-flow-2.md) (SCR-01) | |
| Q-25 | Lọc theo danh mục chọn 1 hay nhiều danh mục? Danh sách danh mục có đổi theo loại Thu / Chi đang chọn không? (đề xuất: chọn nhiều; chỉ hiện danh mục cùng loại, "Tất cả" hiện cả hai nhóm) | Mở | [Wireframe Expense Tracking](../expense-tracking/wireframes/expense-tracking-flow-2.md) (SCR-05) | |
| Q-26 | Nút "Lọc" có hiện số điều kiện đang lọc, vd "Lọc (2)", không? (đề xuất: có) | Mở | [Wireframe Expense Tracking](../expense-tracking/wireframes/expense-tracking-flow-2.md) (SCR-01) | |
| Q-27 | Bộ lọc có nút "Xoá lọc" đưa về mặc định không? (đề xuất: có, chưa áp dụng cho tới khi bấm "Áp dụng") | Mở | [Wireframe Expense Tracking](../expense-tracking/wireframes/expense-tracking-flow-2.md) (SCR-05) | |
