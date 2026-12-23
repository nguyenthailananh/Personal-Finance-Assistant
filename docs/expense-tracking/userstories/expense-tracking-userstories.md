---
type: userstories
feature: expense-tracking
status: draft
updated: 2026-12-23
sources:
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
  - docs/expense-tracking/wireframes/expense-tracking-wireframes.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_product/feature-list.md
  - docs/expense-tracking/frd/expense-tracking-frd.md
---

# Expense Tracking — User Stories

Bản nháp backlog: đủ để đội phát triển đọc và ước lượng, cần refinement trước khi nhận việc.

AC trỏ mã màn `SCR-xx` theo [user flow](../diagrams/expense-tracking-userflow.md). Bố cục, tên nút của SCR-01, SCR-05 xem [wireframe Flow 2](../wireframes/expense-tracking-flow-2.md); SCR-02, SCR-03 xem [wireframe Flow 3](../wireframes/expense-tracking-flow-3.md) — mục lục: [expense-tracking-wireframes.md](../wireframes/expense-tracking-wireframes.md).

## 1. Bảng tổng

| Mã | Tên story | FR | SCR | Ưu tiên | Flow | Sẵn sàng |
|---|---|---|---|---|---|---|
| US-01 | Ghi một khoản thu / chi | FR-01 → FR-08 | SCR-01, SCR-02 | Must | Flow 1 | Có |
| US-02 | Chọn danh mục cho giao dịch | FR-15, FR-16, FR-17, FR-21 | SCR-02, SCR-03 | Must | Flow 1 | Có |
| US-03 | Đính kèm ảnh hoá đơn | FR-14 | SCR-02 | Could | Flow 1 | Có |
| US-17 | Nhận đề xuất danh mục từ AI | FR-33, FR-34 | SCR-03 | Must | Flow 1 | Có |
| US-04 | Xem giao dịch theo tháng | FR-09 | SCR-01 | Must | Flow 2 | Có |
| US-05 | Lọc giao dịch | FR-10 | SCR-01, SCR-05 | Should | Flow 2 | Chưa — Q-25, Q-27 |
| US-06 | Tìm giao dịch theo ghi chú | FR-11 | SCR-01 | Should | Flow 2 | Có |
| US-07 | Sửa giao dịch | FR-12 | SCR-01, SCR-02, SCR-03 | Must | Flow 3 | Có |
| US-08 | Xoá giao dịch | FR-13 | SCR-02 | Must | Flow 3 | Có |
| US-09 | Tạo / sửa danh mục tự tạo | FR-17, FR-18, FR-19 | SCR-03, SCR-04, SCR-06 | Should | Flow 4 | Có |
| US-10 | Xoá danh mục tự tạo | FR-20 | SCR-06 | Should | Flow 4 | Có |
| US-11 | Tuỳ chỉnh danh mục mặc định | FR-22 | SCR-06, SCR-04 | Should | Flow 4 | Có |
| US-12 | Tạo giao dịch định kỳ | FR-23, FR-24, FR-28, FR-29 | SCR-07, SCR-08, SCR-03 | Should | Flow 5 | Có |
| US-13 | Sửa giao dịch định kỳ | FR-26 | SCR-07, SCR-08 | Should | Flow 5 | Có |
| US-14 | Xoá mẫu giao dịch định kỳ | FR-27 | SCR-08 | Should | Flow 5 | Có |
| US-15 | Được tự ghi khoản định kỳ | FR-25, FR-28 | SCR-01 | Should | Flow 6 | Có |
| US-16 | Được nhắc và xác nhận khoản định kỳ | FR-25, FR-29, FR-30, FR-31, FR-44 | SCR-09, SCR-01, SCR-02 | Should | Flow 6 | Có |

Tổng: 17 story · 86 AC (49 `[Chính]`, 37 `[Lỗi]`) · 16 story sẵn sàng; US-05 chờ Q-25, Q-27. US-17 thuộc chức năng F2.01 (module AI Categorization) nhưng viết ở đây vì màn SCR-03 nằm trong user flow của Expense Tracking (BA chốt 2026-12-20); `/user-story ai-categorization` trỏ về story này, không viết lại.

## 2. Story theo flow

### Flow 1 — Thêm giao dịch

#### US-01 — Ghi một khoản thu / chi

**Là** người dùng, **tôi muốn** ghi nhanh một khoản thu hoặc chi ngay khi phát sinh **để** không quên khoản đã tiêu và cuối tháng biết tiền đã đi đâu.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.01 — Thêm giao dịch thu/chi |
| Yêu cầu | FR-01, FR-02, FR-03, FR-04, FR-05, FR-06, FR-07, FR-08 |
| Màn hình | SCR-01, SCR-02 |
| Quy tắc | BR-04, BR-05, BR-06, BR-07, BR-17 |
| Thông báo | MSG-01, MSG-02, MSG-04, MSG-05, MSG-08, MSG-10 |
| Ràng buộc | NFR-01 — thêm xong 1 giao dịch trong ≤ 15 giây; NFR-03 — MSG-10 hiện trong ≤ 2 giây |
| Phụ thuộc | US-02 (chọn danh mục — bắt buộc khi lưu) |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-01, FR-02**

```gherkin
Given người dùng đang ở danh sách giao dịch (SCR-01)
When bấm "+"
Then mở form thêm giao dịch (SCR-02) với loại = Chi, ngày = hôm nay
And form có ô bắt buộc: loại, số tiền, ngày, danh mục; ô tuỳ chọn: ghi chú (tối đa 200 ký tự), ảnh
```

**AC-2 [Chính] — FR-05, BR-04**

```gherkin
Given form có đủ loại, số tiền hợp lệ, ngày không ở tương lai, danh mục cùng loại
And thiết bị có mạng
When bấm "Lưu"
Then giao dịch được lưu kèm nguồn danh mục (giữ đề xuất / tự chọn / tạo mới)
And hiện MSG-10 "Đã lưu giao dịch thành công" cùng 2 nút [Về danh sách] [Thêm khoản khác]
```

**AC-3 [Lỗi] — FR-03, MSG-01, MSG-02**

```gherkin
Given form thêm giao dịch đang mở
When nhập số tiền <số tiền> rồi bấm "Lưu"
Then hiện <thông báo> tại ô số tiền
And form giữ nguyên dữ liệu đã nhập, không lưu
```

| số tiền | thông báo |
|---|---|
| (để trống) | MSG-01 "Vui lòng nhập số tiền" |
| 500 | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" |
| 10.000.000.001 | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" |

**AC-4 [Lỗi] — FR-04, BR-05, MSG-04**

```gherkin
Given form thêm giao dịch đang mở
When chọn ngày sau hôm nay rồi bấm "Lưu"
Then hiện MSG-04 "Không thể chọn ngày trong tương lai"
And giao dịch không được lưu
```

**AC-5 [Lỗi] — FR-06, BR-06, MSG-05**

```gherkin
Given form có dữ liệu hợp lệ
And thiết bị mất mạng
When bấm "Lưu"
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"
And giao dịch không được lưu, dữ liệu trên form giữ nguyên
```

