---
type: testcases
feature: expense-tracking
status: draft
updated: 2026-12-21
lang: en
source: expense-tracking-testcases-f1-10.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
  - docs/expense-tracking/diagrams/expense-tracking-states.md
---

# F1.10 — Recurring transactions (create / edit / delete template) — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.10](../../frd/expense-tracking-frd.en.md#310-f110--recurring-transactions-create--edit--delete-template).
> Unless a TC says otherwise: **today is 21/12/2026 (Monday)**. TCs that set the date / time rely on the test environment in Q-23.
> **Template "Tiền nhà" (Rent)** is used in many TCs — created via F1.10 (source: FR-23): Expense, 5.000.000 đ, category "Nhà ở" (Housing), note "Tiền nhà", every 1 month, start date 05/01/2027, mode stated in each TC.
> **Occurrence "Tiền điện" (Electricity) awaiting** — after 8:00 today create a template via F1.10: Expense, 800.000 đ, category "Hoá đơn & tiện ích" (Bills & utilities), note "Tiền điện", every 1 month, start date 21/12/2026, mode Confirm reminder; the 21/12/2026 occurrence goes to "Chờ xác nhận" (Awaiting confirmation) as soon as it is saved (F1.11 step B1b; source: FR-23, FR-29).

## 1. Main flow

#### TC-095 — Create a recurring template with the default mode

| Item | Content |
|---|---|
| Purpose | Checks the flow for declaring a repeating amount once so it need not be re-entered each period |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The account has fewer than 20 recurring templates |
| Trace | F1.10 step A1–A7 · US-12 AC-1 · FR-23 · BR-10 · MSG-13 · SCR-07, SCR-08 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07 | — | SCR-08 opens |
| 2 | Enter type, amount, category, note, cycle, start date; keep mode Confirm reminder | `Chi` (Expense) · `5.000.000` · `"Nhà ở"` · `"Tiền nhà"` · every 1 month · `05/01/2027` | The form is complete |
| 3 | Tap "Lưu" (Save) | — | MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears; SCR-07 opens with template "Tiền nhà" |

#### TC-096 — The create form opens with default values and no image or end date

| Item | Content |
|---|---|
| Purpose | Checks the safe default "Confirm reminder" and the agreed cycle options (DEC-05, BR-10) |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Today is 21/12/2026; the account has fewer than 20 recurring templates |
| Trace | F1.10 step A2 · US-12 AC-1 · FR-23 · BR-10 · DEC-05 · SCR-07, SCR-08 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07 | — | SCR-08: type = Chi (Expense), start date = 21/12/2026, mode = Confirm reminder; cycle offers only every 1 day / week / month / year; no image field, no end date field |

#### TC-097 — A future start date can be saved and the first occurrence is the start date

| Item | Content |
|---|---|
| Purpose | Checks templates are not blocked by the "no future date" rule of ordinary transactions |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Today is 21/12/2026 |
| Trace | F1.10 step A5–A6 · US-12 AC-2 · FR-23 · MSG-13 · SCR-08, SCR-07 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter template "Tiền nhà" | `5.000.000` · `"Nhà ở"` · every 1 month · start date `05/01/2027` | The form is complete |
| 2 | Tap "Lưu" (Save) | — | MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears, MSG-04 does not; SCR-07 shows template "Tiền nhà" with next due date 05/01/2027 |

#### TC-098 — A past start date makes the first occurrence the next period, with no back-filling

| Item | Content |
|---|---|
| Purpose | Checks the app does not generate entries for past periods — back-filling would corrupt previous months' figures |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Today is 21/12/2026 |
| Trace | F1.10 step A6 · US-12 AC-2 · FR-23 · MSG-13 · SCR-08, SCR-07, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter the template, choose mode Automatic, tap "Lưu" (Save) | `5.000.000` · `"Nhà ở"` · `"Tiền nhà"` · every 1 month · start date `05/11/2026` · Automatic | MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears |
| 2 | Look at template "Tiền nhà" on SCR-07 | — | Next due date 05/01/2027 |
| 3 | Open SCR-01, look at 11/2026 and 12/2026 | — | No "Tiền nhà" transaction |

#### TC-099 — A weekly cycle repeats on the weekday of the start date

