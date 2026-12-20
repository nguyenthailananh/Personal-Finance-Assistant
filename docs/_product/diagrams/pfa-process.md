---
type: diagram-process
feature: _product
status: draft
updated: 2026-12-20
sources:
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_product/srs/pfa-srs.md
---

# Personal Finance Assistant — Quy trình nghiệp vụ tổng

> Xem dạng hình: [pfa-process.html](pfa-process.html) — trang HTML có nút tải file `.bpmn` (mở bằng Camunda Modeler / Bizagi / bpmn.io).

Sơ đồ tổng cấp sản phẩm, đặt trong SRS mục 2.1. Không vẽ ở đây, kèm lý do:

- **Sửa / xoá giao dịch, quản lý danh mục:** luồng chi tiết của từng chức năng — đã có ở [expense-tracking-flows.md](../../expense-tracking/diagrams/expense-tracking-flows.md) (nguồn cho FRD).
- **Xuất dữ liệu (F3.03):** 1 bước, không rẽ nhánh.
- **Lỗi nhập liệu (MSG-01 → MSG-04, MSG-06 → MSG-08), giới hạn 200 giao dịch / ngày:** thuộc FRD; ở đây chỉ vẽ nhánh lỗi làm đổi hướng quy trình.

## 1. Ghi giao dịch có AI đề xuất

- **Loại:** BPMN — quy trình tổng qua 3 vai trò (diagram-selection.md mục 1, dòng 2b)
- **Phạm vi:** từ lúc người dùng có khoản thu / chi tới khi giao dịch được lưu (và dịch vụ AI cập nhật cách đề xuất), hoặc không lưu được vì mất mạng
- **Liên quan:** F1.01, F1.07, F2.01, F2.02; FR-05, FR-06, FR-17, FR-33 → FR-35; BR-03, BR-04, BR-06; DEC-03, DEC-11; MSG-05, MSG-10, MSG-21; NFR-07; Q-01