**AC-6 [Lỗi] — FR-07, BR-07**

```gherkin
Given form có dữ liệu hợp lệ
When bấm "Lưu" nhiều lần liên tiếp
Then chỉ 1 giao dịch được tạo
```

**AC-7 [Lỗi] — FR-08, BR-17, MSG-08**

```gherkin
Given hôm nay người dùng đã tạo 200 giao dịch (không tính giao dịch do định kỳ ghi)
When bấm "Lưu" một giao dịch mới hợp lệ
Then hiện MSG-08 "Bạn đã đạt giới hạn 200 giao dịch"
And giao dịch không được lưu
```

**AC-8 [Lỗi] — FR-01 (SRS mục 3.1 dòng lỗi 11)**

```gherkin
Given người dùng đang nhập dở form thêm giao dịch
When thoát app rồi mở lại
Then không có bản nháp; bấm "+" mở form trống như AC-1
```

**Câu hỏi mở:** Không có

#### US-02 — Chọn danh mục cho giao dịch

**Là** người dùng, **tôi muốn** gắn cho mỗi giao dịch một danh mục đúng loại Thu / Chi **để** biết tiền đi vào việc gì và có số liệu cho báo cáo.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.07 — Chọn danh mục; F1.09 — Danh mục mặc định |
| Yêu cầu | FR-15, FR-16, FR-17, FR-21 |
| Màn hình | SCR-02, SCR-03 |
| Quy tắc | BR-02, BR-08 |
| Thông báo | MSG-03 |
| Phụ thuộc | — |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-17, FR-21**

```gherkin
Given form giao dịch đang mở với loại <loại>
When người dùng mở ô danh mục (SCR-03)
Then thấy đề xuất AI ở đầu (nếu có — xem US-17), các danh mục cùng loại <loại> và "+ Tạo danh mục mới"
And lần đầu dùng app đã có sẵn <số> danh mục mặc định của loại đó
```

| loại | số |
|---|---|
| Chi | 10 |
| Thu | 5 |

**AC-2 [Chính] — FR-17**

```gherkin
Given người dùng đang ở màn chọn danh mục (SCR-03)
When chọn một danh mục
Then quay về form (SCR-02), ô danh mục hiện danh mục vừa chọn
```

**AC-3 [Lỗi] — FR-15, BR-02, MSG-03**

```gherkin
Given form có đủ dữ liệu nhưng chưa chọn danh mục
When bấm "Lưu"
Then hiện MSG-03 "Vui lòng chọn danh mục"
And giao dịch không được lưu
```

**AC-4 [Lỗi] — FR-16, BR-08**

```gherkin
Given người dùng đã chọn danh mục "Ăn uống" (loại Chi)
When đổi loại sang Thu
Then ô danh mục bị bỏ chọn, người dùng phải chọn lại danh mục loại Thu
```

**Câu hỏi mở:** Không có

#### US-03 — Đính kèm ảnh hoá đơn

**Là** người dùng, **tôi muốn** lưu ảnh hoá đơn kèm giao dịch **để** đối chiếu lại khi cần.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.06 — Đính kèm ảnh hoá đơn |
| Yêu cầu | FR-14 |
| Màn hình | SCR-02 |
| Thông báo | MSG-06 |
| Ràng buộc | NFR-07 — ảnh hoá đơn không gửi cho dịch vụ AI |
| Phụ thuộc | US-01 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-14**

```gherkin
Given form giao dịch đang mở, chưa có ảnh
When chọn 1 ảnh JPG hoặc PNG không quá 5MB rồi lưu giao dịch
Then ảnh được lưu kèm giao dịch và xem lại được khi mở giao dịch
And ảnh không được gửi cho dịch vụ AI
```

**AC-2 [Chính] — FR-14 (BA chốt 2026-12-20)**

```gherkin
Given giao dịch đã có 1 ảnh
When người dùng chọn ảnh khác
Then ảnh mới thay ảnh cũ (mỗi giao dịch tối đa 1 ảnh)
And có nút gỡ ảnh để giao dịch không còn ảnh
```

**AC-3 [Lỗi] — FR-14, MSG-06**

```gherkin
Given form giao dịch đang mở
When chọn ảnh <ảnh>
Then hiện MSG-06 "Ảnh phải là JPG/PNG và không quá 5MB"
And ảnh không được đính kèm
```

| ảnh |
|---|
| File HEIC hoặc PDF |
| Ảnh JPG 6MB |

**Câu hỏi mở:** Không có

#### US-17 — Nhận đề xuất danh mục từ AI

**Là** người dùng, **tôi muốn** app đề xuất sẵn một danh mục khi tôi chưa chọn **để** ghi giao dịch nhanh hơn, không phải tìm trong danh sách.

| Mục | Nội dung |
|---|---|
| Chức năng | F2.01 — Đề xuất danh mục (module AI Categorization) |
| Yêu cầu | FR-33, FR-34 |
| Màn hình | SCR-03 |
| Quy tắc | BR-03, BR-04 |
| Thông báo | MSG-21 |
| Ràng buộc | NFR-07 — chỉ gửi loại, số tiền, ghi chú cho dịch vụ AI; không gửi ảnh, tên, email, số điện thoại |
| Phụ thuộc | US-02 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-33, BR-03**

```gherkin
Given form giao dịch có ô danh mục đang trống (kể cả khi chưa có ghi chú)
When người dùng mở ô danh mục
Then trong ≤ 3 giây, 1 danh mục đề xuất hiện ở đầu danh sách (SCR-03)
And danh mục đề xuất là danh mục đang hiện, cùng loại với giao dịch
```

**AC-2 [Chính] — BR-04**

```gherkin
Given đề xuất AI đang hiện
When người dùng <thao tác> rồi lưu giao dịch
Then giao dịch được lưu với nguồn danh mục <nguồn>
```

| thao tác | nguồn |
|---|---|
| Giữ đề xuất | Giữ đề xuất |
| Chọn danh mục khác có sẵn | Tự chọn |
| Tạo danh mục mới | Tạo mới |

**AC-3 [Chính] — BR-03**

```gherkin
Given ô danh mục đã có danh mục
When người dùng mở ô danh mục để đổi
Then không có đề xuất AI, chỉ hiện danh sách danh mục
```

**AC-4 [Lỗi] — FR-33, FR-34, MSG-21 (SRS dòng lỗi 9)**

```gherkin
Given giao dịch loại Chi, ô danh mục đang trống
When người dùng mở ô danh mục và <tình huống>
Then không hiện đề xuất, hiện danh sách danh mục kèm MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục"
And người dùng vẫn chọn danh mục và lưu được bình thường
```

| tình huống |
|---|
| Dịch vụ AI không trả lời trong 3 giây |
| Dịch vụ AI báo lỗi |
| Dịch vụ AI đề xuất danh mục mặc định đã ẩn |
| Dịch vụ AI đề xuất danh mục loại Thu |

**Câu hỏi mở:** Không có

### Flow 2 — Xem, lọc, tìm

#### US-04 — Xem giao dịch theo tháng

