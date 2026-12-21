---
type: discovery
feature: expense-tracking
status: draft
updated: 2026-12-13
sources:
  - docs/_product/project-profile.md
  - docs/_shared/glossary.md
  - docs/_product/product-scope.md
---

# Expense Tracking — Discovery Note

## 1. Tóm tắt

| | |
|---|---|
| **Vấn đề** | Người dùng cá nhân không quản lý được các khoản chi, cuối tháng không biết tiền đã đi đâu; ghi chép thủ công (sổ tay, Excel) dễ quên, ngại nhập nên dữ liệu không đầy đủ |
| **Mục tiêu** | Ghi lại từng khoản thu và chi hằng ngày trên điện thoại chỉ trong vài giây, có phân loại theo danh mục — làm nguồn dữ liệu cho AI Categorization, Finance Analytics, AI Chatbot |
| **Trong phạm vi** | Thêm / xem / lọc / sửa / xoá giao dịch thu và chi; AI đề xuất danh mục; giao dịch định kỳ; quản lý danh mục |
| **Ngoài phạm vi** | Đăng nhập / đăng ký (Q-01); báo cáo, biểu đồ, ngân sách, xuất Excel/CSV (Finance Analytics); nhiều loại tiền tệ; dùng offline; nhiều thiết bị cùng lúc |

## 2. Người dùng & bối cảnh

| Vai trò | Nhu cầu chính | Điều kiện truy cập |
|---|---|---|
| Người dùng cá nhân (đi làm, có thu nhập hằng tháng, chi tiêu lặt vặt hằng ngày) | Ghi một khoản thu/chi trong vài giây, biết tiền đi đâu | Đã đăng nhập; mỗi tài khoản 1 thiết bị (BR-01) |

- **Nền tảng:** app mobile, chỉ dùng khi có mạng
- **Điểm vào:** nút "+" luôn hiện ở màn hình chính; danh sách giao dịch ở tab chính
- **Quy mô dự kiến:** khoảng 1.000 user (giả định)
- **Vì sao làm trước:** 3 module còn lại đều cần dữ liệu giao dịch — không có Expense Tracking thì AI không có gì để phân loại, báo cáo không có số liệu, chatbot không có gì để trả lời

## 3. Tham khảo thị trường

