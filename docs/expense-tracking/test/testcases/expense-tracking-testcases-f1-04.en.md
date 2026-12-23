---
type: testcases
feature: expense-tracking
status: draft
updated: 2026-12-23
lang: en
source: expense-tracking-testcases-f1-04.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.04 — Edit a transaction — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.04](../../frd/expense-tracking-frd.en.md#34-f104--edit-a-transaction).
> Form checks shared with F1.01: MSG-01 (TC-005), MSG-04 (TC-007), type switch clears the category (TC-009). This file covers only what is specific to editing.
> **Sample transaction** used in TC-039, 041, 042, 043, 045 — created via F1.01 (source: FR-05): Expense 50.000 đ "Ăn uống" (Food & drink) with note "Cà phê sáng" (Morning coffee) on 20/12/2026.
> **Transaction recorded by a recurring template** used in TC-040 (and F1.05 TC-048) — after 8:00, create a template with note "Gói cước" (Phone plan), 200.000 đ, category "Hoá đơn & tiện ích" (Bills & utilities), Automatic mode, start date today via F1.10; the app records today's transaction at once (F1.11 step A1b; source: FR-23, FR-28).

## 1. Main flow

#### TC-039 — Save an amount change and show MSG-11

| Item | Content |
|---|---|
| Purpose | Checks the basic edit flow — users can fix a wrong entry |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | The sample transaction exists (see top of file) |
| Trace | F1.04 step 1–7 · US-07 AC-1 · FR-12 · MSG-11 · SCR-01, SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Cà phê sáng" transaction on SCR-01 | — | SCR-02 opens in edit mode, prefilled with 50.000, "Ăn uống" |
| 2 | Change the amount | `65.000` | The amount field shows 65.000 |
| 3 | Tap "Lưu" (Save) | — | MSG-11 "Đã cập nhật giao dịch" (Transaction updated) appears; SCR-01 opens and the "Cà phê sáng" transaction shows 65.000 đ |

#### TC-040 — Editing a transaction recorded by a template does not change the template

| Item | Content |
|---|---|
| Purpose | Checks editing 1 recorded entry does not corrupt the template's later periods (BR-19) |
| Type | Happy |
| Priority | High |
| Run | Manual |
| Preconditions | The recurring transaction "Gói cước" 200.000 đ exists (see top of file) |
| Trace | F1.04 step 6a · US-07 AC-2 · FR-12 · BR-19 · MSG-11 · SCR-01, SCR-02, SCR-07, SCR-08 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Gói cước" transaction on SCR-01, change the amount, tap "Lưu" (Save) | `250.000` | MSG-11 "Đã cập nhật giao dịch" (Transaction updated) appears |
| 2 | Open SCR-07, tap the "Gói cước" template | — | SCR-08 shows the template amount is still 200.000 |

## 2. Errors and exceptions

#### TC-041 — Error and no update when the edited amount is out of range

| Item | Content |
|---|---|
| Purpose | Checks a recorded transaction is not overwritten with a wrong amount |
| Type | Error |
| Priority | High |
| Run | Automatable |
| Preconditions | The sample transaction exists (see top of file) |
| Trace | F1.04 step 5a · US-07 AC-3 · FR-12, FR-03 · MSG-02 · SCR-02 · SRS error row 2 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Cà phê sáng" transaction on SCR-01, change the amount | `500` | The amount field shows 500 |
| 2 | Tap "Lưu" (Save) | — | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" (Amount must be between 1,000 and 10,000,000,000 VND) appears at the amount field; still on SCR-02; MSG-11 does not appear |

#### TC-042 — "Choose a category" error when the type is switched without re-choosing

| Item | Content |
|---|---|
| Purpose | Checks switching Expense → Income does not keep the old Expense category (BR-02, BR-08) |
| Type | Error |
| Priority | High |
| Run | Automatable |
| Preconditions | The sample transaction exists (see top of file) |
| Trace | F1.04 step 3a, 5a · US-07 AC-3 · FR-12, FR-15, FR-16 · BR-08 · MSG-03 · SCR-02 · SRS error row 3 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Cà phê sáng" transaction on SCR-01 | — | SCR-02 in edit mode, the category field shows "Ăn uống" |
| 2 | Change the type | `Thu` (Income) | The category field is empty |
| 3 | Tap "Lưu" (Save) | — | MSG-03 "Vui lòng chọn danh mục" (Please choose a category) appears; MSG-11 does not appear |

#### TC-043 — No update when the connection drops while saving changes

| Item | Content |
|---|---|
| Purpose | Checks the user's edits are not lost when the connection is unstable (BR-06) |
| Type | Error |
| Priority | High |
| Run | Manual |
| Preconditions | The sample transaction exists (see top of file) |
| Trace | F1.04 step 5b · US-07 AC-3 · FR-12, FR-06 · BR-06 · MSG-05 · SCR-02 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Cà phê sáng" transaction on SCR-01, change the amount | `65.000` | The amount field shows 65.000 |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Tap "Lưu" (Save) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; the form still holds 65.000; MSG-11 does not appear |

## 3. Boundary values

#### TC-044 — A transaction can be edited when 200 transactions were already created today

| Item | Content |
|---|---|
| Purpose | Checks the 200 / day limit only blocks creating, not editing |
| Type | Boundary |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Today the account has created 200 manual transactions, including an Expense 50.000 đ "Ăn uống" with note "Cà phê sáng" (create: add 200 transactions via F1.01; source: FR-08, BR-17) |
| Trace | F1.04 step 5 · US-07 AC-4 · FR-12, FR-08 · BR-17 · MSG-11 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Cà phê sáng" transaction on SCR-01, change the amount | `65.000` | The amount field shows 65.000 |
| 2 | Tap "Lưu" (Save) | — | MSG-11 "Đã cập nhật giao dịch" (Transaction updated) appears; MSG-08 does not appear |

## 4. Non-functional

#### TC-045 — The updated message appears within 2 seconds

| Item | Content |
|---|---|
| Purpose | Checks users know at once the edit is done |
| Type | Non-functional |
| Priority | Medium |
| Run | Manual |
| Preconditions | The sample transaction exists (see top of file) |
| Trace | F1.04 step 7 · US-07 · NFR-03 · MSG-11 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Cà phê sáng" transaction on SCR-01, change the amount | `65.000` | The amount field shows 65.000 |
| 2 | Tap "Lưu" (Save), time from the tap until MSG-11 appears | — | MSG-11 "Đã cập nhật giao dịch" appears within ≤ 2 seconds |