**Là** người dùng, **tôi muốn** xem các giao dịch mới nhất, nhóm theo ngày, kèm tổng thu và tổng chi của tháng **để** nắm nhanh tình hình chi tiêu.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.02 — Xem danh sách giao dịch |
| Yêu cầu | FR-09 |
| Màn hình | SCR-01 |
| Quy tắc | BR-06 |
| Thông báo | MSG-05, MSG-29 |
| Ràng buộc | NFR-02 — danh sách hiện trong ≤ 2 giây; NFR-10 — số tiền dạng `1.000.000 đ` |
| Phụ thuộc | US-01 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-09**

```gherkin
Given người dùng có giao dịch trong tháng đang xem
When mở tab Giao dịch (SCR-01)
Then giao dịch mới nhất ở đầu, nhóm theo ngày
And đầu danh sách hiện tổng thu và tổng chi của tháng đang xem
```

**AC-2 [Chính] — FR-12 (BA chốt 2026-12-20, user flow)**

```gherkin
Given danh sách giao dịch đang hiện
When bấm vào một giao dịch
Then mở thẳng form sửa giao dịch đó (SCR-02, chế độ sửa)
```

**AC-3 [Chính] — FR-09, MSG-29 (BA chốt 2026-12-20)**

```gherkin
Given người dùng chưa có giao dịch nào
When mở tab Giao dịch
Then hiện MSG-29 "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên"
And tổng thu, tổng chi của tháng = 0 đ
```

**AC-4 [Lỗi] — FR-09, BR-06, MSG-05 (SRS dòng lỗi 22)**

```gherkin
Given thiết bị mất mạng
When người dùng mở tab Giao dịch
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại" kèm nút "Thử lại", không hiện dữ liệu cũ
And khi có mạng lại, bấm "Thử lại" thì danh sách hiện như AC-1
```

**AC-5 [Chính] — FR-09 (BA chốt 2026-12-21, Q-21)**

```gherkin
Given tài khoản có giao dịch ở tháng 11/2026, tháng 12/2026 chưa có giao dịch nào
When người dùng xem tháng 12/2026 ở tab Giao dịch
Then danh sách trống, tổng thu, tổng chi = 0 đ, không hiện thông báo (không hiện MSG-29)
And người dùng vẫn chuyển sang tháng khác hoặc bấm "+" được
```

**Câu hỏi mở:** Q-24 — đổi tháng đang xem chỉ trong Bộ lọc hay có thêm nút ‹ › trên SCR-01 (chi tiết giao diện, không chặn story)

#### US-05 — Lọc giao dịch

**Là** người dùng, **tôi muốn** lọc giao dịch theo tháng, loại Thu / Chi và danh mục **để** xem riêng một nhóm khoản.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.03 — Lọc, tìm giao dịch |
| Yêu cầu | FR-10 |
| Màn hình | SCR-01, SCR-05 |
| Quy tắc | BR-06 |
| Thông báo | MSG-05, MSG-27 |
| Ràng buộc | NFR-02 — kết quả lọc hiện trong ≤ 2 giây |
| Phụ thuộc | US-04 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-10**

```gherkin
Given người dùng mở bộ lọc (SCR-05)
When chọn tháng 11/2026, loại Chi, danh mục "Ăn uống" rồi áp dụng
Then SCR-01 chỉ hiện giao dịch Chi thuộc "Ăn uống" trong tháng 11/2026
And tổng thu, tổng chi tính theo tháng đã chọn
```

**AC-2 [Lỗi] — FR-10, MSG-27**

```gherkin
Given người dùng áp dụng bộ lọc
When không có giao dịch nào khớp
Then hiện MSG-27 "Không tìm thấy giao dịch phù hợp"
```

**AC-3 [Lỗi] — FR-10, BR-06, MSG-05 (SRS dòng lỗi 22)**

```gherkin
Given thiết bị mất mạng
When người dùng áp dụng bộ lọc
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại" kèm nút "Thử lại", không hiện dữ liệu cũ
```

**Câu hỏi mở:**
- Q-25 — lọc theo danh mục chọn 1 hay nhiều danh mục; danh sách danh mục có đổi theo loại Thu / Chi đang chọn không (chặn story: cần thêm AC theo câu trả lời)
- Q-27 — bộ lọc có nút "Xoá lọc" đưa về mặc định không (chặn story)
- Q-26 — nút "Lọc" có hiện số điều kiện đang lọc, vd "Lọc (2)" (chi tiết giao diện, không chặn)

#### US-06 — Tìm giao dịch theo ghi chú

**Là** người dùng, **tôi muốn** tìm giao dịch theo một phần ghi chú, gõ có dấu hay không dấu đều được **để** tìm lại nhanh một khoản cụ thể.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.03 — Lọc, tìm giao dịch |
| Yêu cầu | FR-11 |
| Màn hình | SCR-01 |
| Quy tắc | BR-06 |
| Thông báo | MSG-05, MSG-27 |
| Ràng buộc | NFR-02 — kết quả tìm hiện trong ≤ 2 giây |
| Phụ thuộc | US-04 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-11**

```gherkin
Given có giao dịch với ghi chú "Cà phê sáng với Lan"
When gõ <từ khoá> vào ô tìm
Then giao dịch đó có trong kết quả
```

| từ khoá |
|---|
| cà phê |
| ca phe |
| CA PHE SANG |

**AC-2 [Lỗi] — FR-11, MSG-27**

```gherkin
Given người dùng gõ từ khoá vào ô tìm
When không có ghi chú nào khớp
Then hiện MSG-27 "Không tìm thấy giao dịch phù hợp"
```

**AC-3 [Lỗi] — FR-11, BR-06, MSG-05 (SRS dòng lỗi 22)**

```gherkin
Given thiết bị mất mạng
When người dùng gõ từ khoá vào ô tìm
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại" kèm nút "Thử lại", không hiện dữ liệu cũ
```

**AC-4 [Chính] — FR-11 (BA chốt 2026-12-20, FRD)**

```gherkin
Given đang lọc tháng 12/2026, loại Chi
And có giao dịch Chi ghi chú "cà phê" ở tháng 10/2026 và giao dịch Thu ghi chú "cà phê"
When gõ "cà phê" vào ô tìm
Then kết quả có giao dịch Chi tháng 10/2026, không có giao dịch Thu
```

**Câu hỏi mở:** Không có

### Flow 3 — Sửa, xoá giao dịch

#### US-07 — Sửa giao dịch

**Là** người dùng, **tôi muốn** sửa giao dịch đã ghi sai **để** số liệu chi tiêu luôn đúng.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.04 — Sửa giao dịch |
| Yêu cầu | FR-12 (kiểm tra như FR-03, FR-04, FR-06, FR-15, FR-16) |
| Màn hình | SCR-01, SCR-02, SCR-03 |
| Quy tắc | BR-05, BR-06, BR-08, BR-19 |
| Thông báo | MSG-01 → MSG-05, MSG-11 |
| Ràng buộc | NFR-03 — MSG-11 hiện trong ≤ 2 giây |
| Phụ thuộc | US-01, US-02, US-04 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-12**

