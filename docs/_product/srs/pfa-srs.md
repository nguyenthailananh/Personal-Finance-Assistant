---
type: srs
feature: _product
status: in-review
updated: 2026-12-21
sources:
  - docs/_product/project-profile.md
  - docs/_product/product-scope.md
  - docs/_product/feature-list.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_shared/glossary.md
  - docs/_product/diagrams/pfa-context.md
  - docs/_product/diagrams/pfa-process.md
  - docs/_product/diagrams/pfa-usecase.md
  - docs/_product/diagrams/pfa-erd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
  - docs/expense-tracking/frd/expense-tracking-frd.md
---

# Personal Finance Assistant — Software Requirements Specification

## 1. Giới thiệu

### 1.1 Mục đích tài liệu

Đặc tả yêu cầu của app Personal Finance Assistant cho đội phát triển, kiểm thử và các bên liên quan: hệ thống phải làm gì (yêu cầu chức năng), làm tốt đến mức nào (yêu cầu phi chức năng), theo quy tắc nào và xử lý lỗi ra sao. Mỗi yêu cầu có mã, kiểm được và trỏ về chức năng `F` trong Feature List cùng tài liệu nguồn. Tài liệu không mô tả giải pháp kỹ thuật.

### 1.2 Phạm vi sản phẩm

App mobile giúp người dùng cá nhân ghi thu chi hằng ngày bằng VND trong vài giây, được AI đề xuất danh mục khi nhập. Dữ liệu giao dịch là nguồn cho báo cáo thu chi và chatbot hỏi đáp tiếng Việt. App chỉ dùng khi có mạng, mỗi tài khoản dùng trên 1 thiết bị (DEC-08); không có vai trò quản trị.

Ngoài phạm vi lần này: nhiều loại tiền tệ (F1.13), dùng khi không có mạng (F1.14), dùng trên nhiều thiết bị cùng lúc (F1.15), thêm giao dịch qua chat (F4.03). Chi tiết phạm vi: [product-scope.md](../product-scope.md).

### 1.3 Mức chi tiết theo module

| Module | Mã | Mức | Nguồn chính |
|---|---|---|---|
| Expense Tracking | F1 | Chi tiết | Discovery Note Expense Tracking |
| AI Categorization | F2 | Tổng quan — riêng F2.01 chi tiết (BR-03, DEC-03 đã có trong Discovery F1) | Discovery Note Expense Tracking, Feature List |
| Finance Analytics | F3 | Tổng quan `[chi tiết hoá sau]` | Feature List |
| AI Chatbot | F4 | Tổng quan `[chi tiết hoá sau]` | Feature List, Project Profile mục 9 (Q-18, Q-19) |

### 1.4 Thuật ngữ

Xem [glossary.md](../../_shared/glossary.md). Thuật ngữ riêng của tài liệu này:

- **Mẫu định kỳ:** giao dịch mẫu kèm chu kỳ, dùng để tạo giao dịch lặp lại.
- **Lần định kỳ:** một lần đến hạn của mẫu định kỳ; trạng thái: Chưa đến hạn → Chờ xác nhận / Đã ghi / Bỏ qua; lần đang chờ chuyển sang Đã huỷ khi mẫu bị xoá.
- **Nguồn danh mục:** cách danh mục được chọn cho giao dịch — giữ đề xuất AI / tự chọn / tạo mới (BR-04).

### 1.5 Tài liệu tham chiếu

| Tài liệu | Đường dẫn | Dùng cho |
|---|---|---|
| Project Profile | [project-profile.md](../project-profile.md) | Người dùng, ràng buộc chung, dịch vụ ngoài, bảng câu hỏi |
| Product Scope | [product-scope.md](../product-scope.md) | Phạm vi, module, luồng tổng |
| Feature List | [feature-list.md](../feature-list.md) | Chức năng `F`, ưu tiên MoSCoW |
| Discovery Note Expense Tracking | [expense-tracking-discovery.md](../../expense-tracking/discovery/expense-tracking-discovery.md) | Luồng, BR, MSG, ngoại lệ, chỉ số thành công |
| Glossary | [glossary.md](../../_shared/glossary.md) | Thuật ngữ, bảng mã |

## 2. Mô tả tổng quan

### 2.1 Bối cảnh sản phẩm

Người dùng nhập giao dịch trên app (Expense Tracking). Khi ô danh mục trống, app hỏi dịch vụ AI để đề xuất danh mục (AI Categorization). Dữ liệu giao dịch là nguồn cho báo cáo (Finance Analytics) và chatbot (AI Chatbot). Giao dịch định kỳ được hệ thống tự ghi hoặc nhắc qua dịch vụ thông báo đẩy lúc 8:00. Luồng tổng: [product-scope.md](../product-scope.md) mục 3.

**Bối cảnh và luồng module** (nguồn: [pfa-context.md](../diagrams/pfa-context.md))

```
                                    ┌──────────────────────┐
                                    │    Dịch vụ AI        │
                                    └──────────────────────┘
                                          ▲          │
                       Giao dịch, câu hỏi │          │ Đề xuất, câu trả lời
                                          │          ▼
┌──────────────┐ Đăng nhập,     ┌──────────────────────────────┐              ┌──────────────────┐
│ Người dùng   │ ─────────────► │ Personal Finance Assistant   │ Nhắc định kỳ │ Dịch vụ thông báo│
│              │ giao dịch, hỏi │ app mobile, chỉ online       │ ────────────►│ đẩy              │
│              │ ◄───────────── │                              │ 8:00         │                  │
└──────────────┘ Báo cáo,       └──────────────────────────────┘              └──────────────────┘
       ▲         đề xuất, trả lời                                                      │
       └──────────────────────────────── MSG-22, MSG-23 ───────────────────────────────┘

Luồng module:
  Đăng nhập / Tài khoản (Q-01) ──Đã đăng nhập──► F1 Expense Tracking
  F1 ◄──► F2 AI Categorization — học từ lựa chọn [giả định]
         (F1 gửi giao dịch, nguồn danh mục · F2 trả 1 đề xuất trong 3 giây)
  F1 ──Giao dịch, danh mục──► F3 Finance Analytics — ngân sách? (Q-05)
  F1 ──Giao dịch──► F4 AI Chatbot — thêm qua chat? (Q-06)
  F3 ──Kết quả báo cáo──► F4
```

> Xem chi tiết: [pfa-context.html](../diagrams/pfa-context.html)

**Quy trình nghiệp vụ tổng** (nguồn: [pfa-process.md](../diagrams/pfa-process.md))