| Sản phẩm | Cách họ làm | Áp dụng cho mình | Nguồn |
|---|---|---|---|
| Money Lover | Xoá giao dịch phải xác nhận; tạo danh mục ngay khi đang chọn danh mục; giao dịch định kỳ tự ghi khi đến hạn | Xoá có xác nhận (BR-09); tạo danh mục ngay trong form (5.1) | [Help Center](https://moneylover.zendesk.com/hc/en-us/articles/33742206448793-Create-edit-delete-and-merge-categories), [Recurring](https://note.moneylover.me/how-to-add-frequently-incurred-transactions) |
| Wallet by BudgetBakers | Định kỳ chọn Tự động hoặc Thủ công (chờ duyệt); ngày 31 mà tháng không có thì bỏ qua tháng đó; tự nhận ra khoản lặp lại | Cho chọn Tự động / Nhắc xác nhận (BR-10); ngày 29–31 lùi về cuối tháng thay vì bỏ qua (BR-12); nhận diện khoản lặp lại để ở mức Could | [Planned Payments](https://support.budgetbakers.com/hc/en-us/articles/7149523920786) |
| Quicken | Sửa định kỳ: "chỉ lần này" hoặc "lần này và các lần sau" | Áp dụng nguyên cách này (BR-13) | [Quicken Mac Help](https://info.quicken.com/mac/edit-an-existing-scheduled-transaction-in-the-regi) |
| YNAB | Sửa định kỳ chỉ ảnh hưởng các lần sau, không đổi lần đã qua | Không bao giờ sửa lần đã ghi (BR-13) | [YNAB Support](https://support.ynab.com/en_us/editing-and-deleting-scheduled-transactions-a-guide-Skru9yNJo.md) |
| Copilot Money | AI phân loại, học từ những lần user sửa danh mục | Ghi lại nguồn danh mục (BR-04) để AI học | [Review](https://www.moneycrashers.com/copilot-money-review/) |
| Monarch Money | AI đọc hoá đơn / đơn hàng để gán danh mục | Chưa áp dụng — ảnh hoá đơn chỉ ở mức Could, chỉ lưu, không gửi AI | [Review](https://robberger.com/best-ai-budgeting-apps/) |

Chưa xác minh được: app nào hiện đề xuất danh mục ngay khi user đang nhập tay giao dịch.

## 4. Tính năng (MoSCoW)

- **Must:** thêm, xem danh sách, sửa, xoá giao dịch thu/chi; danh mục bắt buộc; AI đề xuất danh mục khi ô danh mục trống.
- **Should:** giao dịch định kỳ; quản lý danh mục tự tạo; lọc / tìm giao dịch.
- **Could:** đính kèm 1 ảnh hoá đơn; tự nhận ra khoản chi lặp lại để gợi ý tạo giao dịch định kỳ.
- **Won't (lần này):** nhiều loại tiền tệ; dùng offline; nhiều thiết bị cùng lúc.

## 5. Luồng nghiệp vụ

### 5.1 Thêm giao dịch

1. User bấm "+" ở màn hình chính.
2. Hệ thống mở form: loại = Chi, ngày = hôm nay.
3. User chọn Thu/Chi, nhập số tiền, ngày, (tuỳ chọn) ghi chú, ảnh. Hệ thống kiểm tra số tiền hợp lệ (mục 8); sai thì báo lỗi, giữ form.
4. User mở ô danh mục. Nếu ô đang trống → hệ thống gọi AI Categorization; AI trả lời trong 3 giây thì hiện 1 đề xuất ở đầu danh sách, quá 3 giây thì chỉ hiện danh sách kèm MSG-21 (BR-03).
5. User chọn: giữ đề xuất AI / chọn danh mục có sẵn / "+ Tạo danh mục mới".
6. User bấm "Lưu" → hệ thống kiểm tra dữ liệu (mục 8) và kết nối mạng (BR-06); mất mạng thì báo MSG-05, giữ form.
7. Hợp lệ → lưu giao dịch kèm nguồn danh mục (BR-04) → MSG-10 + [Về danh sách] [Thêm khoản khác].

```
 USER                                   HỆ THỐNG
 ────                                   ────────
 (1) Bấm "+"
        │
        ▼
 (2) Nhập: Thu/Chi, số tiền ──────────► Kiểm tra số tiền hợp lệ? ──Không──► Báo lỗi, giữ form
     ngày (mặc định hôm nay),                    │Có
     ghi chú, ảnh (tuỳ chọn)                     ▼
        │
        ▼
 (3) Mở ô Danh mục
        │
        ├── Ô đang trống? ──Có──────────► Gọi AI CATEGORIZATION
        │                                 ┌─ Có kết quả ≤3 giây? ─┐
        │                                 │Có                     │Không
        │                                 ▼                       ▼
        │                        Hiện 1 đề xuất ở đầu     Chỉ hiện danh sách
        │                        danh sách                 + MSG-21
        │                                 │                       │
        ▼                                 └───────────┬───────────┘
 (4) Chọn: giữ đề xuất AI / chọn danh mục có sẵn / tạo danh mục mới
        │
        ▼
 (5) Bấm "Lưu" ───────────────────────► Có mạng? ──Không──► MSG-05, giữ form
                                                │Có
                                                ▼
                                        Lưu giao dịch + nguồn danh mục (AI / user)
                                                │
                                                ▼
 (6) Thấy MSG-10 + 2 nút: [Về danh sách] [Thêm khoản khác]
```

> Xem dạng hình: [expense-tracking-flows.html](../diagrams/expense-tracking-flows.html) — mục 1 (F1.01)

### 5.2 Xem, lọc, sửa, xoá giao dịch

1. User mở tab Giao dịch.
2. Hệ thống hiện giao dịch mới nhất lên đầu, nhóm theo ngày, kèm tổng thu và tổng chi của tháng.
3. User lọc theo tháng, theo Thu/Chi, theo danh mục, hoặc tìm theo ghi chú.
4. **Sửa:** chọn giao dịch → sửa → "Lưu" → kiểm tra như 5.1 → MSG-11.
5. **Xoá:** chọn giao dịch → "Xoá" → MSG-20 hỏi xác nhận → [Xoá] → xoá hẳn, không có thùng rác (BR-09) → MSG-12.

### 5.3 Giao dịch định kỳ

1. User tạo mẫu: nhập như giao dịch thường + chu kỳ (ngày / tuần / tháng / năm) + chế độ (Tự động / Nhắc xác nhận, mặc định Nhắc xác nhận) (BR-10) → MSG-13.
2. 8:00 sáng ngày đến hạn (BR-11), kể cả khi user không mở app:
   - **Tự động:** hệ thống ghi giao dịch + gửi thông báo đẩy MSG-23.
   - **Nhắc xác nhận:** gửi thông báo đẩy MSG-22 + đưa vào danh sách "Chờ xác nhận"; [Ghi nhận] → tạo giao dịch với ngày đến hạn, [Bỏ qua] → không tạo.
3. Ngày đến hạn 29–31 mà tháng không có → ngày cuối tháng (BR-12).
4. Sửa giao dịch định kỳ → hỏi "Chỉ lần này / Lần này và các lần sau" (BR-13).

```
 HỆ THỐNG (8:00 ngày đến hạn)                          USER
  ├─ Tính ngày đến hạn (29–31 không có → cuối tháng)
  │        ┌──────────────────┐
  │        │ Chế độ Tự động?  │
  │        └──────────────────┘
  │          │ Có             │ Không
  │          ▼                ▼
  │   Ghi giao dịch     Đưa vào "Chờ xác nhận"
  │   Push MSG-23 ───►  Push MSG-22 ────────────────► Mở thông báo
  │                                                     ├─ [Ghi nhận] → tạo giao dịch (ngày đến hạn)
  │                                                     └─ [Bỏ qua]   → không tạo
  │                     (không xử lý → giữ "Chờ xác nhận", không tự huỷ — BR-14)
```

> Xem dạng hình: [expense-tracking-flows.html](../diagrams/expense-tracking-flows.html) — mục 3 (F1.11)

### 5.4 Quản lý danh mục

1. Hệ thống có sẵn bộ danh mục mặc định: 10 danh mục Chi, 5 danh mục Thu (mục 8).
2. Danh mục mặc định: đổi tên, đổi biểu tượng, ẩn — không xoá (BR-15).
3. Danh mục tự tạo: tạo ở màn hình quản lý hoặc ngay trong form; sửa và xoá được.
4. Xoá danh mục tự tạo đang có giao dịch → MSG-24, user chọn danh mục để chuyển giao dịch và mẫu định kỳ sang, mặc định "Khác" (BR-16).

## 6. Quy tắc nghiệp vụ

| Mã | Quy tắc | Áp dụng ở luồng |
|---|---|---|
| BR-01 | Bắt buộc đăng nhập. Mỗi tài khoản chỉ đăng nhập 1 thiết bị; đăng nhập máy mới thì máy cũ bị đăng xuất (MSG-25) | Tất cả |
| BR-02 | Danh mục bắt buộc và phải cùng loại với giao dịch (Thu/Chi) | 5.1, 5.2 |
| BR-03 | AI đề xuất khi user mở ô danh mục đang trống; hiện 1 đề xuất; chờ tối đa 3 giây, quá thì bỏ qua và hiện MSG-21 | 5.1 |
| BR-04 | Mỗi giao dịch ghi lại nguồn danh mục: giữ đề xuất AI / tự chọn / tạo mới | 5.1, 5.2 |
| BR-05 | Ngày giao dịch không được ở tương lai (khoản tương lai dùng định kỳ) | 5.1, 5.2 |
| BR-06 | Bắt buộc có mạng mới lưu được | 5.1, 5.2 |
| BR-07 | Bấm "Lưu" nhiều lần liên tiếp chỉ tạo 1 giao dịch | 5.1 |
| BR-08 | Đổi loại Thu ↔ Chi sau khi đã chọn danh mục → bỏ chọn danh mục, user chọn lại | 5.1, 5.2 |
| BR-09 | Xoá giao dịch là xoá hẳn, luôn hỏi xác nhận trước | 5.2 |
| BR-10 | Định kỳ: chu kỳ ngày / tuần / tháng / năm; chế độ Tự động hoặc Nhắc xác nhận (mặc định Nhắc xác nhận) | 5.3 |
| BR-11 | Ghi giao dịch hoặc gửi nhắc lúc 8:00 sáng ngày đến hạn, qua thông báo đẩy | 5.3 |
| BR-12 | Ngày đến hạn 29–31 mà tháng không có → ghi vào ngày cuối tháng | 5.3 |
| BR-13 | Sửa định kỳ: "Chỉ lần này" hoặc "Lần này và các lần sau"; không bao giờ sửa lần đã ghi | 5.3 |
| BR-14 | Lần định kỳ "Chờ xác nhận" không tự huỷ; xác nhận muộn vẫn ghi theo ngày đến hạn | 5.3 |
| BR-15 | Danh mục mặc định chỉ được đổi tên / biểu tượng / ẩn, không xoá | 5.4 |
| BR-16 | Xoá danh mục tự tạo đang có giao dịch → phải chuyển giao dịch và mẫu định kỳ sang danh mục khác (mặc định "Khác") | 5.4 |
| BR-17 | Giới hạn mỗi tài khoản: 50 danh mục tự tạo, 20 giao dịch định kỳ, 200 giao dịch/ngày; vượt thì chặn và báo MSG-08 | 5.1, 5.3, 5.4 |

## 7. Dữ liệu & trạng thái

**Thông tin cần lưu:**
- Giao dịch: loại, số tiền, ngày, danh mục, nguồn danh mục (giữ đề xuất AI / tự chọn / tạo mới), ghi chú, ảnh, thuộc mẫu định kỳ nào (nếu có), thời điểm tạo và sửa gần nhất.
- Danh mục: tên, biểu tượng, loại (Thu/Chi), mặc định hay tự tạo, đang ẩn hay hiện.
- Mẫu giao dịch định kỳ: thông tin giao dịch mẫu, chu kỳ, chế độ, ngày bắt đầu.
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
| Ngày | ✅ | Mặc định hôm nay; không ở tương lai (BR-05) |
| Danh mục | ✅ | Cùng loại với giao dịch (BR-02) |
| Ghi chú | — | Tối đa 200 ký tự |
| Ảnh hoá đơn | — | Tối đa 1 ảnh, ≤ 5MB, JPG/PNG |
| Tên danh mục tự tạo | ✅ khi tạo | 2–30 ký tự, không trùng tên trong cùng loại |
| Chu kỳ định kỳ | ✅ khi tạo | Ngày / Tuần / Tháng / Năm |
| Danh mục tự tạo tối đa | | 50 / tài khoản |
| Giao dịch định kỳ tối đa | | 20 / tài khoản |
| Giao dịch tối đa mỗi ngày | | 200 / tài khoản |
| Thời gian chờ AI | | 3 giây |
| Số đề xuất AI | | 1 |
| Danh mục Chi mặc định (10) | | Ăn uống, Di chuyển, Mua sắm, Hoá đơn & tiện ích, Nhà ở, Sức khoẻ, Giáo dục, Giải trí, Gia đình & quà tặng, Khác |
| Danh mục Thu mặc định (5) | | Lương, Thưởng, Kinh doanh, Được tặng, Khác |

## 9. Thông báo

| Mã | Loại | Khi nào | Nội dung (nguyên văn) |
|---|---|---|---|
| MSG-01 | Lỗi | Chưa nhập số tiền | "Vui lòng nhập số tiền" |
| MSG-02 | Lỗi | Số tiền ngoài giới hạn | "Số tiền phải từ 1.000 đến 10.000.000.000 đ" |
| MSG-03 | Lỗi | Chưa chọn danh mục | "Vui lòng chọn danh mục" |
| MSG-04 | Lỗi | Chọn ngày tương lai | "Không thể chọn ngày trong tương lai" |
| MSG-05 | Lỗi | Mất mạng khi lưu | "Không có kết nối mạng. Vui lòng thử lại" |
| MSG-06 | Lỗi | Ảnh sai định dạng hoặc quá 5MB | "Ảnh phải là JPG/PNG và không quá 5MB" |
| MSG-07 | Lỗi | Tên danh mục trùng hoặc sai độ dài | "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" |
| MSG-08 | Lỗi | Vượt giới hạn (danh mục / định kỳ / số giao dịch trong ngày) | "Bạn đã đạt giới hạn {số} {loại}" |
| MSG-10 | Thành công | Lưu giao dịch | "Đã lưu giao dịch thành công" + [Về danh sách] [Thêm khoản khác] |
| MSG-11 | Thành công | Sửa giao dịch | "Đã cập nhật giao dịch" |
| MSG-12 | Thành công | Xoá giao dịch | "Đã xoá giao dịch" |
| MSG-13 | Thành công | Tạo giao dịch định kỳ | "Đã tạo giao dịch định kỳ" |
| MSG-20 | Thông tin | Hỏi xác nhận khi xoá | "Xoá giao dịch này? Bạn không thể khôi phục lại" [Huỷ] [Xoá] |
| MSG-21 | Thông tin | AI quá 3 giây | "Chưa có gợi ý, vui lòng chọn danh mục" |
| MSG-22 | Thông tin | Nhắc định kỳ (thông báo đẩy 8:00) | "Hôm nay có khoản {tên} {số tiền} đ. Xác nhận ghi?" [Bỏ qua] [Ghi nhận] |
| MSG-23 | Thông tin | Định kỳ tự động đã ghi (thông báo đẩy 8:00) | "Đã tự ghi {tên} {số tiền} đ" |
| MSG-24 | Thông tin | Xoá danh mục đang có giao dịch | "Danh mục có {n} giao dịch. Chuyển sang danh mục:" [chọn, mặc định "Khác"] |
| MSG-25 | Thông tin | Bị đăng xuất do đăng nhập máy khác | "Tài khoản đã đăng nhập trên thiết bị khác" |

## 10. Ngoại lệ

| Tình huống | Hệ thống xử lý | User thấy gì |
|---|---|---|
| AI không trả lời trong 3 giây hoặc lỗi | Bỏ qua đề xuất | MSG-21, tự chọn danh mục, lưu bình thường |
| Mất mạng lúc bấm Lưu | Không lưu; giữ nguyên dữ liệu trên form | MSG-05, bấm Lưu lại khi có mạng |
| Thoát app khi đang nhập | Không lưu nháp | Mở lại là form trống |
| Bấm Lưu 2 lần (mạng chậm) | Chỉ tạo 1 giao dịch (BR-07) | 1 giao dịch trong danh sách |
| Đến hạn định kỳ khi máy tắt hoặc mất mạng | Tự động: vẫn ghi đúng ngày. Nhắc xác nhận: giữ "Chờ xác nhận" (BR-14) | Xác nhận muộn vẫn ghi theo ngày đến hạn |
| Định kỳ ngày 29–31, tháng không có ngày đó | Ghi vào ngày cuối tháng (BR-12) | Giao dịch ở ngày cuối tháng |
| Bị đăng xuất khi đang nhập (đăng nhập máy khác) | Dữ liệu đang nhập bị mất | MSG-25 |
| Xoá danh mục đang dùng trong mẫu định kỳ | Mẫu chuyển sang danh mục thay thế user chọn (BR-16) | MSG-24 |
| Đạt giới hạn 50 danh mục / 20 định kỳ / 200 giao dịch trong ngày | Chặn tạo thêm (BR-17) | MSG-08 |

## 11. Giả định, rủi ro & chỉ số thành công

**Giả định:**
- Quy mô khoảng 1.000 user; chỉ app mobile; chỉ VND.
- Đăng nhập / đăng ký do một module khác đảm nhận (Q-01).
- Đề xuất danh mục dùng một dịch vụ AI bên ngoài.

| Rủi ro | Khả năng | Ảnh hưởng nghiệp vụ | Cách phòng |
|---|---|---|---|
| User ngại nhập, bỏ app sau vài ngày | Thường | Không có dữ liệu cho 3 module còn lại | Nhập ≤ 15 giây; định kỳ tự ghi; nút "Thêm khoản khác" để nhập liên tiếp |
| AI đề xuất sai nhiều, user mất niềm tin | Thỉnh thoảng | Phân loại kém, báo cáo sai | Theo dõi tỷ lệ giữ đề xuất (BR-04); dưới 70% thì xem lại AI |
| Danh mục tự tạo lộn xộn | Thỉnh thoảng | Báo cáo so sánh giữa các tháng kém chính xác | Giữ danh mục mặc định cố định (BR-15); giới hạn 50 danh mục tự tạo (BR-17) |

**Chỉ số thành công:**
- ≥ 60% user mới vẫn ghi giao dịch ở tuần thứ 4.
- Thêm 1 giao dịch mất ≤ 15 giây (từ lúc bấm "+" đến lúc lưu xong).
- ≥ 70% đề xuất AI được user giữ nguyên.

## 12. Nhật ký quyết định

| Mã | Quyết định | Lý do / phương án đã bỏ |
|---|---|---|
| DEC-01 | Ghi cả thu và chi | Cần khoản thu để Finance Analytics tính được số dư và tỷ lệ tiết kiệm |
| DEC-02 | Danh mục bắt buộc trước khi lưu | Phương án đã bỏ: lưu trước, AI phân loại sau (trạng thái "Chưa phân loại"). Dữ liệu luôn có danh mục thì báo cáo mới đúng |
| DEC-03 | AI đề xuất khi user mở ô danh mục đang trống, kể cả khi không có ghi chú; 1 đề xuất, chờ tối đa 3 giây | Phương án đã bỏ: chỉ đề xuất khi có ghi chú |
| DEC-04 | Xoá giao dịch là xoá hẳn, có hỏi xác nhận | Phương án đã bỏ: thùng rác khôi phục N ngày. Xác nhận theo cách Money Lover |
| DEC-05 | Định kỳ cho chọn Tự động / Nhắc xác nhận; ngày 29–31 lùi về cuối tháng | Theo Wallet, nhưng không bỏ qua tháng thiếu ngày như Wallet |
| DEC-06 | Sửa định kỳ: "Chỉ lần này / Lần này và các lần sau" | Theo Quicken; không sửa lần đã ghi theo YNAB |
| DEC-07 | Danh mục mặc định không xoá được, chỉ đổi tên / biểu tượng / ẩn | Finance Analytics cần bộ danh mục ổn định để so sánh giữa các tháng |
| DEC-08 | Chỉ online, 1 thiết bị / tài khoản, xuất dữ liệu thuộc Finance Analytics | Giảm phạm vi: không cần đồng bộ nhiều thiết bị và xử lý dữ liệu offline |
| DEC-09 | Bộ danh mục mặc định: 10 Chi, 5 Thu (mục 8) | Đủ bao phủ chi tiêu cá nhân phổ biến; có "Khác" cho cả 2 loại |
| DEC-10 | Giới hạn 200 giao dịch/ngày mỗi tài khoản | Chặn nhập rác; người dùng cá nhân bình thường không chạm tới |
| DEC-11 | Giữ thông báo khi AI quá 3 giây (MSG-21), thông báo khi định kỳ tự ghi (MSG-23), danh sách "Chờ xác nhận" có [Bỏ qua] | **Mâu thuẫn phát hiện khi tổng hợp:** bản nháp vòng 5–6 không có 3 điểm này, khác với cách đã chốt trước đó → BA chốt giữ, để user luôn biết hệ thống đã làm gì |
| DEC-12 | Giới hạn 200 giao dịch/ngày (DEC-10) kiểm khi bấm Lưu, đếm theo ngày tạo giao dịch | Chặn nhập rác đúng lúc ghi, khớp user flow. Phương án đã bỏ: kiểm khi bấm "+" |

## 13. Câu hỏi mở

- [ ] Q-01: Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? 4 module hiện tại chưa có Đăng nhập/Tài khoản.
- [x] Q-02: Bộ danh mục mặc định gồm những gì (Thu và Chi)? → Đã chốt: DEC-09, mục 8.
- [x] Q-03: Ngưỡng tỷ lệ giữ đề xuất AI để coi là "tốt" là bao nhiêu? → Đã chốt: ≥ 70%, mục 11.
- [x] Q-04: Có giới hạn số giao dịch mỗi ngày để chống nhập rác không? → Đã chốt: 200 giao dịch/ngày, DEC-10, BR-17.