```gherkin
Given người dùng mở một giao dịch (SCR-02, chế độ sửa) với dữ liệu hiện có
When sửa số tiền, danh mục hoặc ghi chú hợp lệ rồi bấm "Lưu"
Then giao dịch được cập nhật
And hiện MSG-11 "Đã cập nhật giao dịch"
```

**AC-2 [Chính] — FR-12, BR-19**

```gherkin
Given giao dịch do định kỳ tạo ra
When người dùng sửa và lưu giao dịch đó
Then chỉ giao dịch đó thay đổi; mẫu định kỳ và các lần sau giữ nguyên
```

**AC-3 [Lỗi] — FR-12, BR-05, BR-06, BR-08**

```gherkin
Given form sửa giao dịch đang mở
When <thao tác> rồi bấm "Lưu"
Then hiện <thông báo> và giao dịch không thay đổi
```

| thao tác | thông báo |
|---|---|
| Xoá trống số tiền | MSG-01 "Vui lòng nhập số tiền" |
| Nhập số tiền 500 | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" |
| Đổi loại Thu ↔ Chi (danh mục bị bỏ chọn) mà không chọn lại | MSG-03 "Vui lòng chọn danh mục" |
| Chọn ngày ở tương lai | MSG-04 "Không thể chọn ngày trong tương lai" |
| Mất mạng | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" |

**AC-4 [Chính] — FR-12, BR-17**

```gherkin
Given hôm nay người dùng đã tạo 200 giao dịch
When sửa một giao dịch đã có với dữ liệu hợp lệ rồi bấm "Lưu"
Then giao dịch được cập nhật, hiện MSG-11 "Đã cập nhật giao dịch"
And không hiện MSG-08 (giới hạn 200 giao dịch / ngày chỉ áp cho giao dịch mới)
```

**Câu hỏi mở:** Q-28 — giao dịch do định kỳ tạo, khi mở sửa có hiện dòng chữ phụ "Tạo từ giao dịch định kỳ …" không (chi tiết giao diện, không chặn story; hành vi đã có ở AC-2)

#### US-08 — Xoá giao dịch

**Là** người dùng, **tôi muốn** xoá giao dịch ghi nhầm, có hỏi lại trước khi xoá **để** danh sách không còn khoản sai mà không xoá nhầm.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.05 — Xoá giao dịch |
| Yêu cầu | FR-13 |
| Màn hình | SCR-02 |
| Quy tắc | BR-06, BR-09, BR-19 |
| Thông báo | MSG-05, MSG-12, MSG-20 |
| Ràng buộc | NFR-03 — MSG-12 hiện trong ≤ 2 giây |
| Phụ thuộc | US-07 (mở giao dịch ở chế độ sửa) |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-13, BR-09**

```gherkin
Given người dùng đang mở một giao dịch (SCR-02, chế độ sửa)
When bấm "Xoá giao dịch" rồi chọn [Xoá] ở hộp MSG-20 "Xoá giao dịch này? Bạn không thể khôi phục lại"
Then giao dịch bị xoá hẳn (không có thùng rác)
And hiện MSG-12 "Đã xoá giao dịch", quay về danh sách và tổng tháng được tính lại
```

**AC-2 [Chính] — FR-13**

```gherkin
Given hộp MSG-20 đang hiện
When chọn [Huỷ]
Then giao dịch giữ nguyên, người dùng vẫn ở form
```

**AC-3 [Chính] — FR-13, BR-19**

```gherkin
Given giao dịch do định kỳ tạo ra
When người dùng xoá giao dịch đó
Then chỉ giao dịch đó bị xoá; mẫu định kỳ và các lần sau giữ nguyên
```

**AC-4 [Lỗi] — FR-13, BR-06, MSG-05**

```gherkin
Given thiết bị mất mạng
When người dùng xác nhận [Xoá]
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"
And giao dịch không bị xoá
```

**Câu hỏi mở:** Không có

### Flow 4 — Quản lý danh mục

#### US-09 — Tạo / sửa danh mục tự tạo

**Là** người dùng, **tôi muốn** tạo danh mục riêng, ở màn quản lý hoặc ngay khi đang ghi giao dịch **để** phân loại chi tiêu theo cách của tôi mà không phải rời form.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.07 — Chọn danh mục; F1.08 — Danh mục tự tạo |
| Yêu cầu | FR-17, FR-18, FR-19 |
| Màn hình | SCR-03, SCR-04, SCR-06 |
| Quy tắc | BR-06, BR-17 |
| Thông báo | MSG-05, MSG-07, MSG-08 |
| Phụ thuộc | — |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-18**

```gherkin
Given người dùng ở màn quản lý danh mục (SCR-06)
When tạo hoặc sửa danh mục tự tạo (SCR-04) với tên hợp lệ, biểu tượng (chọn trong bộ có sẵn), loại (chỉ chọn khi tạo) rồi lưu
Then quay về SCR-06, danh mục hiện trong danh sách của loại đó với tên, biểu tượng mới
And không chọn biểu tượng thì danh mục dùng biểu tượng chung
```

**AC-2 [Chính] — FR-17, FR-18**

```gherkin
Given người dùng đang ghi giao dịch và mở màn chọn danh mục (SCR-03)
When chọn "+ Tạo danh mục mới", nhập tên hợp lệ rồi lưu
Then quay về form giao dịch, danh mục mới được chọn luôn
```

**AC-3 [Lỗi] — FR-18, MSG-07**

```gherkin
Given loại Chi đã có danh mục "Cà phê"
When lưu danh mục loại <loại> tên <tên>
Then <kết quả>
```

| loại | tên | kết quả |
|---|---|---|
| Chi | (1 ký tự) "A" | Hiện MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại", không lưu |
| Chi | "Cà phê" | Hiện MSG-07, không lưu |
| Chi | " cà phê " (khác hoa thường, có khoảng trắng đầu / cuối) | Hiện MSG-07, không lưu |
| Chi | "Ca phe" (không dấu) | Lưu được (có phân biệt dấu) |
| Thu | "Cà phê" | Lưu được (khác loại) |

**AC-4 [Lỗi] — FR-19, BR-17, MSG-08**

```gherkin
Given tài khoản đã có 50 danh mục tự tạo
When tạo thêm danh mục
Then hiện MSG-08 "Bạn đã đạt giới hạn 50 danh mục"
And không tạo được
```

**AC-5 [Lỗi] — BR-06, MSG-05 (BA chốt 2026-12-20)**

```gherkin
Given thiết bị mất mạng
When lưu danh mục
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"
And danh mục không được lưu, dữ liệu vừa nhập giữ nguyên
```

**AC-6 [Chính] — FR-18 (BA chốt 2026-12-20, FRD)**

```gherkin
Given danh mục tự tạo "Cà phê" loại Chi
When người dùng mở danh mục đó để sửa (SCR-04)
Then loại Chi hiện nhưng không đổi được
```

**Câu hỏi mở:** Không có

#### US-10 — Xoá danh mục tự tạo