```
■ = kết thúc · ∥ = chạy song song

1. Ghi giao dịch có AI đề xuất (F1.01, F1.07, F2.01, F2.02)
   Người dùng : Có khoản thu / chi → Đăng nhập (Q-01) → Nhập giao dịch
   App        : Ô danh mục trống?
                ├ Có    → gửi loại, số tiền, ghi chú → Dịch vụ AI: đề xuất 1 danh mục
                │         → Trả lời trong 3 giây? ├ Có    → hiện đề xuất đầu danh sách
                │                                 └ Không → hiện danh sách kèm MSG-21
                └ Không → đi thẳng tới bước chọn
   Người dùng : Chọn danh mục, bấm Lưu
   App        : Có mạng?
                ├ Không → không lưu, báo MSG-05 ■
                └ Có    → lưu giao dịch và nguồn danh mục → Đã lưu (MSG-10) ■
                          ∥ Dịch vụ AI: học từ nguồn danh mục [giả định] ■

2. Giao dịch định kỳ lúc 8:00 (F1.10, F1.11)
   Hệ thống (lịch tự động) : [8:00 ngày đến hạn] → lấy mẫu đến hạn (BR-12) → Chế độ Tự động?
     ├ Có    → App: ghi giao dịch → Dịch vụ thông báo đẩy: gửi MSG-23 ■
     └ Không → App: đưa vào Chờ xác nhận → Dịch vụ thông báo đẩy: gửi MSG-22
               → Người dùng: mở danh sách Chờ xác nhận → Người dùng chọn?
                 ├ Ghi nhận   → App: tạo giao dịch ngày đến hạn ■
                 ├ Bỏ qua     → không tạo ■
                 └ Chưa xử lý → giữ Chờ xác nhận (BR-14) ■

3. Xem báo cáo và hỏi chatbot (F3.01, F3.02, F4.01, F4.02)
   Người dùng : Mở báo cáo → App: tính báo cáo; ngân sách? (Q-05) → Muốn hỏi thêm?
     ├ Không → đã xem báo cáo ■
     └ Có    → Người dùng: hỏi chatbot → App: gửi câu hỏi và số liệu cần
               → Dịch vụ AI: trả lời → App: Có câu trả lời?
                 ├ Có    → hiện và lưu câu trả lời ■
                 └ Không → báo MSG-09, giữ câu hỏi → quay lại hỏi chatbot
```

> Xem chi tiết: [pfa-process.html](../diagrams/pfa-process.html)

### 2.2 Tác nhân

| Tác nhân | Loại | Mục tiêu | Trong phạm vi? |
|---|---|---|---|
| Người dùng | người | Ghi, xem, quản lý thu chi; xem báo cáo; hỏi chatbot | Có |
| Hệ thống (lịch tự động) | hệ thống | Lúc 8:00 ngày đến hạn: ghi hoặc nhắc giao dịch định kỳ | Có |
| Dịch vụ AI | dịch vụ ngoài | Đề xuất danh mục; trả lời câu hỏi | Có |
| Dịch vụ thông báo đẩy | dịch vụ ngoài | Gửi MSG-22, MSG-23 tới điện thoại | Có |

Không có vai trò quản trị trong phạm vi hiện tại.

### 2.3 Ràng buộc

| Ràng buộc | Nguồn |
|---|---|
| Bắt buộc đăng nhập; mỗi tài khoản chỉ đăng nhập 1 thiết bị, đăng nhập máy mới thì máy cũ bị đăng xuất (MSG-25). Chưa có FR — chờ Q-01 chốt thuộc module nào | BR-01, DEC-08 |
| Chỉ dùng khi có mạng, không có chế độ offline | DEC-08, BR-06 |
| Chỉ VND | Discovery Expense Tracking mục 4 |
| Chỉ app mobile, chạy trên iOS và Android | Discovery Expense Tracking mục 2; NFR-11 |
| Giao diện tiếng Việt | Project Profile mục 1 |

### 2.4 Giả định & phụ thuộc

| Loại | Nội dung | Nếu sai thì ảnh hưởng |
|---|---|---|
| Giả định | Khoảng 1.000 người dùng (**giả định**) | NFR-12 |
| Giả định | AI Categorization và AI Chatbot dùng chung một dịch vụ AI (**giả định**) | Mục 6, FR-33, FR-40 |
| Giả định | Chức năng của F3, F4 và F2.02 chưa có Discovery Note (**giả định**) | FR-35 → FR-43 |
| Giả định | Finance Analytics và AI Chatbot chỉ đọc dữ liệu giao dịch, không tạo / sửa (**giả định**) | FR-36 → FR-43 |
| Phụ thuộc | Đăng nhập / Tài khoản (Q-01) | Mọi chức năng |
| Phụ thuộc | Dịch vụ AI | F2.01, F2.02, F4.01, F4.02 |
| Phụ thuộc | Dịch vụ thông báo đẩy | Nhắc / báo định kỳ ở F1.11 |

## 3. Yêu cầu chức năng

**Ai làm được việc gì (cả sản phẩm)** (nguồn: [pfa-usecase.md](../diagrams/pfa-usecase.md))

```
              ┌────────────── Personal Finance Assistant ──────────────┐
              │ [1. Giao dịch]                                         │
Người dùng ───┤ F1.01 Thêm giao dịch ──include──► F1.07 Chọn danh mục  │
              │ F1.06 Đính kèm ảnh hoá đơn ──extend──► F1.01           │
Người dùng ───┤ F1.02 Xem danh sách ◄──extend── F1.03 Lọc / tìm        │
Người dùng ───┤ F1.04 Sửa giao dịch · F1.05 Xoá giao dịch              │
              │                                                        │
              │ [2. Danh mục và AI đề xuất]                            │
Người dùng ───┤ F1.07 Chọn danh mục                                    │
Người dùng ───┤ F1.09 Tuỳ chỉnh danh mục mặc định                      │
Người dùng ───┤ F1.08 Quản lý danh mục tự tạo ──extend──► F1.07        │
              │ F2.01 Đề xuất danh mục ──extend──► F1.07               ├── Dịch vụ AI
              │ F1.07 ──include──► F2.02 Học từ lựa chọn [giả định]    │
              │                                                        │
              │ [3. Giao dịch định kỳ]                                 │
Người dùng ───┤ F1.10 Tạo / sửa định kỳ ──include──► F1.07             │
              │ F1.12 Gợi ý tạo định kỳ (Q-16) ──extend──► F1.10       │
Người dùng ───┤ F1.11 Xác nhận / bỏ qua lần định kỳ                    │
Lịch tự động ─┤ F1.11 Ghi / nhắc định kỳ lúc 8:00                      ├── Dịch vụ thông báo đẩy
              │                                                        │
              │ [4. Báo cáo và Chatbot]                                │
Người dùng ───┤ F3.01 Xem báo cáo theo kỳ · F3.02 theo danh mục        │
Người dùng ───┤ F3.03 Xuất dữ liệu · F3.04 Đặt ngân sách (Q-05)        │
Người dùng ───┤ F4.01 Hỏi về giao dịch, chi tiêu                       ├── Dịch vụ AI
Người dùng ───┤ F4.02 Hỏi về báo cáo, xu hướng                         ├── Dịch vụ AI
              └────────────────────────────────────────────────────────┘
```

> Xem chi tiết: [pfa-usecase.html](../diagrams/pfa-usecase.html)

