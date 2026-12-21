---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
lang: en
source: expense-tracking-testcases-f1-11.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
  - docs/expense-tracking/diagrams/expense-tracking-states.md
---

# F1.11 — Record / remind recurring transactions — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.11](../../frd/expense-tracking-frd.en.md#311-f111--record--remind-recurring-transactions).
> TCs that wait for or set the date / time, or simulate a failing push notification service, rely on the test environment in Q-23. Push notifications MSG-22 / MSG-23 are checked on the phone screen.
> **Template "Gói cước" (Phone plan) due 22/12/2026** — created on 21/12/2026 via F1.10 (source: FR-23): Expense, 200.000 đ, category "Hoá đơn & tiện ích" (Bills & utilities), note "Gói cước", every 1 month, start date 22/12/2026, mode Automatic.
> **Template "Tiền điện" (Electricity) due 22/12/2026** — as above but: 800.000 đ, note "Tiền điện", mode Confirm reminder.
> **Occurrence "Tiền điện" awaiting now** — today 21/12/2026, after 8:00, create template "Tiền điện" in mode Confirm reminder, start date 21/12/2026; the 21/12/2026 occurrence goes to "Chờ xác nhận" (Awaiting confirmation) as soon as it is saved (F1.11 step B1b; source: FR-23, FR-29).
> **Occurrence "Tiền điện" awaiting since 05/12/2026** — on 04/12/2026 create template "Tiền điện" in mode Confirm reminder, start date 05/12/2026; set the date / time past 05/12/2026 8:00 and on to 08/12/2026 (Q-23; source: FR-23, FR-29).

## 1. Main flow

#### TC-122 — A recurring amount is recorded automatically before 8:15 on the due date

| Item | Content |
|---|---|
| Purpose | Checks the core value of Automatic mode: a repeating amount is recorded on the right day with no action from the user (BR-11) |
| Type | Happy |
| Priority | High |
| Run | Manual |
| Preconditions | Today is 22/12/2026, before 8:00; template "Gói cước" due 22/12/2026 exists (see file header) |
| Trace | F1.11 step A1–A3 · US-15 AC-1 · FR-28 · BR-11 · NFR-05 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Do not open the app; wait (or set the time per Q-23) until 8:15 | `22/12/2026 8:15` | — |
| 2 | Open the app, open the Transactions tab (SCR-01) | — | The 22/12/2026 date group has a "Gói cước" transaction 200.000 đ, category "Hoá đơn & tiện ích" |

#### TC-123 — The automatically-recorded notification arrives between 8:00 and 8:15

| Item | Content |
|---|---|
| Purpose | Checks the user is told about the entry just recorded, in the right time window (BR-11, NFR-05) |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 22/12/2026, before 8:00; template "Gói cước" due 22/12/2026 exists (see file header); the phone is on and online |
| Trace | F1.11 step A4 · US-15 AC-1 · FR-28 · BR-11 · NFR-05 · MSG-23 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Wait until 8:15, check notifications on the phone | `22/12/2026 8:00–8:15` | Between 8:00 and 8:15, MSG-23 "Đã tự ghi Gói cước 200.000 đ" (Automatically recorded Gói cước 200,000 VND) arrives |

#### TC-124 — An empty template note makes the notification use the category name

| Item | Content |
|---|---|
| Purpose | Checks the notification always has a readable name even when the template has no note |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 22/12/2026, before 8:00; an Automatic template 200.000 đ, category "Hoá đơn & tiện ích", **empty note**, due 22/12/2026 (create: on 21/12/2026 via F1.10; source: FR-23) |
| Trace | F1.11 section Messages · FR-28 · MSG-23 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Wait until 8:15, check notifications on the phone | `22/12/2026 8:00–8:15` | MSG-23 "Đã tự ghi Hoá đơn & tiện ích 200.000 đ" (Automatically recorded Bills & utilities 200,000 VND) arrives |

#### TC-125 — Tapping the automatically-recorded notification opens the transaction list