**Là** người dùng, **tôi muốn** xoá danh mục không dùng nữa mà không mất giao dịch nào **để** danh sách danh mục gọn.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.08 — Danh mục tự tạo |
| Yêu cầu | FR-20 |
| Màn hình | SCR-06 |
| Quy tắc | BR-06, BR-16 |
| Thông báo | MSG-05, MSG-24, MSG-28 |
| Phụ thuộc | US-09 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-20, MSG-28**

```gherkin
Given danh mục tự tạo chưa có giao dịch hay mẫu định kỳ nào dùng
When chọn xoá rồi chọn [Xoá] ở hộp MSG-28 "Xoá danh mục này?"
Then danh mục bị xoá khỏi danh sách
```

**AC-2 [Chính] — FR-20, BR-16, MSG-24**

```gherkin
Given danh mục tự tạo "Cà phê" đang có 12 giao dịch và 1 mẫu định kỳ
When chọn xoá
Then hiện MSG-24 "Danh mục có 12 giao dịch. Chuyển sang danh mục:" với lựa chọn mặc định "Khác"
And người dùng xác nhận thì cả 12 giao dịch và mẫu định kỳ chuyển sang danh mục đã chọn, "Cà phê" bị xoá
```

**AC-3 [Chính] — FR-20**

```gherkin
Given hộp MSG-28 hoặc MSG-24 đang hiện
When chọn [Huỷ]
Then danh mục và các giao dịch giữ nguyên
```

**AC-4 [Lỗi] — BR-06, MSG-05 (BA chốt 2026-12-20)**

```gherkin
Given thiết bị mất mạng
When xác nhận xoá danh mục
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"
And danh mục và các giao dịch không thay đổi
```

**Câu hỏi mở:** Không có

#### US-11 — Tuỳ chỉnh danh mục mặc định

**Là** người dùng, **tôi muốn** đổi tên, đổi biểu tượng, ẩn hoặc hiện lại danh mục mặc định **để** danh sách chọn chỉ có những danh mục tôi thật sự dùng.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.09 — Danh mục mặc định |
| Yêu cầu | FR-22 |
| Màn hình | SCR-06, SCR-04 |
| Quy tắc | BR-06, BR-15 |
| Thông báo | MSG-05, MSG-07 |
| Phụ thuộc | US-02 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-22**

```gherkin
Given người dùng mở danh mục mặc định "Di chuyển" (SCR-04)
When đổi tên thành "Xăng xe" và đổi biểu tượng rồi lưu
Then danh mục hiện tên, biểu tượng mới ở danh sách và ở các giao dịch đang dùng nó
```

**AC-2 [Chính] — FR-22, BR-15**

```gherkin
Given danh mục mặc định "Giải trí" đang được dùng ở giao dịch và mẫu định kỳ
When người dùng ẩn "Giải trí"
Then "Giải trí" không hiện khi chọn danh mục cho giao dịch mới
And vẫn hiện ở các giao dịch và mẫu định kỳ đã có
And khi hiện lại, "Giải trí" xuất hiện lại trong danh sách chọn
```

**AC-3 [Lỗi] — BR-15**

```gherkin
Given người dùng mở một danh mục mặc định
When tìm cách xoá
Then không có lựa chọn xoá, chỉ có đổi tên, đổi biểu tượng, ẩn / hiện
```

**AC-4 [Lỗi] — FR-22, MSG-07 (BA chốt 2026-12-20)**

```gherkin
Given người dùng đổi tên danh mục mặc định
When nhập tên dưới 2 ký tự, trên 30 ký tự, hoặc trùng tên danh mục cùng loại rồi lưu
Then hiện MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại", không lưu
```

**AC-5 [Lỗi] — BR-06, MSG-05 (BA chốt 2026-12-20)**

```gherkin
Given thiết bị mất mạng
When lưu thay đổi hoặc ẩn / hiện danh mục mặc định
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"
And danh mục không thay đổi
```

**Câu hỏi mở:** Không có

### Flow 5 — Giao dịch định kỳ

#### US-12 — Tạo giao dịch định kỳ

**Là** người dùng, **tôi muốn** khai báo một khoản lặp lại (tiền nhà, lương, gói cước) một lần **để** không phải nhập lại mỗi kỳ.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.10 — Giao dịch định kỳ |
| Yêu cầu | FR-23, FR-24, FR-28, FR-29 |
| Màn hình | SCR-07, SCR-08, SCR-03 |
| Quy tắc | BR-06, BR-10, BR-17 |
| Thông báo | MSG-01, MSG-02, MSG-03, MSG-05, MSG-08, MSG-13 |
| Phụ thuộc | US-02 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-23, BR-10**

```gherkin
Given người dùng mở form tạo giao dịch định kỳ (SCR-08) từ SCR-07
When nhập loại, số tiền, danh mục, ngày bắt đầu, chu kỳ (mỗi 1 ngày / tuần / tháng / năm), giữ chế độ mặc định "Nhắc xác nhận" rồi lưu (form không có ảnh, không có ngày kết thúc)
Then mẫu được lưu, hiện MSG-13 "Đã tạo giao dịch định kỳ"
And mẫu hiện trong danh sách giao dịch định kỳ (SCR-07)
```

**AC-2 [Lỗi] — FR-23 (BA chốt 2026-12-20)**

```gherkin
Given form tạo giao dịch định kỳ đang mở
When <thao tác> rồi lưu
Then <kết quả>
```

| thao tác | kết quả |
|---|---|
| Để trống số tiền | Hiện MSG-01, không lưu |
| Số tiền ngoài 1.000 – 10.000.000.000 đ | Hiện MSG-02, không lưu |
| Chưa chọn danh mục | Hiện MSG-03, không lưu |
| Ngày bắt đầu ở tương lai | Lưu được (không áp MSG-04) |
| Ngày bắt đầu ở quá khứ | Lưu được; lần đầu là kỳ kế tiếp sau hôm nay (kỳ rơi đúng hôm nay không tính), không ghi bù các kỳ đã qua |

**AC-3 [Lỗi] — FR-24, BR-17, MSG-08**

```gherkin
Given tài khoản đã có 20 giao dịch định kỳ
When tạo thêm mẫu
Then hiện MSG-08 "Bạn đã đạt giới hạn 20 giao dịch định kỳ"
And không tạo được
```

**AC-4 [Lỗi] — BR-06, MSG-05 (BA chốt 2026-12-20)**

```gherkin
Given thiết bị mất mạng
When lưu mẫu định kỳ
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"
And mẫu không được lưu, dữ liệu trên form giữ nguyên
```

**AC-5 [Chính] — FR-23, BR-10 (BA chốt 2026-12-20, FRD)**

```gherkin
Given mẫu có ngày bắt đầu Thứ Tư 16/12/2026
When chọn chu kỳ <chu kỳ> rồi lưu
Then lần đến hạn kế tiếp là <lần sau>
```

| chu kỳ | lần sau |
|---|---|
| Mỗi 1 tuần | Thứ Tư 23/12/2026 (đúng thứ) |
| Mỗi 1 tháng | 16/01/2027 (đúng ngày) |