Luồng chi tiết, trạng thái và lần gọi dịch vụ ngoài của từng chức năng thuộc FRD, không đưa vào SRS.

### 3.1 F1 Expense Tracking — Chi tiết

#### Yêu cầu

| Mã | Yêu cầu | Chức năng | Ưu tiên | Cách kiểm | Nguồn |
|---|---|---|---|---|---|
| FR-01 | Khi người dùng bấm "+" ở màn hình chính, hệ thống phải mở form thêm giao dịch với loại = Chi và ngày = hôm nay. | F1.01 | Must | Kiểm thử | Discovery 5.1 |
| FR-02 | Hệ thống phải yêu cầu nhập loại, số tiền, ngày và danh mục; ghi chú (tối đa 200 ký tự) và ảnh là tuỳ chọn. | F1.01 | Must | Kiểm thử | Discovery mục 8 |
| FR-03 | Nếu số tiền để trống hoặc ngoài khoảng 1.000 – 10.000.000.000 đ (số nguyên), thì hệ thống phải báo MSG-01 / MSG-02 tại ô số tiền và giữ nguyên form. | F1.01 | Must | Kiểm thử | Discovery mục 8, 9 |
| FR-04 | Nếu ngày giao dịch ở tương lai, thì hệ thống phải báo MSG-04 và không lưu. | F1.01 | Must | Kiểm thử | BR-05 |
| FR-05 | Khi người dùng bấm "Lưu" với dữ liệu hợp lệ và có mạng, hệ thống phải lưu giao dịch kèm nguồn danh mục và hiện MSG-10 cùng 2 nút [Về danh sách] [Thêm khoản khác]. | F1.01 | Must | Kiểm thử | BR-04, Discovery 5.1 |
| FR-06 | Nếu mất mạng khi người dùng bấm "Lưu", thì hệ thống phải không lưu, giữ nguyên dữ liệu trên form và báo MSG-05. | F1.01 | Must | Kiểm thử | BR-06 |
| FR-07 | Khi người dùng bấm "Lưu" nhiều lần liên tiếp, hệ thống phải chỉ tạo 1 giao dịch. | F1.01 | Must | Kiểm thử | BR-07 |
| FR-08 | Nếu khi bấm "Lưu", tài khoản đã tạo 200 giao dịch trong ngày (đếm theo ngày tạo, không tính giao dịch do định kỳ ghi), thì hệ thống phải không lưu và báo MSG-08. | F1.01 | Must | Kiểm thử | BR-17, DEC-10, DEC-12; Q-13 |
| FR-09 | Khi người dùng mở tab Giao dịch, hệ thống phải hiện giao dịch mới nhất lên đầu, nhóm theo ngày, kèm tổng thu và tổng chi của tháng đang xem. Chưa có giao dịch nào thì hiện MSG-29. Tháng đang xem trống nhưng tài khoản có giao dịch ở tháng khác thì hiện danh sách trống, tổng thu và tổng chi = 0 đ, không hiện thông báo. | F1.02 | Must | Kiểm thử | Discovery 5.2; MSG-29: BA chốt khi viết user story (2026-12-20); tháng trống: BA chốt 2026-12-21 (Q-21) |
| FR-10 | Hệ thống phải cho lọc giao dịch theo tháng, theo loại Thu / Chi và theo danh mục; không có kết quả thì hiện MSG-27. | F1.03 | Should | Kiểm thử | Discovery 5.2; Q-15 |
| FR-11 | Khi người dùng tìm theo ghi chú, hệ thống phải trả về giao dịch ở mọi tháng có ghi chú khớp một phần, không phân biệt hoa thường và có dấu / không dấu, giữ điều kiện loại / danh mục đang lọc; không có kết quả thì hiện MSG-27. | F1.03 | Should | Kiểm thử | Discovery 5.2; mọi tháng, giữ bộ lọc: BA chốt khi viết FRD (2026-12-20) |
| FR-12 | Khi người dùng sửa và lưu một giao dịch, hệ thống phải kiểm tra như khi thêm (FR-03, FR-04, FR-06, FR-15, FR-16) và hiện MSG-11. Giao dịch do định kỳ tạo ra: chỉ sửa giao dịch đó, không đổi mẫu định kỳ. | F1.04 | Must | Kiểm thử | Discovery 5.2, BR-08, BR-19 |
| FR-13 | Khi người dùng chọn "Xoá" một giao dịch, hệ thống phải hỏi xác nhận bằng MSG-20; người dùng chọn [Xoá] thì xoá hẳn (không có thùng rác) và hiện MSG-12. Giao dịch do định kỳ tạo ra: chỉ xoá giao dịch đó, không đổi mẫu định kỳ. | F1.05 | Must | Kiểm thử | BR-09, DEC-04, BR-19 |
| FR-14 | Hệ thống phải cho đính kèm tối đa 1 ảnh hoá đơn JPG / PNG ≤ 5MB vào giao dịch; sai định dạng hoặc quá dung lượng thì báo MSG-06. Ảnh chỉ được lưu, không gửi cho dịch vụ AI. Chọn ảnh mới thì thay ảnh cũ; người dùng gỡ được ảnh. | F1.06 | Could | Kiểm thử | Discovery mục 3, 8; thay / gỡ ảnh: BA chốt khi viết user story (2026-12-20) |
| FR-15 | Nếu người dùng bấm "Lưu" khi chưa chọn danh mục, thì hệ thống phải báo MSG-03 và không lưu. Danh mục phải cùng loại với giao dịch. | F1.07 | Must | Kiểm thử | BR-02, DEC-02 |
| FR-16 | Khi người dùng đổi loại Thu ↔ Chi sau khi đã chọn danh mục, hệ thống phải bỏ chọn danh mục để người dùng chọn lại. | F1.07 | Must | Kiểm thử | BR-08 |
| FR-17 | Khi người dùng mở ô danh mục, hệ thống phải cho chọn một trong 3 cách: giữ đề xuất AI (nếu có), chọn danh mục có sẵn cùng loại, hoặc "+ Tạo danh mục mới" ngay trong form. | F1.07 | Must | Kiểm thử | Discovery 5.1 |
| FR-18 | Hệ thống phải cho tạo và sửa danh mục tự tạo ở màn hình quản lý danh mục hoặc ngay trong form; tên 2–30 ký tự, không trùng tên trong cùng loại (so không phân biệt hoa thường, bỏ khoảng trắng đầu / cuối, có phân biệt dấu), sai thì báo MSG-07. Loại Thu / Chi chỉ chọn lúc tạo, không đổi sau. Biểu tượng chọn trong bộ có sẵn, không chọn thì dùng biểu tượng chung. | F1.08 | Should | Kiểm thử | Discovery 5.4, mục 8; cách so tên, loại, biểu tượng: BA chốt khi viết FRD (2026-12-20) |
| FR-19 | Nếu tài khoản đã có 50 danh mục tự tạo, thì hệ thống phải chặn tạo thêm và báo MSG-08. | F1.08 | Should | Kiểm thử | BR-17 |
| FR-20 | Khi người dùng xoá danh mục tự tạo, hệ thống phải hỏi trước khi xoá: chưa có giao dịch / mẫu định kỳ nào dùng → hỏi xác nhận bằng MSG-28; đang được dùng → hiện MSG-24 để chọn danh mục thay thế (mặc định "Khác") và chuyển cả giao dịch lẫn mẫu định kỳ sang danh mục đó. | F1.08 | Should | Kiểm thử | BR-16; Q-17 |
| FR-21 | Hệ thống phải có sẵn bộ danh mục mặc định gồm 10 danh mục Chi và 5 danh mục Thu. | F1.09 | Must (cần cho F1.07) | Xem xét | DEC-09, Discovery mục 8 |
| FR-22 | Hệ thống phải cho đổi tên, đổi biểu tượng, ẩn / hiện lại danh mục mặc định và không cho xoá. Danh mục bị ẩn không hiện khi chọn cho giao dịch mới, nhưng vẫn hiện ở giao dịch và mẫu định kỳ đã có. Tên mới theo quy tắc của FR-18. | F1.09 | Should | Kiểm thử | BR-15, DEC-07; quy tắc tên: BA chốt khi viết user story (2026-12-20) |
| FR-23 | Khi người dùng tạo giao dịch định kỳ (thông tin như giao dịch thường, không có ảnh + chu kỳ mỗi 1 ngày / tuần / tháng / năm, không có ngày kết thúc + chế độ Tự động / Nhắc xác nhận, mặc định Nhắc xác nhận), hệ thống phải lưu mẫu và hiện MSG-13. Chu kỳ tuần lặp đúng thứ, chu kỳ tháng lặp đúng ngày của ngày bắt đầu. Ngày bắt đầu được ở tương lai; nếu ở quá khứ thì lần đầu là kỳ kế tiếp sau hôm nay (kỳ rơi đúng hôm nay không tính), không ghi bù các kỳ đã qua. Ngày bắt đầu là hôm nay nhưng tạo sau 8:00 thì lần đầu vẫn là hôm nay, xử lý ngay lúc lưu mẫu (FR-28, FR-29). | F1.10 | Should | Kiểm thử | BR-10, DEC-05; ngày bắt đầu: BA chốt khi viết user story (2026-12-20); chu kỳ, ảnh: BA chốt khi viết FRD (2026-12-20); tạo sau 8:00: BA chốt 2026-12-21 (Q-22) |
| FR-24 | Nếu tài khoản đã có 20 giao dịch định kỳ, thì hệ thống phải chặn tạo thêm và báo MSG-08. | F1.10 | Should | Kiểm thử | BR-17 |
| FR-25 | Khi ngày đến hạn là 29, 30 hoặc 31 mà tháng đó không có ngày này, hệ thống phải lấy ngày cuối tháng làm ngày đến hạn. | F1.10 | Should | Kiểm thử | BR-12 |
| FR-26 | Khi người dùng sửa giao dịch định kỳ, hệ thống phải hỏi "Chỉ lần này / Lần này và các lần sau" và không thay đổi các lần đã ghi. "Lần này" là lần đến hạn gần nhất chưa ghi; nếu đang có lần "Chờ xác nhận" thì là lần đó. Nếu thay đổi có chu kỳ, chế độ hoặc ngày bắt đầu thì hệ thống không hỏi mà áp dụng mọi thay đổi cho các lần chưa đến hạn; lần đang "Chờ xác nhận" giữ nguyên; lần đến hạn tiếp theo tính lại từ ngày bắt đầu theo chu kỳ mới: ngày bắt đầu nếu ở tương lai, nếu không thì kỳ kế tiếp sau hôm nay, không trùng ngày lần đã ghi / đang chờ, không ghi bù. | F1.10 | Should | Kiểm thử | BR-13, DEC-06; "lần này": BA chốt khi viết user story (2026-12-20); đổi chu kỳ / chế độ / ngày bắt đầu: BA chốt 2026-12-21 (Q-20) |
| FR-27 | Khi người dùng xoá mẫu giao dịch định kỳ, hệ thống phải hỏi xác nhận bằng MSG-26; người dùng xác nhận thì xoá mẫu, giữ nguyên các giao dịch đã ghi và chuyển lần đang "Chờ xác nhận" sang "Đã huỷ". | F1.10 | Should | Kiểm thử | BR-18; trạng thái "Đã huỷ": BA chốt khi viết FRD (2026-12-20) |
| FR-28 | Trong chế độ Tự động, lúc 8:00 sáng ngày đến hạn hệ thống phải ghi giao dịch và gửi thông báo đẩy MSG-23, kể cả khi người dùng không mở app. Mẫu có ngày bắt đầu là hôm nay nhưng tạo sau 8:00 thì ghi lần hôm nay ngay lúc lưu mẫu, không gửi MSG-23. | F1.11 | Should | Kiểm thử | BR-11, Discovery 5.3; tạo sau 8:00: BA chốt 2026-12-21 (Q-22) |
| FR-29 | Trong chế độ Nhắc xác nhận, lúc 8:00 sáng ngày đến hạn hệ thống phải gửi thông báo đẩy MSG-22 và đưa lần đó vào danh sách "Chờ xác nhận". Mẫu có ngày bắt đầu là hôm nay nhưng tạo sau 8:00 thì đưa lần hôm nay vào "Chờ xác nhận" ngay lúc lưu mẫu, không gửi MSG-22. | F1.11 | Should | Kiểm thử | BR-11, Discovery 5.3; tạo sau 8:00: BA chốt 2026-12-21 (Q-22) |
| FR-30 | Khi người dùng chọn [Ghi nhận] một lần đang chờ, hệ thống phải tạo giao dịch với ngày = ngày đến hạn; chọn [Bỏ qua] thì không tạo giao dịch. | F1.11 | Should | Kiểm thử | BR-14, Discovery 5.3 |
| FR-31 | Hệ thống phải giữ lần định kỳ ở "Chờ xác nhận" cho tới khi người dùng xử lý, không tự huỷ. | F1.11 | Should | Kiểm thử | BR-14, DEC-11 |
| FR-44 | Khi người dùng chọn sửa một lần đang "Chờ xác nhận" trước khi ghi, hệ thống phải mở form điền sẵn thông tin của lần đó, ngày = ngày đến hạn và không đổi được; lưu hợp lệ thì ghi như [Ghi nhận] (FR-30). | F1.11 | Should | Kiểm thử | BR-14; BA chốt khi viết FRD (2026-12-20) |
| FR-32 | Hệ thống phải nhận ra khoản chi lặp lại và gợi ý người dùng tạo giao dịch định kỳ. Cách nhận ra "khoản lặp lại": chờ Q-16. `[chi tiết hoá sau]` | F1.12 | Could | Demo | Discovery mục 4 |

