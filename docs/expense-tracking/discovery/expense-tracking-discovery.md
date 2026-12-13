---
type: discovery
feature: expense-tracking
status: draft
updated: 2026-12-13
sources:
  - docs/_shared/project-profile.md
  - docs/_shared/glossary.md
---

# Expense Tracking — Discovery Note

## 1. Tóm tắt

| | |
|---|---|
| **Vấn đề** | Người dùng cá nhân không quản lý được các khoản chi, cuối tháng không biết tiền đã đi đâu; ghi chép thủ công dễ quên, ngại nhập |
| **Mục tiêu** | Ghi lại thu chi hằng ngày thật nhanh, phân loại đúng, xem lại được lịch sử — làm nguồn dữ liệu cho AI Categorization, Finance Analytics, AI Chatbot |
| **Trong phạm vi** | Thêm / xem / lọc / sửa / xoá giao dịch thu và chi; AI đề xuất danh mục; giao dịch định kỳ; quản lý danh mục |
| **Ngoài phạm vi** | Đăng nhập / đăng ký (Q-01); xuất dữ liệu Excel/CSV (Finance Analytics); báo cáo, cảnh báo ngân sách (Finance Analytics); nhiều loại tiền tệ; dùng offline |

## 2. Người dùng & bối cảnh

| Vai trò | Nhu cầu chính | Điều kiện truy cập |
|---|---|---|
| Người dùng cá nhân | Ghi một khoản thu/chi trong vài giây, biết tiền đi đâu | Đã đăng nhập; mỗi tài khoản 1 thiết bị (BR-01) |

- **Nền tảng:** app mobile
- **Điểm vào:** nút "+" luôn hiện ở màn hình chính
- **Quy mô dự kiến:** khoảng 1.000 user (giả định)
- **Bối cảnh:** Expense Tracking là feature nền của app Personal Finance Assistant

## 3. Tham khảo thị trường