```bpmn
pool "Personal Finance Assistant"
lane U "Người dùng"
lane A "App"
lane AI "Dịch vụ AI"

U: start S "Có khoản thu / chi"
U: user T1 "Đăng nhập (Q-01)"
U: user T2 "Nhập giao dịch (F1.01)"
A: xor G1 "Ô danh mục trống?"
A: service T3 "Gửi loại, số tiền, ghi chú"
AI: service T4 "Đề xuất 1 danh mục (F2.01)"
A: xor G2 "Trả lời trong 3 giây?"
A: service T5 "Hiện đề xuất đầu danh sách"
A: service T6 "Hiện danh sách kèm MSG-21"
A: xor G3
U: user T7 "Chọn danh mục, bấm Lưu"
A: xor G4 "Có mạng?"
A: end E3 "Không lưu, báo MSG-05"
A: service T8 "Lưu giao dịch và nguồn danh mục"
A: and P1
A: end E1 "Đã lưu (MSG-10)"
AI: service T9 "Học từ nguồn danh mục [giả định]"
AI: end E2 "Đã cập nhật cách đề xuất"

S -> T1
T1 -> T2
T2 -> G1
G1 -> T3 "Có"
G1 -> G3 "Không"
T3 -> T4
T4 -> G2
G2 -> T5 "Có"
G2 -> T6 "Không"
T5 -> G3
T6 -> G3
G3 -> T7
T7 -> G4
G4 -> T8 "Có"
G4 -> E3 "Không"
T8 -> P1
P1 -> E1
P1 -> T9
T9 -> E2
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Đăng nhập | Bắt buộc đăng nhập, 1 thiết bị / tài khoản; thuộc module nào còn chờ Q-01 | DEC-08, BR-01, Q-01 |
| 2 | Nhập giao dịch | Loại, số tiền, ngày, ghi chú, ảnh; lỗi nhập liệu xử lý ở FRD | F1.01, FR-01 → FR-04 |
| 3 | Ô danh mục trống? | Chỉ hỏi dịch vụ AI khi ô danh mục trống; ô đã có danh mục → đi thẳng tới bước chọn | BR-03, DEC-03 |
| 4 | Gửi loại, số tiền, ghi chú | Chỉ gửi loại, số tiền, ghi chú; không gửi ảnh hoá đơn, tên, email, số điện thoại | NFR-07 |
| 5 | Đề xuất 1 danh mục | Dịch vụ AI trả 1 danh mục | F2.01, FR-33 |
| 6 | Trả lời trong 3 giây? | Có → đề xuất ở đầu danh sách. Quá 3 giây / lỗi → chỉ hiện danh sách kèm MSG-21, vẫn lưu bình thường | FR-34, DEC-11, MSG-21 |
| 7 | Cổng gộp G3 | Gộp 3 nhánh trước bước chọn danh mục | |
| 8 | Chọn danh mục, bấm Lưu | Giữ đề xuất / chọn có sẵn / tạo mới | F1.07, FR-17 |
| 9 | Có mạng? | Mất mạng → không lưu, giữ nguyên dữ liệu trên form, báo MSG-05 | BR-06, FR-06, MSG-05 |
| 10 | Lưu giao dịch và nguồn danh mục | Ghi kèm nguồn danh mục để dịch vụ AI học | BR-04, FR-05 |
| 11 | Cổng song song P1 | Báo lưu xong cho người dùng, đồng thời gửi nguồn danh mục cho dịch vụ AI | |
| 12 | Học từ nguồn danh mục | Dịch vụ AI dùng lần giữ / đổi đề xuất để cải thiện đề xuất `[giả định]` | F2.02, FR-35 |

## 2. Giao dịch định kỳ lúc 8:00

- **Loại:** BPMN — quy trình tự chạy theo lịch, qua 4 vai trò (diagram-selection.md mục 1, dòng 2b)
- **Phạm vi:** từ 8:00 sáng ngày đến hạn tới khi giao dịch được ghi, bị bỏ qua hoặc còn chờ xác nhận
- **Liên quan:** F1.10, F1.11; FR-25, FR-28 → FR-31; BR-10 → BR-14, BR-17; DEC-05, DEC-11; MSG-22, MSG-23; NFR-05

```bpmn
pool "Personal Finance Assistant"
lane SYS "Hệ thống (lịch tự động)"
lane A "App"
lane PUSH "Dịch vụ thông báo đẩy"
lane U "Người dùng"

SYS: start-timer S "8:00 ngày đến hạn"
SYS: service T1 "Lấy mẫu đến hạn (BR-12)"
SYS: xor G1 "Chế độ Tự động?"
A: service T2 "Ghi giao dịch"
PUSH: send T3 "Gửi MSG-23"
PUSH: end E1 "Đã ghi và báo"
A: service T4 "Đưa vào Chờ xác nhận"
PUSH: send T5 "Gửi MSG-22"
U: user T6 "Mở danh sách Chờ xác nhận"
U: xor G2 "Người dùng chọn?"
A: service T7 "Tạo giao dịch ngày đến hạn"
A: end E2 "Đã ghi"
U: end E3 "Không tạo"
U: end E4 "Giữ Chờ xác nhận (BR-14)"

S -> T1
T1 -> G1
G1 -> T2 "Có"
G1 -> T4 "Không"
T2 -> T3
T3 -> E1
T4 -> T5
T5 -> T6
T6 -> G2
G2 -> T7 "Ghi nhận"
G2 -> E3 "Bỏ qua"
G2 -> E4 "Chưa xử lý"
T7 -> E2
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | 8:00 ngày đến hạn | Chạy kể cả khi người dùng không mở app, máy tắt hoặc mất mạng; xử lý xong trong 8:00–8:15 | BR-11, NFR-05 |
| 2 | Lấy mẫu đến hạn | Ngày 29–31 mà tháng không có → ngày cuối tháng | BR-12, FR-25, DEC-05 |
| 3 | Chế độ Tự động? | Chế độ chọn khi tạo mẫu; mặc định Nhắc xác nhận | BR-10 |
| 4 | Ghi giao dịch → Gửi MSG-23 | Tự động: ghi rồi báo cho người dùng biết. Danh mục mặc định đã ẩn vẫn dùng được; không tính vào giới hạn 200 giao dịch / ngày. Dịch vụ thông báo đẩy lỗi → vẫn ghi, người dùng thấy khi mở app | FR-28, MSG-23, BR-17, FR-22 |
| 5 | Đưa vào Chờ xác nhận → Gửi MSG-22 | Nhắc xác nhận: đưa vào danh sách, gửi thông báo đẩy. Dịch vụ thông báo đẩy lỗi → vẫn ở "Chờ xác nhận" | FR-29, MSG-22 |
| 6 | Người dùng chọn? | [Ghi nhận] → tạo giao dịch với ngày đến hạn; [Bỏ qua] → không tạo; không xử lý → giữ trong danh sách, không tự huỷ | FR-30, FR-31, BR-14, DEC-11 |