| Item | Content |
|---|---|
| Purpose | Checks the path from the notification to the entry just recorded |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | MSG-23 for template "Gói cước" on 22/12/2026 has arrived (as TC-123) |
| Trace | F1.11 step A5 · US-15 AC-2 · FR-28 · MSG-23 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap notification MSG-23 "Đã tự ghi Gói cước 200.000 đ" (Automatically recorded Gói cước 200,000 VND) | — | The app opens SCR-01; the 22/12/2026 date group has a "Gói cước" transaction 200.000 đ |

#### TC-126 — An Automatic template starting today, created after 8:00, records at once with no notification

| Item | Content |
|---|---|
| Purpose | Checks today's occurrence is not missed when a template is created late, and no extra notification is sent (Q-22) |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 21/12/2026, 9:00 |
| Trace | F1.11 step A1b · US-12 AC-6 · FR-23, FR-28 · MSG-13 · SCR-08, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter the template, choose the mode, tap "Lưu" (Save) | `5.000.000` · `"Nhà ở"` (Housing) · `"Tiền nhà"` (Rent) · every 1 month · start date `21/12/2026` · Automatic | MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears |
| 2 | Open SCR-01; check notifications on the phone | — | A "Tiền nhà" transaction 5.000.000 đ on 21/12/2026; no MSG-23 for "Tiền nhà" |

#### TC-127 — The confirmation reminder arrives between 8:00 and 8:15

| Item | Content |
|---|---|
| Purpose | Checks the user is reminded on time to decide whether to record or skip (BR-11, NFR-05) |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 22/12/2026, before 8:00; template "Tiền điện" due 22/12/2026 exists (see file header); the phone is on and online |
| Trace | F1.11 step B1–B3 · US-16 AC-1 · FR-29 · BR-11 · NFR-05 · MSG-22 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Wait until 8:15, check notifications on the phone | `22/12/2026 8:00–8:15` | Between 8:00 and 8:15, MSG-22 "Hôm nay có khoản Tiền điện 800.000 đ. Xác nhận ghi?" (Today you have Tiền điện 800,000 VND. Record it?) arrives with [Bỏ qua] (Skip) [Ghi nhận] (Record) |

#### TC-128 — The due occurrence enters the awaiting list and the home screen shows the awaiting banner

| Item | Content |
|---|---|
| Purpose | Checks a user who missed the notification still sees awaiting entries when opening the app (FR-31) |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 22/12/2026, after 8:15; template "Tiền điện" due 22/12/2026 (see file header); no other occurrence is awaiting |
| Trace | F1.11 step B4–C1 · F1.02 step 4 · US-16 AC-1 · FR-29, FR-31 · SCR-01, SCR-09 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open the app (SCR-01) | — | A banner "Có 1 khoản chờ xác nhận" (1 entry awaiting confirmation) is shown |
| 2 | Tap the banner | — | SCR-09 opens: row "Tiền điện" 800.000 đ, due 22/12/2026, with [Ghi nhận] (Record) [Bỏ qua] (Skip) |

#### TC-129 — A Confirm reminder template starting today, created after 8:00, enters the awaiting list at once with no notification

| Item | Content |
|---|---|
| Purpose | Checks today's occurrence is not missed when a template is created late, and no extra notification is sent (Q-22) |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 21/12/2026, 9:00 |
| Trace | F1.11 step B1b · US-12 AC-6 · FR-23, FR-29 · MSG-13 · SCR-08, SCR-09 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "Tạo mới" (Create new) on SCR-07, enter the template, keep mode Confirm reminder, tap "Lưu" (Save) | `800.000` · `"Hoá đơn & tiện ích"` · `"Tiền điện"` · every 1 month · start date `21/12/2026` | MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears |
| 2 | Open SCR-09; check notifications on the phone | — | Occurrence "Tiền điện" 800.000 đ due 21/12/2026 is there; no MSG-22 for "Tiền điện" |

#### TC-130 — Recording late gives the transaction the due date