| Item | Content |
|---|---|
| Purpose | Checks how weekly due dates are worked out |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Today is 21/12/2026 |
| Trace | F1.10 step A6 · US-12 AC-5 · FR-23 · BR-10 · SCR-08, SCR-07 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter the template, tap "Lưu" (Save) | `50.000` · `"Ăn uống"` (Food & drink) · `"Ăn trưa thứ Tư"` (Wednesday lunch) · every 1 week · start date Wednesday `16/12/2026` | MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears |
| 2 | Look at the template on SCR-07 | — | Next due date Wednesday 23/12/2026 |

#### TC-100 — A monthly cycle repeats on the day of the start date

| Item | Content |
|---|---|
| Purpose | Checks how monthly due dates are worked out |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Today is 21/12/2026 |
| Trace | F1.10 step A6 · US-12 AC-5 · FR-23 · BR-10 · SCR-08, SCR-07 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter the template, tap "Lưu" (Save) | `200.000` · `"Hoá đơn & tiện ích"` · `"Gói cước"` (Phone plan) · every 1 month · start date `16/12/2026` | MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears |
| 2 | Look at the template on SCR-07 | — | Next due date 16/01/2027 |

#### TC-101 — Editing "Lần này và các lần sau" makes the template use the new details

| Item | Content |
|---|---|
| Purpose | Checks how to update a recurring amount when it changes for good (BR-13) |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Template "Tiền nhà" in mode Confirm reminder exists (see file header) |
| Trace | F1.10 step B1–B7 · US-13 AC-2 · FR-26 · BR-13 · SCR-07, SCR-08 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền nhà" | — | SCR-08 opens in edit mode, prefilled 5.000.000, with a "Xoá mẫu" (Delete template) button |
| 2 | Change the amount, tap "Lưu" (Save) | `5.500.000` | The app asks "Chỉ lần này / Lần này và các lần sau" (This occurrence only / This and following occurrences) |
| 3 | Choose "Lần này và các lần sau", then tap template "Tiền nhà" again | — | SCR-07 opens; tapping again, SCR-08 shows template amount 5.500.000 |

#### TC-102 — Editing "Chỉ lần này" applies the new details only to the next occurrence

| Item | Content |
|---|---|
| Purpose | Checks a one-off change for a single period does not alter later periods (BR-13) |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | Template "Tiền nhà" in mode Automatic exists (see file header); the next unrecorded due date is 05/01/2027 |
| Trace | F1.10 step B6a · US-13 AC-1 · FR-26 · BR-13 · SCR-07, SCR-08, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền nhà", change the amount, tap "Lưu" (Save) | `5.500.000` | The app asks "Chỉ lần này / Lần này và các lần sau" (This occurrence only / This and following occurrences) |
| 2 | Choose "Chỉ lần này", then tap template "Tiền nhà" again | — | SCR-08 still shows template amount 5.000.000 |
| 3 | Set the date / time (Q-23), open SCR-01 | `05/01/2027 8:15` | A "Tiền nhà" transaction on 05/01/2027, 5.500.000 đ |
| 4 | Set the date / time (Q-23), open SCR-01 | `05/02/2027 8:15` | A "Tiền nhà" transaction on 05/02/2027, 5.000.000 đ |

#### TC-103 — "Chỉ lần này" applies to the occurrence awaiting confirmation

| Item | Content |
|---|---|
| Purpose | Checks what "this occurrence" means when one is awaiting: it must be the awaiting one, not the next period (FR-26) |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Occurrence "Tiền điện" of 21/12/2026 is awaiting (see file header) |
| Trace | F1.10 step B6a · US-13 AC-1 · FR-26 · BR-13 · SCR-07, SCR-08, SCR-09 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền điện", change the amount, tap "Lưu" (Save) | `850.000` | The app asks "Chỉ lần này / Lần này và các lần sau" (This occurrence only / This and following occurrences) |
| 2 | Choose "Chỉ lần này" | — | SCR-07 opens |
| 3 | Open SCR-09 | — | Occurrence "Tiền điện" due 21/12/2026 shows 850.000 đ |

#### TC-104 — Changing the cycle asks nothing and recalculates the next due date