**AC-6 [Chính] — FR-23, FR-28, FR-29 (BA chốt 2026-12-21, Q-22)**

```gherkin
Given hôm nay là 21/12/2026, đã qua 8:00
When người dùng tạo mẫu "Tiền nhà" ngày bắt đầu 21/12/2026, chế độ <chế độ> rồi lưu
Then <kết quả> ngay lúc lưu
And không có thông báo đẩy nào được gửi cho lần hôm nay
```

| chế độ | kết quả |
|---|---|
| Tự động | Giao dịch "Tiền nhà" ngày 21/12/2026 được ghi, có trong danh sách giao dịch |
| Nhắc xác nhận | Lần 21/12/2026 vào danh sách "Chờ xác nhận" (SCR-09) và dải khoản chờ trên SCR-01 |

**Câu hỏi mở:** Không có

#### US-13 — Sửa giao dịch định kỳ

**Là** người dùng, **tôi muốn** sửa một khoản định kỳ cho riêng lần tới hoặc cho cả các lần sau **để** cập nhật khi số tiền thay đổi mà không làm sai các khoản đã ghi.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.10 — Giao dịch định kỳ |
| Yêu cầu | FR-26 |
| Màn hình | SCR-07, SCR-08 |
| Quy tắc | BR-06, BR-10, BR-13 |
| Thông báo | MSG-05 |
| Phụ thuộc | US-12 |

"Lần này" = lần đến hạn gần nhất chưa ghi; nếu đang có một lần "Chờ xác nhận" thì là lần đó (BA chốt 2026-12-20).

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-26, BR-13**

```gherkin
Given mẫu "Tiền nhà" 5.000.000 đ, ngày 5 hằng tháng; lần đến hạn gần nhất chưa ghi là 05/01/2027
When người dùng sửa số tiền thành 5.500.000 đ, lưu, rồi chọn "Chỉ lần này"
Then chỉ lần 05/01/2027 dùng 5.500.000 đ
And các lần từ 05/02/2027 vẫn là 5.000.000 đ
```

**AC-2 [Chính] — FR-26, BR-13**

```gherkin
Given cùng mẫu như AC-1
When người dùng sửa số tiền thành 5.500.000 đ, lưu, rồi chọn "Lần này và các lần sau"
Then lần 05/01/2027 và mọi lần sau dùng 5.500.000 đ
```

**AC-3 [Chính] — FR-26, BR-13**

```gherkin
Given mẫu đã ghi các giao dịch 05/11/2026 và 05/12/2026
When người dùng sửa mẫu theo bất kỳ lựa chọn nào
Then 2 giao dịch đã ghi giữ nguyên
```

**AC-4 [Lỗi] — BR-06, MSG-05 (BA chốt 2026-12-20)**

```gherkin
Given thiết bị mất mạng
When lưu thay đổi mẫu định kỳ
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"
And mẫu không thay đổi
```

**AC-5 [Chính] — FR-26, BR-13 (BA chốt 2026-12-21, Q-20)**

```gherkin
Given mẫu "Tiền nhà" 5.000.000 đ, chu kỳ mỗi 1 tháng, ngày bắt đầu Thứ Năm 05/11/2026, đã ghi lần 05/12/2026; hôm nay là 21/12/2026
When người dùng đổi chu kỳ sang mỗi 1 tuần rồi lưu
Then app không hỏi "Chỉ lần này / Lần này và các lần sau"
And lần đến hạn tiếp theo là Thứ Năm 24/12/2026
And giao dịch 05/12/2026 giữ nguyên
```

**AC-6 [Chính] — FR-26, BR-13 (BA chốt 2026-12-21, Q-20)**

```gherkin
Given mẫu "Tiền điện" chế độ Nhắc xác nhận, đang có lần 05/12/2026 "Chờ xác nhận"
When người dùng đổi chế độ sang Tự động rồi lưu
Then lần 05/12/2026 vẫn ở danh sách "Chờ xác nhận" (SCR-09), không tự ghi
And từ lần đến hạn sau, giao dịch được ghi tự động
```

**Câu hỏi mở:** Không có

#### US-14 — Xoá mẫu giao dịch định kỳ

**Là** người dùng, **tôi muốn** ngừng một khoản định kỳ mà vẫn giữ các khoản đã ghi **để** lịch sử chi tiêu không bị mất.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.10 — Giao dịch định kỳ |
| Yêu cầu | FR-27 |
| Màn hình | SCR-08 |
| Quy tắc | BR-06, BR-18 |
| Thông báo | MSG-05, MSG-26 |
| Phụ thuộc | US-12 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-27, BR-18**

```gherkin
Given mẫu định kỳ đã ghi 3 giao dịch và đang có 1 lần "Chờ xác nhận"
When bấm "Xoá mẫu" rồi chọn [Xoá] ở hộp MSG-26 "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ"
Then mẫu bị xoá khỏi SCR-07
And 3 giao dịch đã ghi vẫn còn trong danh sách giao dịch
And lần "Chờ xác nhận" chuyển sang "Đã huỷ", không còn ở SCR-09
```

**AC-2 [Chính] — FR-27**

```gherkin
Given hộp MSG-26 đang hiện
When chọn [Huỷ]
Then mẫu giữ nguyên
```

**AC-3 [Lỗi] — BR-06, MSG-05 (BA chốt 2026-12-20)**

```gherkin
Given thiết bị mất mạng
When xác nhận xoá mẫu
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"
And mẫu không bị xoá
```

**Câu hỏi mở:** Không có

### Flow 6 — Xử lý lần định kỳ đến hạn

#### US-15 — Được tự ghi khoản định kỳ

**Là** người dùng, **tôi muốn** khoản định kỳ ở chế độ Tự động được ghi đúng ngày và tôi được báo **để** không phải làm gì mà số liệu vẫn đủ.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.11 — Ghi / nhắc giao dịch định kỳ |
| Yêu cầu | FR-25, FR-28 |
| Màn hình | SCR-01 |
| Quy tắc | BR-11, BR-12, BR-17 |
| Thông báo | MSG-23 |
| Ràng buộc | NFR-05 — ghi trong khoảng 8:00–8:15, kể cả khi máy tắt hoặc mất mạng |
| Phụ thuộc | US-12 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-28, BR-11**

```gherkin
Given mẫu "Gói cước" 200.000 đ, chế độ Tự động, đến hạn hôm nay
When tới 8:00 sáng (kể cả khi người dùng không mở app)
Then trong khoảng 8:00–8:15 giao dịch được ghi với ngày = hôm nay
And người dùng nhận thông báo đẩy MSG-23 "Đã tự ghi Gói cước 200.000 đ"
```

**AC-2 [Chính] — FR-28**

```gherkin
Given người dùng nhận thông báo MSG-23
When bấm vào thông báo
Then mở danh sách giao dịch (SCR-01), thấy giao dịch vừa ghi
```

**AC-3 [Chính] — FR-25, BR-12**

```gherkin
Given mẫu chu kỳ tháng, ngày đến hạn <ngày>
When tới tháng <tháng>
Then ngày đến hạn của tháng đó là <ngày thực tế>
```