| Item | Content |
|---|---|
| Purpose | Checks a late-recorded entry still sits on the day it occurred, keeping monthly figures right (BR-14) |
| Type | Happy |
| Priority | High |
| Run | Manual |
| Preconditions | Today is 08/12/2026; occurrence "Tiền điện" awaiting since 05/12/2026 (see file header) |
| Trace | F1.11 step C1–C4 · US-16 AC-2 · FR-30 · BR-14 · SCR-09, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-09 | — | Row "Tiền điện" 800.000 đ, due 05/12/2026 |
| 2 | Tap [Ghi nhận] (Record) on that row | — | The row disappears from SCR-09 |
| 3 | Open SCR-01 | — | Transaction "Tiền điện" 800.000 đ sits in the 05/12/2026 date group, not 08/12/2026 |

#### TC-131 — Record directly from the reminder notification

| Item | Content |
|---|---|
| Purpose | Checks the fastest way to record: without opening the app |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 22/12/2026, MSG-22 for template "Tiền điện" has arrived (as TC-127) |
| Trace | F1.11 step C2–C4 · US-16 AC-2 · FR-30 · MSG-22 · SCR-01, SCR-09 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap [Ghi nhận] (Record) on notification MSG-22 "Hôm nay có khoản Tiền điện 800.000 đ. Xác nhận ghi?" (Today you have Tiền điện 800,000 VND. Record it?) | — | The notification closes |
| 2 | Open the app, look at SCR-01 and SCR-09 | — | SCR-01 has transaction "Tiền điện" 800.000 đ on 22/12/2026; SCR-09 no longer has row "Tiền điện" |

#### TC-132 — Skipping creates no transaction

| Item | Content |
|---|---|
| Purpose | Checks an amount that did not occur is not recorded; also checks a skipped occurrence has no way to be recorded again (forbidden transition "Skipped → Recorded") |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Occurrence "Tiền điện" awaiting now (see file header) |
| Trace | F1.11 step C2a · US-16 AC-3 · FR-30 · SCR-09, SCR-01 · state diagram, forbidden transition 4 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-09 tap [Bỏ qua] (Skip) on row "Tiền điện" | — | The row disappears from SCR-09 |
| 2 | Open SCR-01 | — | No "Tiền điện" transaction |

#### TC-133 — Edit and record uses the edited details and keeps the due date