Không vẽ: sửa mẫu định kỳ "Chỉ lần này / Lần này và các lần sau" (BR-13), xoá mẫu định kỳ (BR-18) — luồng chi tiết, thuộc FRD.

## 3. Xem báo cáo và hỏi chatbot

- **Loại:** BPMN — quy trình tổng qua 3 vai trò (diagram-selection.md mục 1, dòng 2b)
- **Phạm vi:** từ lúc người dùng muốn xem tình hình tài chính tới khi xem xong báo cáo hoặc nhận được câu trả lời
- **Liên quan:** F3.01, F3.02, F4.01, F4.02; FR-36, FR-37, FR-40 → FR-43; MSG-09; NFR-07; Q-05, Q-06

```bpmn
pool "Personal Finance Assistant"
lane U "Người dùng"
lane A "App"
lane AI "Dịch vụ AI"

U: start S "Muốn xem tình hình tài chính"
U: user T1 "Mở báo cáo (F3.01, F3.02)"
A: service T2 "Tính báo cáo; ngân sách? (Q-05)"
U: xor G1 "Muốn hỏi thêm?"
U: end E1 "Đã xem báo cáo"
U: user T3 "Hỏi chatbot (F4.01, F4.02)"
A: service T4 "Gửi câu hỏi và số liệu cần"
AI: service T5 "Trả lời câu hỏi"
A: xor G2 "Có câu trả lời?"
A: service T6 "Hiện và lưu câu trả lời"
U: end E2 "Đã nhận câu trả lời"
A: service T7 "Báo MSG-09, giữ câu hỏi"

S -> T1
T1 -> T2
T2 -> G1
G1 -> E1 "Không"
G1 -> T3 "Có"
T3 -> T4
T4 -> T5
T5 -> G2
G2 -> T6 "Có"
G2 -> T7 "Không"
T6 -> E2
T7 -> T3
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | Mở báo cáo → Tính báo cáo | Tổng thu, tổng chi, chênh lệch theo kỳ; chi theo danh mục. Có ngân sách hay không chờ Q-05 | F3.01, F3.02, FR-36, FR-37, Q-05 |
| 2 | Muốn hỏi thêm? | Người dùng có thể dừng ở báo cáo hoặc hỏi chatbot | |
| 3 | Hỏi chatbot | Hỏi bằng tiếng Việt về giao dịch, báo cáo của mình. Có cho thêm giao dịch qua chat không chờ Q-06 | F4.01, F4.02, FR-40, FR-41, Q-06 |
| 4 | Gửi câu hỏi và số liệu cần | Chỉ câu hỏi và số liệu của chính người dùng cần để trả lời; không gửi ảnh, thông tin cá nhân | NFR-07 |
| 5 | Có câu trả lời? | Có → hiện và lưu vào lịch sử hỏi đáp theo tài khoản. Không → báo MSG-09, giữ câu hỏi để người dùng gửi lại | FR-42, FR-43, MSG-09 |

## Câu hỏi mở

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? (mục 1)
- [ ] Q-05: Finance Analytics có chức năng đặt ngân sách không? (mục 3)
- [ ] Q-06: AI Chatbot có cho thêm giao dịch qua chat không? (mục 3)