| ngày | tháng | ngày thực tế |
|---|---|---|
| 31 | 02/2027 | 28/02/2027 |
| 31 | 02/2028 | 29/02/2028 |
| 30 | 04/2027 | 30/04/2027 |
| 31 | 04/2027 | 30/04/2027 |

**AC-4 [Lỗi] — FR-28 (SRS mục 3.1 dòng lỗi 12, 13)**

```gherkin
Given mẫu Tự động đến hạn hôm nay
When lúc 8:00 máy người dùng tắt, mất mạng, hoặc dịch vụ thông báo đẩy lỗi
Then giao dịch vẫn được ghi đúng ngày đến hạn
And người dùng thấy giao dịch khi mở app
```

**AC-5 [Lỗi] — FR-28, BR-17 (dòng lỗi 20)**

```gherkin
Given hôm nay người dùng đã tạo 200 giao dịch
When mẫu Tự động đến hạn
Then giao dịch vẫn được ghi (giao dịch do định kỳ ghi không tính vào giới hạn)
```

**AC-6 [Lỗi] — FR-22, FR-28 (dòng lỗi 21)**

```gherkin
Given mẫu Tự động dùng danh mục mặc định đã bị ẩn
When mẫu đến hạn
Then giao dịch vẫn được ghi với danh mục đó và gửi MSG-23
```

**Câu hỏi mở:** Không có

#### US-16 — Được nhắc và xác nhận khoản định kỳ

**Là** người dùng, **tôi muốn** được nhắc khi khoản định kỳ đến hạn rồi chọn Ghi nhận hoặc Bỏ qua **để** chỉ ghi những khoản thật sự phát sinh.

| Mục | Nội dung |
|---|---|
| Chức năng | F1.11 — Ghi / nhắc giao dịch định kỳ |
| Yêu cầu | FR-25, FR-29, FR-30, FR-31, FR-44 |
| Màn hình | SCR-09, SCR-01, SCR-02 |
| Quy tắc | BR-06, BR-11, BR-12, BR-14, BR-17 |
| Thông báo | MSG-01, MSG-05, MSG-22 |
| Ràng buộc | NFR-05 — gửi nhắc trong khoảng 8:00–8:15, kể cả khi máy tắt hoặc mất mạng |
| Phụ thuộc | US-12 |

**Tiêu chí chấp nhận**

**AC-1 [Chính] — FR-29, BR-11**

```gherkin
Given mẫu "Tiền điện" 800.000 đ, chế độ Nhắc xác nhận, đến hạn hôm nay
When tới 8:00 sáng
Then người dùng nhận thông báo đẩy MSG-22 "Hôm nay có khoản Tiền điện 800.000 đ. Xác nhận ghi?" [Bỏ qua] [Ghi nhận]
And lần đó vào danh sách "Chờ xác nhận" (SCR-09) và hiện ở dải khoản chờ trên SCR-01
```

**AC-2 [Chính] — FR-30, BR-14**

```gherkin
Given lần "Tiền điện" đến hạn 05/12/2026 đang chờ
When người dùng chọn [Ghi nhận] vào ngày 08/12/2026 (trên thông báo hoặc ở SCR-09)
Then giao dịch được tạo với ngày = 05/12/2026
And lần đó rời khỏi danh sách "Chờ xác nhận"
```

**AC-3 [Chính] — FR-30**

```gherkin
Given một lần đang chờ
When người dùng chọn [Bỏ qua]
Then không có giao dịch nào được tạo
And lần đó rời khỏi danh sách "Chờ xác nhận"
```

**AC-4 [Chính] — FR-31, BR-14**

```gherkin
Given một lần đang chờ
When người dùng chưa xử lý sau nhiều ngày, kể cả khi lần đến hạn tiếp theo đã tới
Then lần đó vẫn ở danh sách "Chờ xác nhận", không tự huỷ
```

**AC-5 [Chính] — FR-25, BR-12**

```gherkin
Given mẫu Nhắc xác nhận chu kỳ tháng, ngày đến hạn 31
When tới tháng 02/2027
Then lời nhắc gửi ngày 28/02/2027 (ngày cuối tháng)
```

**AC-6 [Lỗi] — FR-29, FR-31 (dòng lỗi 12, 13)**

```gherkin
Given mẫu Nhắc xác nhận đến hạn hôm nay
When lúc 8:00 máy người dùng tắt, mất mạng, hoặc dịch vụ thông báo đẩy lỗi
Then lần đó vẫn vào danh sách "Chờ xác nhận"
And người dùng thấy lần đó khi mở app
```

**AC-7 [Lỗi] — FR-30, BR-17 (dòng lỗi 20)**

```gherkin
Given hôm nay người dùng đã tạo 200 giao dịch
When chọn [Ghi nhận] một lần đang chờ
Then giao dịch vẫn được tạo (giao dịch do định kỳ ghi không tính vào giới hạn)
```

**AC-8 [Lỗi] — FR-22, FR-29 (dòng lỗi 21)**

```gherkin
Given mẫu Nhắc xác nhận dùng danh mục mặc định đã bị ẩn
When mẫu đến hạn và người dùng chọn [Ghi nhận]
Then MSG-22 vẫn được gửi và giao dịch được tạo với danh mục đó
```

**AC-9 [Lỗi] — BR-06, MSG-05 (BA chốt 2026-12-20)**

```gherkin
Given thiết bị mất mạng
When người dùng chọn [Ghi nhận] ở SCR-09
Then hiện MSG-05 "Không có kết nối mạng. Vui lòng thử lại"
And lần đó vẫn ở danh sách "Chờ xác nhận", không tạo giao dịch
```

**AC-10 [Chính] — FR-44, BR-14 (BA chốt 2026-12-20, FRD)**

```gherkin
Given lần "Tiền điện" 800.000 đ đến hạn 05/12/2026 đang chờ
When ở SCR-09 chọn "Sửa rồi ghi", đổi số tiền thành 850.000 đ rồi lưu (SCR-02)
Then giao dịch được tạo 850.000 đ, ngày 05/12/2026 (ô ngày không đổi được)
And quay về SCR-09, lần đó rời khỏi danh sách "Chờ xác nhận"
```

**AC-11 [Lỗi] — FR-44, FR-03, BR-06, MSG-01, MSG-05**

```gherkin
Given người dùng đang ở form "Sửa rồi ghi" của một lần đang chờ
When <thao tác> rồi lưu
Then hiện <thông báo>, không tạo giao dịch, dữ liệu trên form giữ nguyên
And lần đó vẫn ở danh sách "Chờ xác nhận"
```

| thao tác | thông báo |
|---|---|
| Xoá trống số tiền | MSG-01 "Vui lòng nhập số tiền" |
| Lưu khi thiết bị mất mạng | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" |

Các kiểm tra khác của form như US-01 AC-3 và US-02 AC-3.

**Câu hỏi mở:** Không có

---

## 3. Ma trận FR → US