| Item | Content |
|---|---|
| Purpose | Checks how to record when the actual amount differs from the template (e.g. this month's electricity bill is higher) |
| Type | Happy |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 08/12/2026; occurrence "Tiền điện" awaiting since 05/12/2026 (see file header) |
| Trace | F1.11 step C2b · US-16 AC-10 · FR-44 · BR-14 · SCR-09, SCR-02, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-09 choose "Sửa rồi ghi" (Edit and record) on row "Tiền điện" | — | SCR-02 opens prefilled 800.000, "Hoá đơn & tiện ích", date 05/12/2026 |
| 2 | Change the amount, tap "Lưu" (Save) | `850.000` | Back on SCR-09; row "Tiền điện" is gone |
| 3 | Open SCR-01 | — | Transaction "Tiền điện" 850.000 đ sits in the 05/12/2026 date group |

#### TC-134 — On the edit-and-record form, the date cannot be changed

| Item | Content |
|---|---|
| Purpose | Checks users cannot move the date of a recurring entry while editing (BR-14) |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Occurrence "Tiền điện" awaiting now (see file header) |
| Trace | F1.11 step C2b1 · US-16 AC-10 · FR-44 · BR-14 · SCR-09, SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-09 choose "Sửa rồi ghi" (Edit and record) on row "Tiền điện" | — | SCR-02 shows date 21/12/2026; the date field cannot be changed |

#### TC-135 — After recording, the awaiting banner count goes down

| Item | Content |
|---|---|
| Purpose | Checks the home screen banner reflects the right number of entries still awaiting |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Occurrence "Tiền điện" awaiting now (see file header) and occurrence "Tiền nước" (Water) 150.000 đ awaiting (create: same way, note "Tiền nước"; source: FR-23, FR-29) |
| Trace | F1.11 step C4 · F1.02 step 4 · US-16 AC-2 · FR-30, FR-31 · SCR-01, SCR-09 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-01 | — | A banner "Có 2 khoản chờ xác nhận" (2 entries awaiting confirmation) is shown |
| 2 | Tap the banner, on SCR-09 tap [Ghi nhận] (Record) on row "Tiền điện" | — | Row "Tiền điện" disappears from SCR-09 |
| 3 | Go back to SCR-01 | — | The banner shows "Có 1 khoản chờ xác nhận" (1 entry awaiting confirmation) |

## 2. Errors and exceptions

#### TC-136 — Still recorded automatically when at 8:00 the phone is off, offline or the push notification service fails

| Item | Content |
|---|---|
| Purpose | Checks recording does not depend on the user's phone — no occurrence is lost (NFR-05) |
| Type | Error |
| Priority | High |
| Run | Manual |
| Preconditions | Today is 22/12/2026, before 8:00; template "Gói cước" due 22/12/2026 exists (see file header) |
| Trace | F1.11 step A1a, A4a · US-15 AC-4 · FR-28 · NFR-05 · SCR-01 · SRS error row 12, 13 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Before 8:00 set up 1 of 3 situations (rerun the TC for each situation, with a new template each time) | phone off · airplane mode · simulated push notification service failure (Q-23) | — |
| 2 | After 8:15 turn the phone / network back on, open SCR-01 | — | The 22/12/2026 date group has a "Gói cước" transaction 200.000 đ |

#### TC-137 — Still enters the awaiting list when at 8:00 the phone is off, offline or the push notification service fails

| Item | Content |
|---|---|
| Purpose | Checks the reminder is not lost even if the user receives no notification |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 22/12/2026, before 8:00; template "Tiền điện" due 22/12/2026 exists (see file header) |
| Trace | F1.11 step B1a, B3a · US-16 AC-6 · FR-29, FR-31 · NFR-05 · SCR-09 · SRS error row 12, 13 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Before 8:00 set up 1 of 3 situations (rerun the TC for each situation, with a new template each time) | phone off · airplane mode · simulated push notification service failure (Q-23) | — |
| 2 | After 8:15 turn the phone / network back on, open SCR-09 | — | Occurrence "Tiền điện" 800.000 đ due 22/12/2026 is there |

#### TC-138 — Still recorded automatically when the user has already created 200 transactions today

| Item | Content |
|---|---|
| Purpose | Checks the 200-per-day limit does not block recurring entries (BR-17) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 22/12/2026, before 8:00, 200 manual transactions created today (create: add 200 transactions via F1.01; source: FR-08); template "Gói cước" due 22/12/2026 exists (see file header) |
| Trace | F1.11 step A2b · US-15 AC-5 · FR-28, FR-08 · BR-17 · SCR-01 · SRS error row 20 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Wait (or set the time per Q-23) until 8:15, open SCR-01 | `22/12/2026 8:15` | The 22/12/2026 date group has a "Gói cước" transaction 200.000 đ |

#### TC-139 — Still recorded automatically when the template uses a hidden default category

| Item | Content |
|---|---|
| Purpose | Checks hiding a category does not stop recurring amounts that use it (FR-22) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 22/12/2026, before 8:00; an Automatic template with note "Netflix", 260.000 đ, category "Giải trí" (Entertainment), due 22/12/2026; "Giải trí" is hidden (create: on 21/12/2026 create the template via F1.10, then hide "Giải trí" via F1.09 flow C; source: FR-23, FR-22) |
| Trace | F1.11 step A2a · US-15 AC-6 · FR-22, FR-28 · MSG-23 · SCR-01 · SRS error row 21 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Wait until 8:15, check notifications on the phone | `22/12/2026 8:00–8:15` | MSG-23 "Đã tự ghi Netflix 260.000 đ" (Automatically recorded Netflix 260,000 VND) arrives |
| 2 | Open SCR-01 | — | A "Netflix" transaction 260.000 đ on 22/12/2026, category "Giải trí" |

#### TC-140 — Recording still creates the transaction when 200 transactions already exist today

| Item | Content |
|---|---|
| Purpose | Checks the 200-per-day limit does not block confirming a recurring entry (BR-17) |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | 200 manual transactions created today (create: add 200 transactions via F1.01; source: FR-08); occurrence "Tiền điện" awaiting now (see file header) |
| Trace | F1.11 step C2d · US-16 AC-7 · FR-30, FR-08 · BR-17 · SCR-09, SCR-01 · SRS error row 20 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-09 tap [Ghi nhận] (Record) on row "Tiền điện" | — | The row disappears from SCR-09; MSG-08 does not appear |
| 2 | Open SCR-01 | — | Transaction "Tiền điện" 800.000 đ on 21/12/2026 |

#### TC-141 — Still reminded and recordable when the template uses a hidden default category

| Item | Content |
|---|---|
| Purpose | Checks hiding a category neither loses the reminder nor blocks recording (FR-22) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 22/12/2026, before 8:00; a Confirm reminder template with note "Netflix", 260.000 đ, category "Giải trí", due 22/12/2026; "Giải trí" is hidden (create: as TC-139 but mode Confirm reminder; source: FR-23, FR-22) |
| Trace | F1.11 step C2d · US-16 AC-8 · FR-22, FR-29, FR-30 · MSG-22 · SCR-09, SCR-01 · SRS error row 21 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Wait until 8:15, check notifications on the phone | `22/12/2026 8:00–8:15` | MSG-22 "Hôm nay có khoản Netflix 260.000 đ. Xác nhận ghi?" (Today you have Netflix 260,000 VND. Record it?) arrives |
| 2 | Open SCR-09, tap [Ghi nhận] (Record) on row "Netflix" | — | The row disappears from SCR-09 |
| 3 | Open SCR-01 | — | A "Netflix" transaction 260.000 đ on 22/12/2026, category "Giải trí" |

#### TC-142 — Not recorded when offline

| Item | Content |
|---|---|
| Purpose | Checks the awaiting occurrence is not lost when recording fails (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | Occurrence "Tiền điện" awaiting now (see file header) |
| Trace | F1.11 step C3a · US-16 AC-9 · FR-30 · BR-06 · MSG-05 · SCR-09 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-09 | — | Row "Tiền điện" is there |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Tap [Ghi nhận] (Record) on row "Tiền điện" | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; row "Tiền điện" is still on SCR-09 |

#### TC-143 — Error when edit-and-record leaves the amount empty

| Item | Content |
|---|---|
| Purpose | Checks the edit-and-record form validates data like the add transaction form |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Occurrence "Tiền điện" awaiting now (see file header) |
| Trace | F1.11 step C2b3 · US-16 AC-11 · FR-44, FR-03 · MSG-01 · SCR-09, SCR-02 · SRS error row 1 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-09 choose "Sửa rồi ghi" (Edit and record) on row "Tiền điện" | — | SCR-02 opens prefilled 800.000 |
| 2 | Clear the amount, tap "Lưu" (Save) | — | MSG-01 "Vui lòng nhập số tiền" (Please enter the amount) appears at the amount field; still on SCR-02 |

#### TC-144 — Not recorded when edit-and-record is saved offline

| Item | Content |
|---|---|
| Purpose | Checks the edited details are not lost and the occurrence stays awaiting when saving fails (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | Occurrence "Tiền điện" awaiting now (see file header) |
| Trace | F1.11 step C2b3 · US-16 AC-11 · FR-44 · BR-06 · MSG-05 · SCR-02 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-09 choose "Sửa rồi ghi" (Edit and record) on row "Tiền điện", change the amount | `850.000` | The amount field shows 850.000 |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Tap "Lưu" (Save) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; the form keeps 850.000; still on SCR-02 |

## 3. Boundary values

#### TC-145 — Due day 31 falls on 28/02 in a non-leap year

| Item | Content |
|---|---|
| Purpose | Checks a monthly amount is not skipped in shorter months (BR-12) |
| Type | Boundary |
| Priority | Medium |
| Run | Manual |
| Preconditions | An Automatic template with note "Tiền nhà" (Rent), 5.000.000 đ, category "Nhà ở" (Housing), every 1 month, start date 31/01/2027 (create: before 31/01/2027 via F1.10; source: FR-23) |
| Trace | F1.11 · US-15 AC-3 · FR-25 · BR-12 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Set the date / time (Q-23), open SCR-01 | `28/02/2027 8:15` | A "Tiền nhà" transaction 5.000.000 đ on 28/02/2027 |

#### TC-146 — Due day 31 falls on 29/02 in a leap year

| Item | Content |
|---|---|
| Purpose | Checks a leap year takes the right last day of February, the 29th |
| Type | Boundary |
| Priority | Low |
| Run | Manual |
| Preconditions | Template as TC-145 but start date 31/01/2028 (create: before 31/01/2028 via F1.10; source: FR-23) |
| Trace | F1.11 · US-15 AC-3 · FR-25 · BR-12 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Set the date / time (Q-23), open SCR-01 | `29/02/2028 8:15` | A "Tiền nhà" transaction 5.000.000 đ on 29/02/2028 |

#### TC-147 — Due days 30 and 31 both fall on 30/04

| Item | Content |
|---|---|
| Purpose | Checks a 30-day month: day 30 stays, day 31 takes the last day of the month |
| Type | Boundary |
| Priority | Medium |
| Run | Manual |
| Preconditions | 2 Automatic templates every 1 month, category "Nhà ở", 1.000.000 đ: note "Ngày 30" (Day 30) start date 30/03/2027 and note "Ngày 31" (Day 31) start date 31/03/2027 (create: before 30/03/2027 via F1.10; source: FR-23) |
| Trace | F1.11 · US-15 AC-3 · FR-25 · BR-12 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Set the date / time (Q-23), open SCR-01 | `30/04/2027 8:15` | The 30/04/2027 date group has both "Ngày 30" and "Ngày 31" transactions |

#### TC-148 — A day-31 reminder is sent on 28/02 in a non-leap year

| Item | Content |
|---|---|
| Purpose | Checks the last-day-of-month rule for Confirm reminder mode |
| Type | Boundary |
| Priority | Medium |
| Run | Manual |
| Preconditions | A Confirm reminder template with note "Tiền nhà", 5.000.000 đ, category "Nhà ở", every 1 month, start date 31/01/2027 (create: before 31/01/2027 via F1.10; source: FR-23) |
| Trace | F1.11 · US-16 AC-5 · FR-25, FR-29 · BR-12 · SCR-09 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Set the date / time (Q-23), open SCR-09 | `28/02/2027 8:15` | Occurrence "Tiền nhà" due 28/02/2027 is there |

## 4. State

#### TC-149 — An awaiting occurrence is not cancelled automatically when the next due date arrives

| Item | Content |
|---|---|
| Purpose | Checks the forbidden transition "Awaiting confirmation → auto-cancelled": an entry the user has not handled must not vanish on its own (BR-14) |
| Type | State |
| Priority | Medium |
| Run | Manual |
| Preconditions | Today is 21/12/2026, after 8:00; a template with note "Tiền điện", 800.000 đ, category "Hoá đơn & tiện ích", every 1 day, mode Confirm reminder, start date 21/12/2026 — the 21/12 occurrence goes to "Chờ xác nhận" (Awaiting confirmation) as soon as it is saved (create: create the template via F1.10; source: FR-23, FR-29, F1.11 step B1b) |
| Trace | F1.11 step C2c · US-16 AC-4 · FR-31 · BR-14 · SCR-09 · state diagram, forbidden transition 1 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-09 | — | 1 row "Tiền điện" 800.000 đ, due 21/12/2026 |
| 2 | Do nothing; set the date / time to 22/12/2026 8:15 (Q-23), open SCR-09 again | `22/12/2026 8:15` | 2 rows "Tiền điện": due 21/12/2026 and 22/12/2026; the 21/12 row is still there |