Không có FR cho F1.13, F1.14, F1.15 (mức Won't).

#### Quy tắc nghiệp vụ áp dụng

| Mã | Quy tắc (tóm tắt) | Áp dụng cho | Nguồn |
|---|---|---|---|
| BR-01 | Bắt buộc đăng nhập; 1 tài khoản 1 thiết bị | Mục 2.3 (chờ Q-01) | Discovery mục 6 |
| BR-02 | Danh mục bắt buộc, cùng loại với giao dịch | FR-15 | Discovery mục 6 |
| BR-04 | Ghi nguồn danh mục của mỗi giao dịch | FR-05, FR-35 | Discovery mục 6 |
| BR-05 | Ngày giao dịch không ở tương lai | FR-04, FR-12 | Discovery mục 6 |
| BR-06 | Phải có mạng mới lưu và xem được dữ liệu | FR-06, FR-09, FR-10, FR-11, FR-12, FR-13, FR-18, FR-20, FR-22, FR-23, FR-26, FR-27, FR-30, FR-44 | Discovery mục 6; mở rộng cho danh mục, định kỳ: BA chốt khi viết user story (2026-12-20); cho xem, lọc, tìm: BA chốt khi viết FRD (2026-12-20) |
| BR-07 | Bấm "Lưu" nhiều lần chỉ tạo 1 giao dịch | FR-07 | Discovery mục 6 |
| BR-08 | Đổi Thu ↔ Chi thì bỏ chọn danh mục | FR-16, FR-12 | Discovery mục 6 |
| BR-09 | Xoá giao dịch là xoá hẳn, luôn hỏi xác nhận | FR-13 | Discovery mục 6 |
| BR-10 | Định kỳ: chu kỳ mỗi 1 ngày / tuần / tháng / năm, không có ngày kết thúc; chế độ Tự động / Nhắc xác nhận | FR-23 | Discovery mục 6; "mỗi 1", không ngày kết thúc: BA chốt khi viết FRD (2026-12-20) |
| BR-11 | Ghi hoặc nhắc lúc 8:00 ngày đến hạn qua thông báo đẩy | FR-28, FR-29 | Discovery mục 6 |
| BR-12 | Ngày đến hạn 29–31 không có → ngày cuối tháng | FR-25 | Discovery mục 6 |
| BR-13 | Sửa định kỳ: chỉ lần này / lần này và các lần sau; không sửa lần đã ghi; đổi chu kỳ, chế độ hoặc ngày bắt đầu thì không hỏi, áp dụng cho các lần chưa đến hạn | FR-26 | Discovery mục 6; Q-20: BA chốt 2026-12-21 |
| BR-14 | Lần "Chờ xác nhận" không tự huỷ; ghi muộn vẫn theo ngày đến hạn | FR-30, FR-31, FR-44 | Discovery mục 6 |
| BR-15 | Danh mục mặc định chỉ đổi tên / biểu tượng / ẩn, không xoá | FR-22 | Discovery mục 6 |
| BR-16 | Xoá danh mục tự tạo đang dùng → chuyển giao dịch và mẫu định kỳ sang danh mục khác | FR-20 | Discovery mục 6 |
| BR-17 | Giới hạn: 50 danh mục tự tạo, 20 định kỳ, 200 giao dịch / ngày (giao dịch do định kỳ ghi không tính — Q-13) | FR-08, FR-19, FR-24 | Discovery mục 6; Q-13 |
| BR-18 | Xoá mẫu định kỳ: giữ các giao dịch đã ghi; lần đang "Chờ xác nhận" chuyển sang "Đã huỷ" | FR-27 | BA chốt khi viết SRS; "Đã huỷ": BA chốt khi viết FRD (2026-12-20) |
| BR-19 | Sửa / xoá một giao dịch do định kỳ tạo ra chỉ tác động tới giao dịch đó, không đổi mẫu định kỳ | FR-12, FR-13 | BA chốt khi viết SRS |

BR-03 áp dụng ở mục 3.2.

#### Lỗi & ngoại lệ

| # | Tình huống | Hệ thống xử lý | Thông báo | FR |
|---|---|---|---|---|
| 1 | Chưa nhập số tiền | Giữ form, báo tại ô | MSG-01 | FR-03 |
| 2 | Số tiền ngoài 1.000 – 10.000.000.000 đ | Giữ form, báo tại ô | MSG-02 | FR-03 |
| 3 | Chưa chọn danh mục | Không lưu | MSG-03 | FR-15 |
| 4 | Ngày ở tương lai (thêm / sửa) | Không lưu | MSG-04 | FR-04, FR-12 |
| 5 | Mất mạng khi lưu / sửa / xoá giao dịch, danh mục, mẫu định kỳ, hoặc khi Ghi nhận một lần đang chờ | Không thực hiện, giữ nguyên dữ liệu trên form | MSG-05 | FR-06, FR-12, FR-13, FR-18, FR-20, FR-22, FR-23, FR-26, FR-27, FR-30, FR-44 |
| 6 | Ảnh sai định dạng hoặc quá 5MB | Không đính kèm | MSG-06 | FR-14 |
| 7 | Tên danh mục trùng hoặc sai độ dài | Không tạo / không lưu | MSG-07 | FR-18, FR-22 |
| 8 | Vượt 50 danh mục tự tạo / 20 định kỳ / 200 giao dịch trong ngày | Chặn tạo thêm | MSG-08 | FR-08, FR-19, FR-24 |
| 9 | Dịch vụ AI quá 3 giây, báo lỗi hoặc đề xuất danh mục không hợp lệ (đã ẩn, khác loại) | Bỏ qua đề xuất, vẫn lưu được | MSG-21 | FR-34 |
| 10 | Bấm "Lưu" nhiều lần liên tiếp | Chỉ tạo 1 giao dịch | — | FR-07 |
| 11 | Thoát app khi đang nhập | Không lưu nháp; mở lại là form trống | — | FR-01 |
| 12 | Đến hạn định kỳ khi máy tắt hoặc mất mạng | Tự động: vẫn ghi đúng ngày · Nhắc: giữ "Chờ xác nhận" | MSG-23 / MSG-22 | FR-28, FR-29, FR-31 |
| 13 | Dịch vụ thông báo đẩy lỗi | Như dòng 12; người dùng thấy kết quả khi mở app | — | FR-28, FR-29 |
| 14 | Bị đăng xuất do đăng nhập trên máy khác | Mất dữ liệu đang nhập | MSG-25 | — (Q-01) |
| 15 | Xoá danh mục tự tạo đang có giao dịch / mẫu định kỳ | Chuyển sang danh mục người dùng chọn | MSG-24 | FR-20 |
| 16 | Xoá danh mục tự tạo chưa được dùng | Hỏi xác nhận trước khi xoá | MSG-28 | FR-20 |
| 17 | Xoá mẫu định kỳ đang có lần "Chờ xác nhận" | Chuyển lần đó sang "Đã huỷ", giữ các giao dịch đã ghi | MSG-26 | FR-27 |
| 18 | Lọc hoặc tìm theo ghi chú không có kết quả | Hiện trạng thái rỗng | MSG-27 | FR-10, FR-11 |
| 19 | Đổi Thu ↔ Chi sau khi đã chọn danh mục | Bỏ chọn danh mục | — | FR-16 |
| 20 | Định kỳ đến hạn khi người dùng đã có 200 giao dịch trong ngày | Vẫn ghi / vẫn cho ghi nhận — giao dịch do định kỳ ghi không tính vào giới hạn | — | FR-28, FR-30 |
| 21 | Mẫu định kỳ dùng danh mục mặc định đã bị ẩn | Vẫn ghi với danh mục đó | MSG-23 / MSG-22 | FR-22, FR-28, FR-29 |
| 22 | Mất mạng khi mở danh sách giao dịch, lọc hoặc tìm | Không hiện dữ liệu cũ, hiện nút "Thử lại" | MSG-05 | FR-09, FR-10, FR-11 |

### 3.2 F2 AI Categorization — Tổng quan (F2.01 chi tiết)

| Mã | Yêu cầu | Chức năng | Ưu tiên | Cách kiểm | Nguồn |
|---|---|---|---|---|---|
| FR-33 | Khi người dùng mở ô danh mục đang trống (kể cả khi chưa có ghi chú), hệ thống phải gửi thông tin giao dịch cho dịch vụ AI và hiện 1 danh mục đề xuất ở đầu danh sách nếu nhận được trong ≤ 3 giây. Đề xuất phải là danh mục đang hiện, cùng loại với giao dịch. | F2.01 | Must | Kiểm thử | BR-03, DEC-03; đề xuất hợp lệ: BA chốt khi viết FRD (2026-12-20) |
| FR-34 | Nếu dịch vụ AI không trả lời trong 3 giây, báo lỗi hoặc đề xuất danh mục không hợp lệ, thì hệ thống phải bỏ qua đề xuất, hiện danh sách danh mục kèm MSG-21 và vẫn cho lưu bình thường. | F2.01 | Must | Kiểm thử | BR-03, DEC-11 |
| FR-35 | Hệ thống phải dùng nguồn danh mục của từng giao dịch (giữ đề xuất / tự chọn / tạo mới) để cải thiện đề xuất cho người dùng đó. `[chi tiết hoá sau]` | F2.02 | Should | Phân tích | BR-04; Feature List (**giả định**) |

Quy tắc: BR-03 (đề xuất khi ô danh mục trống; 1 đề xuất; chờ tối đa 3 giây) → FR-33, FR-34 · BR-04 → FR-35. Lỗi: dòng 9 ở mục 3.1.

### 3.3 F3 Finance Analytics — Tổng quan `[chi tiết hoá sau]`

| Mã | Yêu cầu (mức cao) | Chức năng | Ưu tiên | Cách kiểm | Nguồn |
|---|---|---|---|---|---|
| FR-36 | Hệ thống phải hiện tổng thu, tổng chi và chênh lệch theo tháng / kỳ người dùng chọn. | F3.01 | Must | Kiểm thử | Feature List (**giả định**) |
| FR-37 | Hệ thống phải hiện chi tiêu chia theo danh mục trong kỳ người dùng chọn. | F3.02 | Must | Kiểm thử | Feature List (**giả định**) |
| FR-38 | Hệ thống phải cho người dùng xuất giao dịch của mình ra file. Định dạng, phạm vi xuất: chi tiết hoá sau. | F3.03 | Should | Kiểm thử | DEC-08 |
| FR-39 | Nếu Q-05 chốt có chức năng ngân sách, hệ thống phải cho đặt hạn mức chi theo danh mục / tháng. | F3.04 | Could | Kiểm thử | Feature List, chờ Q-05 |

### 3.4 F4 AI Chatbot — Tổng quan `[chi tiết hoá sau]`

| Mã | Yêu cầu (mức cao) | Chức năng | Ưu tiên | Cách kiểm | Nguồn |
|---|---|---|---|---|---|
| FR-40 | Khi người dùng hỏi bằng tiếng Việt về giao dịch, chi tiêu của mình, hệ thống phải trả lời dựa trên giao dịch của chính người dùng đó. | F4.01 | Should | Demo | Feature List (**giả định**) |
| FR-41 | Khi người dùng hỏi về báo cáo, xu hướng chi tiêu, hệ thống phải trả lời dựa trên số liệu báo cáo của người dùng đó (FR-36, FR-37). | F4.02 | Should | Demo | Feature List (**giả định**) |
| FR-42 | Nếu dịch vụ AI không trả lời được câu hỏi, thì hệ thống phải báo MSG-09 và giữ nguyên câu hỏi để người dùng gửi lại. | F4.01, F4.02 | Should | Kiểm thử | Q-18 |
| FR-43 | Hệ thống phải lưu lịch sử hỏi đáp theo tài khoản để người dùng xem lại; thời gian giữ theo NFR-09. | F4.01, F4.02 | Should | Kiểm thử | Q-19 |

Không có FR cho F4.03 (mức Won't, chờ Q-06).

## 4. Yêu cầu phi chức năng

| Mã | Nhóm | Yêu cầu (kết quả đo được) | Cách kiểm | Ưu tiên | Nguồn |
|---|---|---|---|---|---|
| NFR-01 | Hiệu năng | Người dùng thêm xong 1 giao dịch (từ lúc bấm "+" đến khi thấy MSG-10) trong ≤ 15 giây. | Đo với người dùng thử | Must | Discovery mục 11 |
| NFR-02 | Hiệu năng | Danh sách giao dịch, kết quả lọc / tìm hiện trong ≤ 2 giây. | Kiểm thử | Should | Q-08 |
| NFR-03 | Hiệu năng | Kết quả lưu / sửa / xoá (MSG-10, MSG-11, MSG-12) hiện trong ≤ 2 giây sau khi bấm, khi mạng bình thường. | Kiểm thử | Should | Q-08 |
| NFR-04 | Khả dụng | App dùng được 24/7; bảo trì có kế hoạch được báo trước ≥ 24 giờ. | Theo dõi vận hành | Should | Q-09 |
| NFR-05 | Khả dụng | Lần định kỳ đến hạn được ghi / gửi nhắc trong khoảng 8:00–8:15, kể cả khi máy người dùng tắt hoặc mất mạng. | Kiểm thử | Should | BR-11, Q-08 |
| NFR-06 | Bảo mật & riêng tư | Giao dịch, danh mục, ảnh hoá đơn và lịch sử hỏi đáp chỉ chủ tài khoản xem được. | Kiểm thử | Must | Đề xuất khi viết SRS |
| NFR-07 | Bảo mật & riêng tư | Thông tin gửi cho dịch vụ AI chỉ gồm loại, số tiền, ghi chú của giao dịch (đề xuất danh mục) và câu hỏi cùng số liệu cần để trả lời (chatbot); không gửi ảnh hoá đơn, tên, email, số điện thoại. | Xem xét | Must | Discovery mục 3, Q-10 |
| NFR-08 | Dữ liệu | Sau khi app bị tắt đột ngột hoặc máy khởi động lại, mọi giao dịch đã hiện MSG-10 vẫn còn trong danh sách. | Kiểm thử | Must | Đề xuất khi viết SRS |
| NFR-09 | Dữ liệu | Dữ liệu được giữ tới khi người dùng xoá tài khoản; xoá tài khoản thì xoá hết dữ liệu trong ≤ 30 ngày. Quy định bảo vệ dữ liệu cá nhân áp dụng: chờ Q-11. | Xem xét | Should | Q-11 |
| NFR-10 | Dễ dùng | Giao diện tiếng Việt; số tiền hiện theo dạng `1.000.000 đ`. | Xem xét | Must | Project Profile mục 1 |
| NFR-11 | Tương thích | Chạy trên iOS và Android, 3 phiên bản hệ điều hành gần nhất. | Kiểm thử | Must | Q-12 |
| NFR-12 | Quy mô | Đáp ứng khoảng 1.000 người dùng, mỗi người tối đa 200 giao dịch / ngày. | Phân tích | Should | Discovery mục 2 (**giả định**), BR-17 |

## 5. Yêu cầu dữ liệu

| Nhóm thông tin | Thông tin chính | Quy tắc | Module |
|---|---|---|---|
| Giao dịch | Loại, số tiền, ngày, danh mục, nguồn danh mục, ghi chú, ảnh, thuộc mẫu định kỳ nào (nếu có), thời điểm tạo và sửa gần nhất | BR-02, BR-04, BR-05, BR-17 | F1 |
| Danh mục | Tên, biểu tượng, loại (Thu / Chi), mặc định hay tự tạo, đang ẩn hay hiện | BR-15, BR-16, BR-17 | F1 |
| Mẫu giao dịch định kỳ | Thông tin giao dịch mẫu (không có ảnh), chu kỳ (mỗi 1 ngày / tuần / tháng / năm, không có ngày kết thúc), chế độ, ngày bắt đầu | BR-10, BR-12, BR-13, BR-18 | F1 |
| Lần định kỳ | Ngày đến hạn, trạng thái (Chưa đến hạn / Chờ xác nhận / Đã ghi / Bỏ qua / Đã huỷ), thông tin riêng khi sửa "Chỉ lần này" | BR-11, BR-14, BR-18 | F1 |
| Tin nhắn chat | Câu hỏi, câu trả lời, thời điểm, thuộc tài khoản nào | NFR-06, NFR-09 | F4 |

F2, F3, F4 đọc các nhóm thông tin trên (**giả định**). Tài khoản (Q-01) và Ngân sách (Q-05) chưa ghi vào bảng vì còn chờ câu hỏi mở; sơ đồ dữ liệu dưới đây vẫn vẽ 2 nhóm này, có gắn mã câu hỏi.

**Sơ đồ dữ liệu cả sản phẩm** (nguồn: [pfa-erd.md](../diagrams/pfa-erd.md))

```
TAI_KHOAN — Tài khoản (Q-01)
├─1:n─ GIAO_DICH — Giao dịch ("ghi")
├─1:n─ DANH_MUC — Danh mục ("có bộ riêng": bộ mặc định + tự tạo, BR-15)
│      ├─1:n─ GIAO_DICH ("phân loại": mỗi giao dịch đúng 1 danh mục, BR-02)
│      ├─1:n─ MAU_DINH_KY ("dùng cho")
│      └─1:n─ NGAN_SACH ("giới hạn", Q-05)
├─1:n─ MAU_DINH_KY — Mẫu giao dịch định kỳ ("tạo")
│      └─1:n─ LAN_DINH_KY — Lần định kỳ ("sinh ra")
│             └─0..1:0..1─ GIAO_DICH ("ghi thành": chỉ lần "Đã ghi")
├─1:n─ NGAN_SACH — Ngân sách ("đặt", Q-05)
└─1:n─ TIN_NHAN_CHAT — Tin nhắn chat ("hỏi đáp")
```

> Xem chi tiết: [pfa-erd.html](../diagrams/pfa-erd.html)

## 6. Dịch vụ bên ngoài

| Dịch vụ | Mục đích | Thông tin gửi đi | Khi không trả lời / lỗi | FR |
|---|---|---|---|---|
| Dịch vụ AI | Đề xuất danh mục (F2) | Loại, số tiền, ghi chú của giao dịch; không gửi ảnh, thông tin cá nhân (NFR-07) | Quá 3 giây hoặc lỗi → bỏ qua đề xuất, MSG-21 | FR-33, FR-34 |
| Dịch vụ AI | Trả lời câu hỏi (F4) | Câu hỏi + số liệu cần để trả lời (NFR-07) | Báo MSG-09, giữ câu hỏi để gửi lại | FR-40 → FR-42 |
| Dịch vụ thông báo đẩy | Nhắc / báo giao dịch định kỳ lúc 8:00 | Tên khoản, số tiền | Tự động vẫn ghi; Nhắc vẫn ở "Chờ xác nhận" (mục 3.1, dòng 13) | FR-28, FR-29 |

## 7. Thông báo

| Mã | Câu hiển thị (nguyên văn) | Khi nào | FR |
|---|---|---|---|
| MSG-01 | "Vui lòng nhập số tiền" | Chưa nhập số tiền | FR-03 |
| MSG-02 | "Số tiền phải từ 1.000 đến 10.000.000.000 đ" | Số tiền ngoài giới hạn | FR-03 |
| MSG-03 | "Vui lòng chọn danh mục" | Chưa chọn danh mục | FR-15 |
| MSG-04 | "Không thể chọn ngày trong tương lai" | Chọn ngày tương lai | FR-04, FR-12 |
| MSG-05 | "Không có kết nối mạng. Vui lòng thử lại" | Mất mạng khi lưu / sửa / xoá giao dịch, danh mục, mẫu định kỳ, khi Ghi nhận, hoặc khi mở danh sách / lọc / tìm | FR-06, FR-09, FR-10, FR-11, FR-12, FR-13, FR-18, FR-20, FR-22, FR-23, FR-26, FR-27, FR-30, FR-44 |
| MSG-06 | "Ảnh phải là JPG/PNG và không quá 5MB" | Ảnh sai định dạng hoặc quá 5MB | FR-14 |
| MSG-07 | "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" | Tên danh mục trùng hoặc sai độ dài | FR-18, FR-22 |
| MSG-08 | "Bạn đã đạt giới hạn {số} {loại}" | Vượt giới hạn danh mục / định kỳ / giao dịch trong ngày | FR-08, FR-19, FR-24 |
| MSG-09 | "Chưa trả lời được, vui lòng thử lại" | Chatbot không nhận được câu trả lời từ dịch vụ AI | FR-42 |
| MSG-10 | "Đã lưu giao dịch thành công" + [Về danh sách] [Thêm khoản khác] | Lưu giao dịch | FR-05 |
| MSG-11 | "Đã cập nhật giao dịch" | Sửa giao dịch | FR-12 |
| MSG-12 | "Đã xoá giao dịch" | Xoá giao dịch | FR-13 |
| MSG-13 | "Đã tạo giao dịch định kỳ" | Tạo giao dịch định kỳ | FR-23 |
| MSG-20 | "Xoá giao dịch này? Bạn không thể khôi phục lại" [Huỷ] [Xoá] | Hỏi xác nhận khi xoá | FR-13 |
| MSG-21 | "Chưa có gợi ý, vui lòng chọn danh mục" | Dịch vụ AI quá 3 giây / lỗi | FR-34 |
| MSG-22 | "Hôm nay có khoản {tên} {số tiền} đ. Xác nhận ghi?" [Bỏ qua] [Ghi nhận] | Nhắc định kỳ (thông báo đẩy 8:00) | FR-29 |
| MSG-23 | "Đã tự ghi {tên} {số tiền} đ" | Định kỳ tự động đã ghi (thông báo đẩy 8:00) | FR-28 |
| MSG-24 | "Danh mục có {n} giao dịch. Chuyển sang danh mục:" [chọn, mặc định "Khác"] | Xoá danh mục đang có giao dịch | FR-20 |
| MSG-25 | "Tài khoản đã đăng nhập trên thiết bị khác" | Bị đăng xuất do đăng nhập máy khác | — (Q-01) |
| MSG-26 | "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" [Huỷ] [Xoá] | Hỏi xác nhận khi xoá mẫu định kỳ | FR-27 |
| MSG-27 | "Không tìm thấy giao dịch phù hợp" | Lọc hoặc tìm theo ghi chú không có kết quả | FR-10, FR-11 |
| MSG-28 | "Xoá danh mục này?" [Huỷ] [Xoá] | Hỏi xác nhận khi xoá danh mục tự tạo chưa được dùng | FR-20 |
| MSG-29 | "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên" | Danh sách giao dịch trống (chưa có giao dịch nào) | FR-09 |

MSG-01 → MSG-08, MSG-10 → MSG-25 lấy nguyên văn từ Discovery Expense Tracking mục 9; MSG-09, MSG-26 → MSG-28 do BA chốt khi viết SRS; MSG-29 do BA chốt khi viết user story (2026-12-20).

`{tên}` trong MSG-22 / MSG-23 là ghi chú của mẫu định kỳ (hoặc của lần, nếu sửa "Chỉ lần này"); ghi chú trống thì là tên danh mục (BA chốt khi viết FRD 2026-12-20).

## 8. Tiêu chí thành công

| # | Kết quả nghiệp vụ | Đo bằng | Mốc đạt | Nguồn |
|---|---|---|---|---|
| 1 | Người dùng duy trì thói quen ghi chép | Tỷ lệ người dùng mới vẫn ghi giao dịch ở tuần thứ 4 | ≥ 60% | Discovery mục 11 |
| 2 | Nhập nhanh | Thời gian từ lúc bấm "+" đến lúc lưu xong 1 giao dịch | ≤ 15 giây | Discovery mục 11 |
| 3 | AI đề xuất đúng | Tỷ lệ đề xuất AI được giữ nguyên (theo nguồn danh mục, BR-04) | ≥ 70% | Discovery mục 11 |

F3, F4: chưa có — chờ Discovery Note.

## 9. Ma trận truy vết

| Chức năng | FR | BR | MSG |
|---|---|---|---|
| F1.01 | FR-01 → FR-08 | BR-04, BR-05, BR-06, BR-07, BR-17 | MSG-01, MSG-02, MSG-04, MSG-05, MSG-08, MSG-10 |
| F1.02 | FR-09 | BR-06 | MSG-05, MSG-29 |
| F1.03 | FR-10, FR-11 | BR-06 | MSG-05, MSG-27 |
| F1.04 | FR-12 | BR-05, BR-06, BR-08, BR-19 | MSG-04, MSG-05, MSG-11 |
| F1.05 | FR-13 | BR-06, BR-09, BR-19 | MSG-05, MSG-12, MSG-20 |
| F1.06 | FR-14 | — | MSG-06 |
| F1.07 | FR-15, FR-16, FR-17 | BR-02, BR-08 | MSG-03 |
| F1.08 | FR-18, FR-19, FR-20 | BR-06, BR-16, BR-17 | MSG-05, MSG-07, MSG-08, MSG-24, MSG-28 |
| F1.09 | FR-21, FR-22 | BR-06, BR-15 | MSG-05, MSG-07 |
| F1.10 | FR-23 → FR-27 | BR-06, BR-10, BR-12, BR-13, BR-17, BR-18 | MSG-05, MSG-08, MSG-13, MSG-26 |
| F1.11 | FR-28 → FR-31, FR-44 | BR-06, BR-11, BR-14 | MSG-05, MSG-22, MSG-23 |
| F1.12 | FR-32 | — | — |
| F1.13 | — (Won't) | — | — |
| F1.14 | — (Won't) | BR-06 | — |
| F1.15 | — (Won't) | BR-01 | MSG-25 |
| F2.01 | FR-33, FR-34 | BR-03 | MSG-21 |
| F2.02 | FR-35 | BR-04 | — |
| F3.01 | FR-36 | — | — |
| F3.02 | FR-37 | — | — |
| F3.03 | FR-38 | — | — |
| F3.04 | FR-39 | — | — |
| F4.01 | FR-40, FR-42, FR-43 | — | MSG-09 |
| F4.02 | FR-41, FR-42, FR-43 | — | MSG-09 |
| F4.03 | — (Won't) | — | — |

## 10. Câu hỏi mở

Danh sách đầy đủ câu hỏi của dự án: [project-profile.md](../project-profile.md), mục 9.

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? (ảnh hưởng: BR-01, MSG-25, mọi FR)
- [ ] Q-05: Finance Analytics có chức năng đặt ngân sách không? (ảnh hưởng: FR-39)
- [ ] Q-06: AI Chatbot có cho thêm giao dịch qua chat không? (ảnh hưởng: F4.03)
- [ ] Q-11: Quy định bảo vệ dữ liệu cá nhân nào của Việt Nam áp dụng? Đã chốt: xoá tài khoản thì xoá hết dữ liệu trong ≤ 30 ngày. (ảnh hưởng: NFR-09; liên quan Q-01)
- [ ] Q-16: Thế nào là "khoản chi lặp lại" để gợi ý tạo giao dịch định kỳ? (ảnh hưởng: FR-32)

Đã đóng khi viết SRS: Q-08, Q-09, Q-10, Q-12, Q-13, Q-14, Q-15, Q-17 — kết quả ở [project-profile.md](../project-profile.md) mục 9. Đã đóng sau đó: Q-20 (FR-26, BR-13), Q-21 (FR-09), Q-22 (FR-23, FR-28, FR-29) — BA chốt 2026-12-21.