| Item | Content |
|---|---|
| Purpose | Checks a cycle change applies to occurrences not yet due and the next one follows the new cycle (Q-20) |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Today is 21/12/2026; template "Tiền nhà" 5.000.000 đ, every 1 month, start date Thursday 05/11/2026, mode Automatic, occurrences 05/11/2026 and 05/12/2026 recorded (create: on 01/11/2026 create the template via F1.10, set the date / time past 2 due dates per Q-23; source: FR-23, FR-28) |
| Trace | F1.10 step B5a · US-13 AC-5 · FR-26 · BR-13 · SCR-07, SCR-08 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền nhà", change the cycle, tap "Lưu" (Save) | every 1 week | The app does not ask "Chỉ lần này / Lần này và các lần sau"; SCR-07 opens |
| 2 | Look at template "Tiền nhà" on SCR-07 | — | Next due date Thursday 24/12/2026 |

#### TC-105 — Changing the mode to Automatic keeps the awaiting occurrence awaiting

| Item | Content |
|---|---|
| Purpose | Checks a mode change does not record an entry the user has not confirmed (Q-20) |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Occurrence "Tiền điện" of 21/12/2026 is awaiting (see file header) |
| Trace | F1.10 step B5a2 · US-13 AC-6 · FR-26 · BR-13 · SCR-08, SCR-09 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền điện", change the mode, tap "Lưu" (Save) | Automatic | The app does not ask "Chỉ lần này / Lần này và các lần sau"; SCR-07 opens |
| 2 | Open SCR-09 | — | Occurrence "Tiền điện" due 21/12/2026 is still there, 800.000 đ |

#### TC-106 — Changing the mode to Automatic records the next due occurrence automatically

| Item | Content |
|---|---|
| Purpose | Checks the new mode takes effect from the next due date |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | Occurrence "Tiền điện" of 21/12/2026 is awaiting (see file header) |
| Trace | F1.10 step B5a1 · US-13 AC-6 · FR-26, FR-28 · BR-13 · SCR-08, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền điện", change the mode, tap "Lưu" (Save) | Automatic | SCR-07 opens |
| 2 | Set the date / time (Q-23), open SCR-01 | `21/01/2027 8:15` | A "Tiền điện" transaction 800.000 đ on 21/01/2027 |

#### TC-107 — Deleting a recurring template keeps the recorded transactions

| Item | Content |
|---|---|
| Purpose | Checks stopping a recurring amount does not lose spending history (BR-18) |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | Today is 21/12/2026, before 8:00; template "Gói cước" 200.000 đ, category "Hoá đơn & tiện ích", every 1 day, mode Automatic, start date 18/12/2026 has recorded 3 transactions on 18, 19, 20/12/2026 (create: on 17/12/2026 create the template via F1.10, set the date / time past 3 due dates per Q-23; source: FR-23, FR-28) |
| Trace | F1.10 step C1–C5 · US-14 AC-1 · FR-27 · BR-18 · MSG-26 · SCR-08, SCR-07, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Gói cước", tap "Xoá mẫu" (Delete template) | — | Dialog MSG-26 "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" (Delete this recurring transaction? Recorded entries will be kept) appears with [Huỷ] (Cancel) [Xoá] (Delete) |
| 2 | Choose [Xoá] (Delete) | — | SCR-07 opens, template "Gói cước" is gone |
| 3 | Open SCR-01 | — | The 3 "Gói cước" transactions on 18, 19, 20/12/2026 are still there |

#### TC-108 — Choosing [Huỷ] when deleting a template keeps it unchanged

| Item | Content |
|---|---|
| Purpose | Checks an accidental "Xoá mẫu" can still be taken back |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Template "Tiền nhà" exists (see file header) |
| Trace | F1.10 step C3a · US-14 AC-2 · FR-27 · MSG-26 · SCR-08 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền nhà", tap "Xoá mẫu" (Delete template) | — | Dialog MSG-26 "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" (Delete this recurring transaction? Recorded entries will be kept) appears |
| 2 | Choose [Huỷ] (Cancel) | — | The dialog closes; still on SCR-08 with template "Tiền nhà" |

## 2. Errors and exceptions

#### TC-109 — Error when the template amount is empty

| Item | Content |
|---|---|
| Purpose | Checks no template lacks an amount |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The account has fewer than 20 recurring templates |
| Trace | F1.10 step A5a · US-12 AC-2 · FR-23, FR-03 · MSG-01 · SCR-08 · SRS error row 1 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, choose category and cycle, leave the amount empty | `"Nhà ở"` · every 1 month | The amount field is empty |
| 2 | Tap "Lưu" (Save) | — | MSG-01 "Vui lòng nhập số tiền" (Please enter the amount) appears at the amount field; MSG-13 does not appear |