| FR | Nội dung ngắn | US | Ghi chú |
|---|---|---|---|
| FR-01 | Bấm "+" mở form, loại Chi, ngày hôm nay | US-01 | |
| FR-02 | Ô bắt buộc / tuỳ chọn của form | US-01 | |
| FR-03 | Số tiền trống / ngoài khoảng → MSG-01, MSG-02 | US-01, US-07 | |
| FR-04 | Ngày tương lai → MSG-04 | US-01, US-07 | |
| FR-05 | Lưu hợp lệ → MSG-10 | US-01 | |
| FR-06 | Mất mạng khi lưu → MSG-05 | US-01, US-07 | |
| FR-07 | Bấm Lưu nhiều lần → 1 giao dịch | US-01 | |
| FR-08 | 200 giao dịch / ngày → MSG-08 | US-01 | |
| FR-09 | Danh sách theo ngày, tổng tháng | US-04 | |
| FR-10 | Lọc tháng / loại / danh mục | US-05 | |
| FR-11 | Tìm theo ghi chú | US-06 | |
| FR-12 | Sửa giao dịch → MSG-11 | US-07, US-04 | |
| FR-13 | Xoá giao dịch → MSG-20, MSG-12 | US-08 | |
| FR-14 | Đính kèm 1 ảnh → MSG-06 | US-03 | |
| FR-15 | Chưa chọn danh mục → MSG-03 | US-02, US-07 | |
| FR-16 | Đổi Thu ↔ Chi bỏ chọn danh mục | US-02, US-07 | |
| FR-17 | 3 cách chọn danh mục | US-02, US-09 | |
| FR-18 | Tạo / sửa danh mục tự tạo → MSG-07 | US-09 | |
| FR-19 | 50 danh mục tự tạo → MSG-08 | US-09 | |
| FR-20 | Xoá danh mục tự tạo → MSG-28, MSG-24 | US-10 | |
| FR-21 | Bộ danh mục mặc định 10 Chi / 5 Thu | US-02 | |
| FR-22 | Đổi tên / biểu tượng / ẩn danh mục mặc định | US-11, US-15, US-16 | |
| FR-23 | Tạo mẫu định kỳ → MSG-13 | US-12 | |
| FR-24 | 20 mẫu định kỳ → MSG-08 | US-12 | |
| FR-25 | Ngày 29–31 không có → ngày cuối tháng | US-15, US-16 | |
| FR-26 | Sửa định kỳ: chỉ lần này / các lần sau | US-13 | |
| FR-27 | Xoá mẫu định kỳ → MSG-26 | US-14 | |
| FR-28 | Tự động: ghi lúc 8:00, gửi MSG-23 | US-15, US-12 | US-12 AC-6: tạo sau 8:00 |
| FR-29 | Nhắc xác nhận: gửi MSG-22 lúc 8:00 | US-16, US-12 | US-12 AC-6: tạo sau 8:00 |
| FR-30 | Ghi nhận / Bỏ qua | US-16 | |
| FR-31 | Lần chờ không tự huỷ | US-16 | |
| FR-32 | Gợi ý tạo định kỳ từ khoản lặp lại | — | `[chi tiết hoá sau]` — chờ Q-16, chưa viết story |
| FR-33 | Đề xuất danh mục AI trong ≤ 3 giây | US-17 | F2.01 |
| FR-34 | AI quá 3 giây / lỗi / đề xuất không hợp lệ → MSG-21 | US-17 | F2.01 |
| FR-35 | Dùng nguồn danh mục cải thiện đề xuất | — | F2.02 `[chi tiết hoá sau]` — chưa viết story |
| FR-44 | Sửa rồi ghi một lần đang chờ | US-16 | AC-10, AC-11 |

Dòng lỗi SRS mục 3.1 không có AC: dòng 14 (MSG-25, bị đăng xuất do đăng nhập máy khác) — chờ Q-01.

## 4. Câu hỏi mở

| Mã | Câu hỏi | Story bị chặn | Ai trả lời |
|---|---|---|---|
| Q-01 | Đăng nhập / đăng ký / quy tắc 1 thiết bị thuộc module nào? | Không chặn story nào (dòng lỗi 14 chưa có AC) | BA / PO |
| Q-16 | Thế nào là "khoản chi lặp lại" để gợi ý tạo giao dịch định kỳ? | Chưa có story cho FR-32 | BA / PO |
| Q-24 | Đổi tháng đang xem chỉ trong Bộ lọc hay thêm nút ‹ › trên SCR-01? (từ wireframe Flow 2) | Không chặn (US-04) | BA |
| Q-25 | Lọc theo danh mục chọn 1 hay nhiều? Danh sách danh mục đổi theo loại Thu / Chi? (từ wireframe Flow 2) | US-05 | BA / PO |
| Q-26 | Nút "Lọc" có hiện "Lọc (n)" không? (từ wireframe Flow 2) | Không chặn (US-05) | BA |
| Q-27 | Bộ lọc có nút "Xoá lọc" không? (từ wireframe Flow 2) | US-05 | BA / PO |
| Q-28 | Giao dịch do định kỳ tạo có hiện dòng chữ phụ khi mở sửa không? (từ wireframe Flow 3) | Không chặn (US-07) | BA |

**Đã cập nhật vào SRS** (BA chốt khi viết user story, đưa vào `pfa-srs.md` ngày 2026-12-20):

| # | Nội dung | Chỗ trong SRS | Story |
|---|---|---|---|
| 1 | Mất mạng → MSG-05 (BR-06) áp dụng cả cho danh mục, mẫu định kỳ và [Ghi nhận] | Dòng lỗi 5, BR-06, MSG-05, ma trận F1.08 → F1.11 | US-09, US-10, US-11, US-12, US-13, US-14, US-16 |
| 2 | MSG-29 "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên" | FR-09, mục 7, ma trận F1.02 | US-04 |
| 3 | Sửa định kỳ: "lần này" = lần đến hạn gần nhất chưa ghi (hoặc lần đang "Chờ xác nhận") | FR-26 | US-13 |
| 4 | Ngày bắt đầu mẫu định kỳ: được ở tương lai; ở quá khứ thì bắt đầu từ kỳ kế tiếp, không ghi bù | FR-23 | US-12 |
| 5 | Ảnh hoá đơn: chọn ảnh mới thay ảnh cũ, có nút gỡ ảnh | FR-14 | US-03 |
| 6 | Đổi tên danh mục mặc định theo quy tắc tên của FR-18 (MSG-07) | FR-22, dòng lỗi 7, MSG-07 | US-11 |
| 7 | Q-20: đổi chu kỳ, chế độ hoặc ngày bắt đầu thì không hỏi, áp dụng cho các lần chưa đến hạn; lần đang chờ giữ nguyên; lần tới tính lại (BA chốt 2026-12-21) | FR-26, BR-13 | US-13 |
| 8 | Q-21: tháng đang xem trống → danh sách trống, 0 đ, không thông báo. Q-22: mẫu bắt đầu hôm nay, tạo sau 8:00 → xử lý lần hôm nay ngay lúc lưu, không gửi thông báo đẩy (BA chốt 2026-12-21) | FR-09, FR-23, FR-28, FR-29 | US-04, US-12 |
