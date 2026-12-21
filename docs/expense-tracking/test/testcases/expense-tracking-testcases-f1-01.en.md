---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
lang: en
source: expense-tracking-testcases-f1-01.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.01 — Add a transaction — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.01](../../frd/expense-tracking-frd.en.md#31-f101--add-a-transaction).

## 1. Main flow

#### TC-001 — Open the add form with type Expense and today's date

| Item | Content |
|---|---|
| Purpose | Checks the form defaults; wrong defaults make users record the wrong type or date for the most common entry |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | Today is 21/12/2026 |
| Trace | F1.01 step 1–2 · US-01 AC-1 · FR-01, FR-02 · SCR-01, SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01 | — | SCR-02 opens in add mode: type = Chi (Expense), date = 21/12/2026; amount, category, note, photo all empty |

#### TC-002 — Save an expense when all fields are valid

| Item | Content |
|---|---|
| Purpose | Checks the most basic recording flow; if it breaks, users cannot record anything |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.01 step 1–9 · US-01 AC-2 · FR-05 · BR-04 · MSG-10 · SCR-01, SCR-02, SCR-03 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01 | — | SCR-02 opens: type = Chi (Expense), date = today |
| 2 | Enter the amount and note | `50.000` · `"Cà phê sáng"` (Morning coffee) | The fields show the values entered |
| 3 | Open the category field, choose a category on SCR-03 | `"Ăn uống"` (Food & drink) | Back on SCR-02, the category field shows "Ăn uống" |
| 4 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" (Transaction saved) appears with 2 buttons [Về danh sách] (Back to list) [Thêm khoản khác] (Add another) |

#### TC-003 — The new transaction sits in its date group and the monthly expense total goes up

| Item | Content |
|---|---|
| Purpose | Checks the new entry is reflected at once in the list and monthly totals — users rely on these to know how much they spent |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | Today is 21/12/2026 |
| Trace | F1.01 step 10 · US-01 AC-2 · FR-05, FR-09 · MSG-10 · SCR-01, SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-01, note the 12/2026 expense total shown | — | The expense total is visible; call it X |
| 2 | Tap "+", enter the amount, choose a category | `50.000` · `"Ăn uống"` (Food & drink) | The form is complete |
| 3 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" (Transaction saved) appears |
| 4 | Tap [Về danh sách] (Back to list) | — | SCR-01 opens; the 50.000 đ "Ăn uống" transaction is in the 21/12/2026 date group; monthly expense total = X + 50.000 đ |

#### TC-004 — [Thêm khoản khác] (Add another) reopens an empty form

| Item | Content |
|---|---|
| Purpose | Checks that recording several entries in a row does not carry data from one entry to the next |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.01 step 9a · US-01 AC-2 · FR-05 · MSG-10 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, note, choose a category | `50.000` · `"Cà phê sáng"` · `"Ăn uống"` | The form is complete |
| 2 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" (Transaction saved) appears |
| 3 | Tap [Thêm khoản khác] (Add another) | — | SCR-02 opens in add mode: type = Chi (Expense), date = today; amount, category, note empty |

## 2. Errors and exceptions

#### TC-005 — Error when the amount is empty

| Item | Content |
|---|---|
| Purpose | Checks the app does not save a transaction without an amount and points to the right field |
| Type | Error |
| Priority | High |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.01 step 6a · US-01 AC-3 · FR-03 · MSG-01 · SCR-02 · SRS error row 1 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, choose a category, leave the amount empty | `"Ăn uống"` | The amount field is empty, the category field shows "Ăn uống" |
| 2 | Tap "Lưu" (Save) | — | MSG-01 "Vui lòng nhập số tiền" (Please enter the amount) appears at the amount field; the form keeps "Ăn uống"; MSG-10 does not appear |

#### TC-006 — Error when the amount is below 1.000 đ or has decimals

| Item | Content |
|---|---|
| Purpose | Checks the app blocks out-of-range and non-integer amounts — a wrong amount breaks every report |
| Type | Error |
| Priority | High |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.01 step 6b · US-01 AC-3 · FR-03 · MSG-02 · SCR-02 · SRS error row 2 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, choose a category | `500` · `"Ăn uống"` | The form has data |
| 2 | Tap "Lưu" (Save) | — | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" (Amount must be between 1,000 and 10,000,000,000 VND) appears at the amount field; the form is kept; MSG-10 does not appear |
| 3 | Change the amount, tap "Lưu" (Save) | `1.500,5` | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" appears at the amount field; MSG-10 does not appear |

#### TC-007 — Error when choosing a future date

| Item | Content |
|---|---|
| Purpose | Checks an entry that has not happened yet cannot be recorded (BR-05) |
| Type | Error |
| Priority | High |
| Run | Automatable |
| Preconditions | Today is 21/12/2026 |
| Trace | F1.01 step 6c · US-01 AC-4 · FR-04 · BR-05 · MSG-04 · SCR-02 · SRS error row 4 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, choose a category | `50.000` · `"Ăn uống"` | The form is complete |
| 2 | Choose the date | `22/12/2026` | The date field shows 22/12/2026 |
| 3 | Tap "Lưu" (Save) | — | MSG-04 "Không thể chọn ngày trong tương lai" (You can't choose a future date) appears; MSG-10 does not appear |

#### TC-008 — Error when no category is chosen

| Item | Content |
|---|---|
| Purpose | Checks every transaction has a category — a missing category breaks category reports (BR-02) |
| Type | Error |
| Priority | High |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.01 step 6d · US-02 AC-3 · FR-15 · BR-02 · MSG-03 · SCR-02 · SRS error row 3 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, do not choose a category | `50.000` | The category field is empty |
| 2 | Tap "Lưu" (Save) | — | MSG-03 "Vui lòng chọn danh mục" (Please choose a category) appears; the form keeps 50.000; MSG-10 does not appear |

#### TC-009 — The category is cleared when switching from Expense to Income

| Item | Content |
|---|---|
| Purpose | Checks an Income entry cannot be saved with an Expense category (BR-08) |
| Type | Error |
| Priority | High |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.01 step 3a · US-02 AC-4 · FR-16 · BR-08 · SCR-02 · SRS error row 19 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, open the category field, choose a category on SCR-03 | `"Ăn uống"` | The category field shows "Ăn uống" |
| 2 | Change the type | `Thu` (Income) | The category field is empty |

#### TC-010 — Only 1 transaction is created when "Lưu" (Save) is tapped several times

| Item | Content |
|---|---|
| Purpose | Checks hasty taps do not create duplicates that double the expense total (BR-07) |
| Type | Error |
| Priority | High |
| Run | Automatable |
| Preconditions | Today is 21/12/2026 |
| Trace | F1.01 step 5a · US-01 AC-6 · FR-07 · BR-07 · MSG-10 · SCR-02 · SRS error row 10 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, note, choose a category | `50.000` · `"Thử bấm nhiều lần"` (Multi-tap test) · `"Ăn uống"` | The form is complete |
| 2 | Tap "Lưu" (Save) 3 times in quick succession | — | MSG-10 "Đã lưu giao dịch thành công" appears once |
| 3 | Tap [Về danh sách] (Back to list) | — | The 21/12/2026 date group has exactly 1 transaction with note "Thử bấm nhiều lần" |

#### TC-011 — Block the 201st manual transaction of the day

| Item | Content |
|---|---|
| Purpose | Checks the 200 transactions / day limit blocks once reached (BR-17) |
| Type | Error |
| Priority | High |
| Run | Automatable |
| Preconditions | Today the account has created 200 manual transactions (create: add 200 transactions via F1.01; source: FR-08, BR-17) |
| Trace | F1.01 step 7a · US-01 AC-7 · FR-08 · BR-17 · MSG-08 · SCR-02 · SRS error row 8 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, choose a category | `50.000` · `"Ăn uống"` | The form is complete |
| 2 | Tap "Lưu" (Save) | — | MSG-08 "Bạn đã đạt giới hạn 200 giao dịch" (You have reached the limit of 200 transactions) appears; the form is kept; MSG-10 does not appear |

#### TC-012 — Do not save when the connection drops at "Lưu" (Save)

| Item | Content |
|---|---|
| Purpose | Checks the app does not lose what the user just entered when the connection is unstable (BR-06) |
| Type | Error |
| Priority | High |
| Run | Manual |
| Preconditions | — |
| Trace | F1.01 step 7b · US-01 AC-5 · FR-06 · BR-06 · MSG-05 · SCR-02 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount | `50.000` | The amount field shows 50.000 |
| 2 | Open the category field, choose a category on SCR-03 | `"Ăn uống"` | The category field shows "Ăn uống" |
| 3 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 4 | Tap "Lưu" (Save) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; the form still holds 50.000 and "Ăn uống"; MSG-10 does not appear |

#### TC-013 — No draft is kept when leaving the app midway

| Item | Content |
|---|---|
| Purpose | Checks the app does not keep a half-entered transaction the user never saved |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | — |
| Trace | F1.01 step \*a · US-01 AC-8 · FR-01 · SCR-01, SCR-02 · SRS error row 11 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount and note | `50.000` · `"Nháp"` (Draft) | The form has data |
| 2 | Fully close the app, then reopen it | — | The app opens SCR-01 |
| 3 | Tap "+" | — | SCR-02 is empty: type = Chi (Expense), date = today; amount and note empty |

## 3. Boundary values

#### TC-014 — Save succeeds at exactly 1.000 đ and 10.000.000.000 đ

| Item | Content |
|---|---|
| Purpose | Checks both ends of the amount range are accepted, not wrongly blocked |
| Type | Boundary |
| Priority | High |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.01 step 6b · US-01 AC-3 · FR-03 · MSG-10 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, choose a category | `1.000` · `"Ăn uống"` | The form is complete |
| 2 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" (Transaction saved) appears |
| 3 | Tap [Thêm khoản khác] (Add another), enter the amount, choose a category | `10.000.000.000` · `"Mua sắm"` (Shopping) | The form is complete |
| 4 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" appears |

#### TC-015 — Error when the amount is 1 unit outside the range

| Item | Content |
|---|---|
| Purpose | Checks the values just outside both ends are blocked |
| Type | Boundary |
| Priority | High |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.01 step 6b · US-01 AC-3 · FR-03 · MSG-02 · SCR-02 · SRS error row 2 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, choose a category | `999` · `"Ăn uống"` | The form has data |
| 2 | Tap "Lưu" (Save) | — | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" appears at the amount field; MSG-10 does not appear |
| 3 | Change the amount, tap "Lưu" (Save) | `10.000.000.001` | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" appears at the amount field; MSG-10 does not appear |

#### TC-016 — The 200th manual transaction of the day can be saved

| Item | Content |
|---|---|
| Purpose | Checks the 200 limit blocks at the right point, not 1 transaction early |
| Type | Boundary |
| Priority | High |
| Run | Automatable |
| Preconditions | Today the account has created 199 manual transactions (create: add 199 transactions via F1.01; source: FR-08, BR-17) |
| Trace | F1.01 step 7 · US-01 AC-7 · FR-08 · BR-17 · MSG-10 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount | `50.000` | The amount field shows 50.000 |
| 2 | Open the category field, choose a category on SCR-03 | `"Ăn uống"` | The category field shows "Ăn uống" |
| 3 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" appears; MSG-08 does not appear |

#### TC-017 — Transactions recorded by a recurring template do not count toward the 200 limit

| Item | Content |
|---|---|
| Purpose | Checks how the limit counts: only manual transactions — counting recurring ones would wrongly block users (BR-17) |
| Type | Boundary |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today 199 manual transactions were created and 1 transaction was recorded by a recurring template today (create: add 199 transactions via F1.01; after 8:00 create an Automatic template starting today via F1.10 so the app records it at once — F1.11 step A1b; source: FR-08, FR-23, FR-28, BR-17) |
| Trace | F1.01 step 7 · US-01 AC-7 · FR-08 · BR-17 · MSG-10 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, choose a category | `50.000` · `"Ăn uống"` | The form is complete |
| 2 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" appears; MSG-08 does not appear |

#### TC-018 — A note of exactly 200 characters can be saved

| Item | Content |
|---|---|
| Purpose | Checks a maximum-length note still saves |
| Type | Boundary |
| Priority | Low |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.01 step 3 · US-01 AC-1 · FR-02 · MSG-10 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, note, choose a category | `50.000` · `"A" × 200` (200 characters, FR-02) · `"Ăn uống"` | The note field shows all 200 characters |
| 2 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" appears |

#### TC-019 — A note of 201 characters

| Item | Content |
|---|---|
| Purpose | Checks the app does not accept a note over the 200-character limit |
| Type | Boundary |
| Priority | Low |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.01 step 3 · US-01 AC-1 · FR-02 · SCR-02 |
| Ready | No — how the app handles a note over 200 characters is missing |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the note | `"A" × 201` (201 characters, FR-02) | Need BA input: does the app stop typing at the 201st character, or allow it and show an error on save (which message) |

## 4. Non-functional

#### TC-020 — The saved message appears within 2 seconds

| Item | Content |
|---|---|
| Purpose | Checks users know at once the entry is saved and do not tap "Lưu" (Save) again |
| Type | Non-functional |
| Priority | Medium |
| Run | Manual |
| Preconditions | — |
| Trace | F1.01 step 9 · NFR-03 · MSG-10 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, choose a category | `50.000` · `"Ăn uống"` | The form has valid data |
| 2 | Tap "Lưu" (Save), time from the tap until MSG-10 appears | — | MSG-10 "Đã lưu giao dịch thành công" appears within ≤ 2 seconds |

#### TC-021 — A transaction reported as saved survives a sudden app shutdown

| Item | Content |
|---|---|
| Purpose | Checks that once the app says "saved", data is not lost even if the app or device shuts down right after |
| Type | Non-functional |
| Priority | High |
| Run | Manual |
| Preconditions | — |
| Trace | F1.01 step 8–9 · NFR-08 · MSG-10 · SCR-01, SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, note, choose a category | `50.000` · `"Kiểm tắt đột ngột"` (Sudden shutdown test) · `"Ăn uống"` | The form is complete |
| 2 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" appears |
| 3 | Force-stop the app at once, restart the device, open the app | — | SCR-01 shows the 50.000 đ transaction with note "Kiểm tắt đột ngột" |