| Sản phẩm | Cách họ làm | Áp dụng cho mình | Nguồn |
|---|---|---|---|
| Money Lover | Xoá giao dịch phải xác nhận; tạo danh mục ngay khi đang chọn danh mục; giao dịch định kỳ tự ghi khi đến hạn | Xoá có xác nhận (BR-08); tạo danh mục ngay trong form (5.1) | [Help Center](https://moneylover.zendesk.com/hc/en-us/articles/33742206448793-Create-edit-delete-and-merge-categories), [Recurring](https://note.moneylover.me/how-to-add-frequently-incurred-transactions) |
| Wallet by BudgetBakers | Định kỳ chọn Tự động hoặc Thủ công (chờ duyệt); ngày 31 mà tháng không có thì bỏ qua tháng đó; tự nhận ra khoản lặp lại | Cho chọn Tự động / Nhắc xác nhận (BR-09); ngày 29–31 lùi về cuối tháng thay vì bỏ qua (BR-11); nhận diện khoản lặp lại để ở mức Could | [Planned Payments](https://support.budgetbakers.com/hc/en-us/articles/7149523920786) |
| Quicken | Sửa định kỳ: "chỉ lần này" hoặc "lần này và các lần sau" | Áp dụng nguyên cách này (BR-12) | [Quicken Mac Help](https://info.quicken.com/mac/edit-an-existing-scheduled-transaction-in-the-regi) |
| YNAB | Sửa định kỳ chỉ ảnh hưởng các lần sau, không đổi lần đã qua | Không bao giờ sửa lần đã ghi (BR-12) | [YNAB Support](https://support.ynab.com/en_us/editing-and-deleting-scheduled-transactions-a-guide-Skru9yNJo.md) |
| Copilot Money | AI phân loại, học từ những lần user sửa danh mục | Ghi lại user dùng đề xuất AI hay đổi (BR-04) để AI học | [Review](https://www.moneycrashers.com/copilot-money-review/) |
| Monarch Money | AI đọc hoá đơn / đơn hàng để gán danh mục | Chưa áp dụng — ảnh hoá đơn chỉ lưu, không gửi AI (rủi ro dữ liệu) | [Review](https://robberger.com/best-ai-budgeting-apps/) |

Chưa xác minh được: app nào hiện đề xuất danh mục ngay khi user đang nhập tay giao dịch.

## 4. Tính năng (MoSCoW)

- **Must:** thêm giao dịch thu/chi; danh mục bắt buộc; chọn danh mục có sẵn hoặc tạo mới ngay trong form; trường tuỳ chọn (giờ, ghi chú, ví, ảnh hoá đơn); xem danh sách + lọc theo ngày / loại / danh mục; sửa; xoá hẳn có xác nhận; số dư và tổng chi tháng cập nhật ngay.
- **Should:** AI đề xuất danh mục; ghi lại nguồn danh mục; giao dịch định kỳ (Tự động / Nhắc xác nhận, push 8:00); quản lý danh mục (mặc định + tự tạo).
- **Could:** AI nhận ra khoản lặp lại và gợi ý tạo giao dịch định kỳ.
- **Won't (lần này):** nhiều loại tiền tệ; dùng offline; đồng bộ nhiều thiết bị; xuất dữ liệu; thùng rác khôi phục giao dịch.

## 5. Luồng nghiệp vụ

### 5.1 Thêm giao dịch

1. User bấm "+" ở màn hình chính.
2. Hệ thống mở form: loại = Chi, ngày = hôm nay, giờ = hiện tại.
3. User chọn Thu/Chi, nhập số tiền, (tuỳ chọn) ghi chú, ví, ảnh hoá đơn.
4. User mở ô danh mục. Nếu ô đang trống → hệ thống gửi ghi chú, số tiền, giờ và lịch sử của user cho AI → hiện 1 danh mục đề xuất nếu AI trả lời trong 3 giây (BR-03).
5. User chọn: đề xuất của AI / danh mục có sẵn / "+ Tạo danh mục mới".
6. User bấm "Lưu" → hệ thống kiểm tra dữ liệu (mục 8) và kết nối mạng (BR-06).
7. Hợp lệ → lưu giao dịch kèm nguồn danh mục (BR-04) → MSG-10 + [Về danh sách] [Thêm khoản khác]; số dư cập nhật ngay.

```
 USER                         HỆ THỐNG                        AI (dịch vụ ngoài)
  ├─ Bấm "+" ──────────────► Mở form (Chi, hôm nay)
  ├─ Nhập loại, số tiền, ghi chú...
  ├─ Mở ô danh mục
  │                    ┌──────────────────────┐
  │                    │ Ô danh mục trống?    │
  │                    └──────────────────────┘
  │                      │ Không          │ Có
  │                      │                ▼
  │                      │     Gửi thông tin giao dịch ──────► Đề xuất 1 danh mục
  │                      │     Hiện đề xuất ◄───────────────── (quá 3 giây → MSG-21)
  ├─ Chọn: đề xuất AI / danh mục có sẵn / + tạo mới
  ├─ Bấm "Lưu" ────────────► Kiểm tra dữ liệu ── sai ──► MSG-01…06 tại trường sai
  │                                │ đúng
  │                          Có mạng? ── không ──► MSG-07, giữ dữ liệu trên form
  │                                │ có
  │                          Lưu giao dịch + nguồn danh mục
  ◄── MSG-10 + [Về danh sách] [Thêm khoản khác]
```

### 5.2 Xem, sửa, xoá giao dịch

1. User mở danh sách giao dịch, lọc theo khoảng ngày / loại / danh mục.
2. **Sửa:** chọn giao dịch → sửa → "Lưu" → kiểm tra như 5.1 → MSG-11.
3. **Xoá:** chọn giao dịch → "Xoá" → MSG-20 hỏi xác nhận → [Xoá] → xoá hẳn (BR-08) → MSG-12; số dư cập nhật ngay.

### 5.3 Giao dịch định kỳ

1. User tạo định kỳ: nhập như giao dịch thường + chu kỳ + chế độ (BR-09).
2. 8:00 sáng ngày đến hạn (BR-10), kể cả khi user không mở app:
   - **Tự động:** tạo giao dịch + push MSG-23.
   - **Nhắc xác nhận:** push MSG-22 + đưa vào "Chờ xác nhận"; [Ghi nhận] → tạo giao dịch, [Bỏ qua] → không tạo.
3. Ngày đến hạn 29–31 mà tháng không có → ngày cuối tháng (BR-11).
4. Sửa định kỳ → hỏi "Chỉ lần này / Lần này và các lần sau" (BR-12).

```
 HỆ THỐNG (8:00 ngày đến hạn)                          USER
  ├─ Tính ngày đến hạn (29–31 không có → cuối tháng)
  │        ┌──────────────────┐
  │        │ Chế độ Tự động?  │
  │        └──────────────────┘
  │          │ Có             │ Không
  │          ▼                ▼
  │   Tạo giao dịch     Đưa vào "Chờ xác nhận"
  │   Push MSG-23 ───►  Push MSG-22 ────────────────► Mở thông báo
  │                                                     ├─ [Ghi nhận] → tạo giao dịch
  │                                                     └─ [Bỏ qua]   → không tạo
  │                     (không xử lý → giữ "Chờ xác nhận", không tự huỷ — BR-13)
```

### 5.4 Quản lý danh mục

1. Hệ thống có sẵn bộ danh mục mặc định cho Thu và Chi (Q-02).
2. Danh mục mặc định: đổi tên, đổi biểu tượng, ẩn — không xoá (BR-14).
3. Danh mục tự tạo: tạo ở màn hình quản lý hoặc ngay trong form; sửa và xoá được.
4. Xoá danh mục tự tạo đang có giao dịch → user chọn danh mục để chuyển giao dịch sang, mặc định "Khác" (BR-15).

## 6. Quy tắc nghiệp vụ

| Mã | Quy tắc | Áp dụng ở luồng |
|---|---|---|
| BR-01 | Bắt buộc đăng nhập. Mỗi tài khoản chỉ đăng nhập 1 thiết bị; đăng nhập máy mới thì máy cũ bị đăng xuất (MSG-24) | Tất cả |
| BR-02 | Danh mục bắt buộc và phải cùng loại với giao dịch (Thu/Chi) | 5.1, 5.2 |
| BR-03 | AI đề xuất khi user mở ô danh mục đang trống; hiện 1 đề xuất; chờ tối đa 3 giây, quá thì bỏ qua | 5.1 |
| BR-04 | Mỗi giao dịch ghi lại nguồn danh mục: dùng đề xuất AI / tự chọn / tạo mới | 5.1, 5.2 |
| BR-05 | Ngày giao dịch không được ở tương lai (khoản tương lai dùng định kỳ) | 5.1, 5.2 |
| BR-06 | Bắt buộc có mạng mới lưu được | 5.1, 5.2 |
| BR-07 | Bấm "Lưu" nhiều lần liên tiếp chỉ tạo 1 giao dịch | 5.1 |
| BR-08 | Xoá giao dịch là xoá hẳn, luôn hỏi xác nhận trước | 5.2 |
| BR-09 | Định kỳ: chu kỳ ngày / tuần / tháng / năm; chế độ Tự động hoặc Nhắc xác nhận (mặc định Nhắc xác nhận) | 5.3 |
| BR-10 | Tạo giao dịch hoặc gửi nhắc lúc 8:00 sáng ngày đến hạn, qua push | 5.3 |
| BR-11 | Ngày đến hạn 29–31 mà tháng không có → ghi vào ngày cuối tháng | 5.3 |
| BR-12 | Sửa định kỳ: "Chỉ lần này" hoặc "Lần này và các lần sau"; không bao giờ sửa lần đã ghi | 5.3 |
| BR-13 | Lần định kỳ "Chờ xác nhận" không tự huỷ | 5.3 |
| BR-14 | Danh mục mặc định chỉ được đổi tên / biểu tượng / ẩn, không xoá | 5.4 |
| BR-15 | Xoá danh mục tự tạo đang có giao dịch → phải chuyển giao dịch sang danh mục khác (mặc định "Khác") | 5.4 |
| BR-16 | Đổi loại Thu ↔ Chi sau khi đã chọn danh mục → bỏ chọn danh mục, user chọn lại | 5.1, 5.2 |

## 7. Dữ liệu & trạng thái

**Thông tin cần lưu:**
- Giao dịch: loại, số tiền, danh mục, ngày, giờ, ghi chú, ví, ảnh hoá đơn, nguồn danh mục (AI / tự chọn / tạo mới).
- Danh mục: tên, biểu tượng, loại (Thu/Chi), mặc định hay tự tạo, đang ẩn hay hiện.
- Giao dịch định kỳ: thông tin giao dịch mẫu, chu kỳ, chế độ, ngày bắt đầu.
- Lần định kỳ: ngày đến hạn, trạng thái.

| Đối tượng | Trạng thái từ | Sang | Khi nào |
|---|---|---|---|
| Lần định kỳ | Chưa đến hạn | Chờ xác nhận | 8:00 ngày đến hạn, chế độ Nhắc xác nhận |
| Lần định kỳ | Chưa đến hạn | Đã ghi | 8:00 ngày đến hạn, chế độ Tự động |
| Lần định kỳ | Chờ xác nhận | Đã ghi | User bấm [Ghi nhận] |
| Lần định kỳ | Chờ xác nhận | Bỏ qua | User bấm [Bỏ qua] |
| Danh mục mặc định | Hiện | Ẩn (có thể hiện lại) | User ẩn danh mục |

## 8. Kiểm tra dữ liệu & giới hạn

| Trường / tham số | Bắt buộc | Quy tắc / giá trị |
|---|---|---|
| Loại | ✅ | Thu hoặc Chi; mặc định Chi |
| Số tiền | ✅ | VND, số nguyên, 1.000 – 10.000.000.000 |
| Danh mục | ✅ | Cùng loại với giao dịch (BR-02) |
| Ngày | ✅ | Mặc định hôm nay; không ở tương lai (BR-05) |
| Giờ | — | Mặc định giờ hiện tại |
| Ghi chú | — | Tối đa 200 ký tự |
| Ví / nguồn tiền | — | Tiền mặt / Thẻ / Ví điện tử |
| Ảnh hoá đơn | — | Tối đa 1 ảnh, ≤ 5MB, JPG/PNG |
| Tên danh mục mới | ✅ khi tạo | 2–30 ký tự, không trùng danh mục có sẵn |
| Chu kỳ định kỳ | ✅ khi tạo | Ngày / Tuần / Tháng / Năm |
| Danh mục tự tạo tối đa | | 50 / tài khoản |
| Giao dịch định kỳ tối đa | | 20 / tài khoản |
| Thời gian chờ AI | | 3 giây |
| Số đề xuất AI | | 1 |

## 9. Thông báo

| Mã | Loại | Khi nào | Nội dung (nguyên văn) |
|---|---|---|---|
| MSG-01 | Lỗi | Chưa nhập số tiền | "Vui lòng nhập số tiền" |
| MSG-02 | Lỗi | Số tiền ngoài khoảng | "Số tiền phải từ 1.000đ đến 10.000.000.000đ" |
| MSG-03 | Lỗi | Chưa chọn danh mục | "Vui lòng chọn danh mục" |
| MSG-04 | Lỗi | Chọn ngày tương lai | "Không thể chọn ngày trong tương lai" |
| MSG-05 | Lỗi | Tên danh mục trùng | "Danh mục này đã tồn tại" |
| MSG-06 | Lỗi | Ảnh quá 5MB | "Ảnh vượt quá 5MB, vui lòng chọn ảnh khác" |
| MSG-07 | Lỗi | Mất mạng khi lưu | "Không có kết nối mạng. Vui lòng thử lại" |
| MSG-10 | Thành công | Lưu giao dịch | "Đã lưu giao dịch thành công" + [Về danh sách] [Thêm khoản khác] |
| MSG-11 | Thành công | Sửa giao dịch | "Đã cập nhật giao dịch" |
| MSG-12 | Thành công | Xoá giao dịch | "Đã xoá giao dịch" |
| MSG-13 | Thành công | Tạo danh mục | "Đã tạo danh mục {tên}" |
| MSG-20 | Thông tin | Xác nhận xoá | "Bạn chắc chắn muốn xoá giao dịch này? Hành động này không thể hoàn tác." [Huỷ] [Xoá] |
| MSG-21 | Thông tin | AI quá 3 giây | "Chưa có gợi ý, vui lòng chọn danh mục" |
| MSG-22 | Thông tin | Nhắc định kỳ | "Đến hạn: {tên} {số tiền}. Ghi nhận ngay?" [Bỏ qua] [Ghi nhận] |
| MSG-23 | Thông tin | Định kỳ tự động đã ghi | "Đã tự ghi {tên} {số tiền}" |
| MSG-24 | Thông tin | Bị đăng xuất do đăng nhập máy khác | "Tài khoản đã đăng nhập trên thiết bị khác" |

## 10. Ngoại lệ

| Tình huống | Hệ thống xử lý | User thấy gì |
|---|---|---|
| Mất mạng lúc bấm Lưu | Không lưu; giữ nguyên dữ liệu trên form | MSG-07, bấm Lưu lại khi có mạng |
| AI lỗi hoặc quá 3 giây | Bỏ qua đề xuất | MSG-21, tự chọn danh mục, lưu bình thường |
| Thoát app khi đang nhập | Không lưu nháp | Mở lại là form trống |
| Bị đăng xuất khi đang nhập (đăng nhập máy khác) | Dữ liệu đang nhập bị mất | MSG-24 |
| Bấm Lưu 2 lần (mạng chậm) | Chỉ tạo 1 giao dịch (BR-07) | 1 giao dịch trong danh sách |
| Lần định kỳ chờ xác nhận không được xử lý | Giữ ở "Chờ xác nhận" (BR-13) | Vẫn thấy trong danh sách chờ |
| Chưa có giao dịch nào | — | Màn hình trống, gợi ý bấm "+" |
| Lọc không ra kết quả | — | "Không có giao dịch phù hợp", cho xoá bộ lọc |
| Đạt giới hạn 50 danh mục / 20 định kỳ | Chặn tạo thêm | Thông báo (nội dung chốt ở SRS) |

## 11. Giả định, rủi ro & chỉ số thành công

**Giả định:**
- Quy mô khoảng 1.000 user; chỉ app mobile; chỉ VND.
- Đăng nhập / đăng ký do một feature khác đảm nhận (Q-01).
- Đề xuất danh mục dùng một dịch vụ AI bên ngoài.

| Rủi ro | Khả năng | Ảnh hưởng nghiệp vụ | Cách phòng |
|---|---|---|---|
| User ngại nhập tay, bỏ app sau vài tuần | Thường | Không có dữ liệu cho Analytics và Chatbot | Form chỉ 3 trường bắt buộc, AI đề xuất danh mục, giao dịch định kỳ |
| AI đề xuất sai nhiều, user mất niềm tin | Thỉnh thoảng | User bỏ qua đề xuất, phân loại kém | Theo dõi tỷ lệ giữ đề xuất (BR-04); dưới ngưỡng (Q-03) thì xem lại |
| Lộ dữ liệu tài chính cá nhân | Hiếm | Mất uy tín, vi phạm quy định bảo vệ dữ liệu cá nhân | Chỉ gửi AI thông tin cần thiết, không gửi ảnh hoá đơn |

**Chỉ số thành công:**
- ≥ 60% user còn có giao dịch ở tuần thứ 4 sau đăng ký.
- Thêm 1 giao dịch mất ≤ 15 giây.
- ≥ 70% giao dịch giữ nguyên danh mục AI đề xuất.

## 12. Nhật ký quyết định

| Mã | Quyết định | Lý do / phương án đã bỏ |
|---|---|---|
| DEC-01 | Ghi cả thu và chi | Ý tưởng ban đầu chỉ nói "chi tiêu"; cần khoản thu để Finance Analytics tính được số dư và tỷ lệ tiết kiệm |
| DEC-02 | Danh mục bắt buộc trước khi lưu; bỏ phương án "AI phân loại sau" | **Mâu thuẫn phát hiện khi phỏng vấn:** BA xác nhận hình luồng có nhánh "Chưa phân loại", nhưng sau đó yêu cầu "luôn bắt phân loại trước khi lưu" → chốt theo yêu cầu sau, bỏ trạng thái "Chưa phân loại" |
| DEC-03 | AI đề xuất khi user mở ô danh mục đang trống, kể cả khi không có ghi chú | Phương án đã bỏ: chỉ đề xuất khi có ghi chú. Dựa thêm vào số tiền, giờ, lịch sử để vẫn đề xuất được |
| DEC-04 | Xoá giao dịch là xoá hẳn, có hỏi xác nhận | Phương án đã bỏ: thùng rác khôi phục N ngày. Xác nhận theo cách Money Lover |
| DEC-05 | Định kỳ cho chọn Tự động / Nhắc xác nhận; ngày 29–31 lùi về cuối tháng | Theo Wallet, nhưng không bỏ qua tháng thiếu ngày như Wallet |
| DEC-06 | Sửa định kỳ: "Chỉ lần này / Lần này và các lần sau" | Theo Quicken; không sửa lần đã ghi theo YNAB |
| DEC-07 | Danh mục mặc định không xoá được | Finance Analytics cần bộ danh mục ổn định để so sánh giữa các tháng |
| DEC-08 | Chỉ online, 1 thiết bị / tài khoản, xuất dữ liệu thuộc Finance Analytics | Giảm phạm vi: không cần đồng bộ nhiều thiết bị và xử lý dữ liệu offline |

## 13. Câu hỏi mở

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc feature nào? 4 feature hiện tại chưa có Đăng nhập/Tài khoản.
- [ ] Q-02: Bộ danh mục mặc định cụ thể gồm những gì (Thu và Chi)?
- [ ] Q-03: Ngưỡng tỷ lệ giữ đề xuất AI để coi là "tốt" là bao nhiêu?
- [ ] Q-04: Có giới hạn số giao dịch mỗi ngày để chống spam không?