#### TC-110 — Error when the template amount is out of range

| Item | Content |
|---|---|
| Purpose | Checks templates follow the same amount limits as ordinary transactions |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The account has fewer than 20 recurring templates |
| Trace | F1.10 step A5a · US-12 AC-2 · FR-23, FR-03 · MSG-02 · SCR-08 · SRS error row 2 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter the amount, choose category and cycle | `500` · `"Nhà ở"` · every 1 month | The form has data |
| 2 | Tap "Lưu" (Save) | — | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" (Amount must be between 1,000 and 10,000,000,000 VND) appears at the amount field; MSG-13 does not appear |

#### TC-111 — Error when the template has no category

| Item | Content |
|---|---|
| Purpose | Checks transactions created by a template always have a category (BR-02) |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The account has fewer than 20 recurring templates |
| Trace | F1.10 step A5a · US-12 AC-2 · FR-23, FR-15 · BR-02 · MSG-03 · SCR-08 · SRS error row 3 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter amount and cycle, choose no category | `5.000.000` · every 1 month | The category field is empty |
| 2 | Tap "Lưu" (Save) | — | MSG-03 "Vui lòng chọn danh mục" (Please choose a category) appears; MSG-13 does not appear |

#### TC-112 — Block creating the 21st template

| Item | Content |
|---|---|
| Purpose | Checks the limit of 20 recurring templates per account (BR-17) |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The account already has 20 recurring templates (create: create 20 templates via F1.10; source: FR-24, BR-17) |
| Trace | F1.10 step A2a · US-12 AC-3 · FR-24 · BR-17 · MSG-08 · SCR-07 · SRS error row 8 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07 | — | MSG-08 "Bạn đã đạt giới hạn 20 giao dịch định kỳ" (You have reached the limit of 20 recurring transactions) appears; SCR-08 does not open, still on SCR-07 |

#### TC-113 — New template not saved when offline

| Item | Content |
|---|---|
| Purpose | Checks entered data is not lost on a flaky connection (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | The account has fewer than 20 recurring templates |
| Trace | F1.10 step A5b · US-12 AC-4 · FR-23 · BR-06 · MSG-05 · SCR-08 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter template "Tiền nhà" | `5.000.000` · `"Nhà ở"` · every 1 month · start date `05/01/2027` | The form is complete |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Tap "Lưu" (Save) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; still on SCR-08, the form keeps its data; MSG-13 does not appear |

#### TC-114 — Template not edited when offline

| Item | Content |
|---|---|
| Purpose | Checks the template stays unchanged when the save fails (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | Template "Tiền nhà" exists (see file header) |
| Trace | F1.10 step B4b · US-13 AC-4 · FR-26 · BR-06 · MSG-05 · SCR-08 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền nhà", change the amount | `5.500.000` | The amount field shows 5.500.000 |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Tap "Lưu" (Save) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; the app does not ask "Chỉ lần này / Lần này và các lần sau"; still on SCR-08 |

#### TC-115 — Template not deleted when offline

| Item | Content |
|---|---|
| Purpose | Checks the template stays intact when the delete fails (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | Template "Tiền nhà" exists (see file header) |
| Trace | F1.10 step C4a · US-14 AC-3 · FR-27 · BR-06 · MSG-05 · SCR-08 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền nhà", tap "Xoá mẫu" (Delete template) | — | Dialog MSG-26 "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" (Delete this recurring transaction? Recorded entries will be kept) appears |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Choose [Xoá] (Delete) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; still on SCR-08 with template "Tiền nhà" |

## 3. Boundary values

#### TC-116 — A yearly template starting 29/02 uses 28/02 in non-leap years

| Item | Content |
|---|---|
| Purpose | Checks how the due date is worked out when 29/02 does not exist |
| Type | Boundary |
| Priority | Low |
| Run | Automatable |
| Preconditions | Today is 21/12/2026 |
| Trace | F1.10 step A6 · FR-23, FR-25 · BR-12 · SCR-08, SCR-07 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter the template, tap "Lưu" (Save) | `500.000` · `"Gia đình & quà tặng"` (Family & gifts) · `"Quà sinh nhật"` (Birthday gift) · every 1 year · start date `29/02/2024` | MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears |
| 2 | Look at the template on SCR-07 | — | Next due date 28/02/2027 |

#### TC-117 — A past start date whose cycle falls exactly on today

| Item | Content |
|---|---|
| Purpose | Checks the first occurrence when one period of the cycle falls exactly on today — easy to skip or record twice |
| Type | Boundary |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Today is 21/12/2026, before 8:00 |
| Trace | F1.10 step A6 · US-12 AC-2 · FR-23, FR-26 · SCR-08, SCR-07 |
| Ready | No — unclear whether the period falling on today counts as the first occurrence |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter the template, tap "Lưu" (Save) | `5.000.000` · `"Nhà ở"` · `"Tiền nhà"` · every 1 month · start date `21/11/2026` | MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears |
| 2 | Look at the template on SCR-07 | — | Need BA input: is the next due date 21/12/2026 or 21/01/2027 (FR-23 says "next period counted from today", FR-26 says "next period after today") |

#### TC-118 — The 20th recurring template can be created

| Item | Content |
|---|---|
| Purpose | Checks the limit of 20 blocks exactly at the threshold, not one template early |
| Type | Boundary |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The account already has 19 recurring templates (create: create 19 templates via F1.10; source: FR-24, BR-17) |
| Trace | F1.10 step A2 · US-12 AC-3 · FR-24 · BR-17 · MSG-13 · SCR-07, SCR-08 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07 | — | SCR-08 opens; MSG-08 does not appear |
| 2 | Enter template "Tiền nhà", tap "Lưu" (Save) | `5.000.000` · `"Nhà ở"` · every 1 month · start date `05/01/2027` | MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears; SCR-07 has template "Tiền nhà" |

## 4. State

#### TC-119 — A recorded occurrence stays unchanged when the template is edited

| Item | Content |
|---|---|
| Purpose | Checks the forbidden transition "Recorded → another state": editing a template must not change recorded figures (BR-13) |
| Type | State |
| Priority | High |
| Run | Automatable |
| Preconditions | As TC-104: template "Tiền nhà" 5.000.000 đ has recorded occurrences 05/11/2026 and 05/12/2026 |
| Trace | F1.10 step B6 · US-13 AC-3 · FR-26 · BR-13 · SCR-08, SCR-01 · state diagram, forbidden transition 2 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền nhà", change the amount, tap "Lưu" (Save) | `5.500.000` | The app asks "Chỉ lần này / Lần này và các lần sau" (This occurrence only / This and following occurrences) |
| 2 | Choose "Lần này và các lần sau" | — | SCR-07 opens |
| 3 | Open SCR-01, look at the "Tiền nhà" transactions on 05/11/2026 and 05/12/2026 | — | Both transactions are still 5.000.000 đ |

#### TC-120 — Deleting a template with an awaiting occurrence cancels that occurrence

| Item | Content |
|---|---|
| Purpose | Checks the transition "Awaiting confirmation → Cancelled": a deleted template leaves no hanging reminder (BR-18) |
| Type | State |
| Priority | High |
| Run | Automatable |
| Preconditions | Occurrence "Tiền điện" of 21/12/2026 is awaiting (see file header) |
| Trace | F1.10 step C4 · US-14 AC-1 · FR-27 · BR-18 · MSG-26 · SCR-08, SCR-09 · SRS error row 17 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-09 | — | Occurrence "Tiền điện" due 21/12/2026 is there |
| 2 | On SCR-07 tap template "Tiền điện", tap "Xoá mẫu" (Delete template), choose [Xoá] (Delete) | — | SCR-07 opens, template "Tiền điện" is gone |
| 3 | Open SCR-09 | — | Occurrence "Tiền điện" is gone |

#### TC-121 — A deleted template creates no new occurrence on the next due date

| Item | Content |
|---|---|
| Purpose | Checks that after deleting a template no occurrence is recorded or reminded (BR-18) |
| Type | State |
| Priority | Medium |
| Run | Manual |
| Preconditions | Template "Tiền nhà" in mode Automatic exists (see file header), next due date 05/01/2027 |
| Trace | F1.10 step C4 · US-14 AC-1 · FR-27 · BR-18 · SCR-08, SCR-01 · state diagram, row 4 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-07 tap template "Tiền nhà", tap "Xoá mẫu" (Delete template), choose [Xoá] (Delete) | — | SCR-07 no longer has template "Tiền nhà" |
| 2 | Set the date / time (Q-23), open SCR-01 | `05/01/2027 8:15` | No "Tiền nhà" transaction on 05/01/2027; the phone receives no MSG-23 notification for "Tiền nhà" |
