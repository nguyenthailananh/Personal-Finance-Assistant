---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
lang: en
source: expense-tracking-testcases-f1-09.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.09 — Default categories — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.09](../../frd/expense-tracking-frd.en.md#39-f109--default-categories).
> Recurring templates using a hidden category still record / remind: F1.11 (TC-139, TC-141). AI suggestion is a hidden category: F2.01 (TC-066).

## 1. Main flow

#### TC-086 — A new account has 10 Expense and 5 Income categories ready

| Item | Content |
|---|---|
| Purpose | Checks the default category set — a new user must be able to record a transaction at once without creating categories (DEC-09) |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | Need BA input: a newly created account with no category changes (how to create an account waits on Q-01) |
| Trace | F1.09 flow A · US-02 AC-1 · FR-21 · DEC-09 · SCR-06 |
| Ready | No — no way yet to create a new account (Q-01) |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06 | — | Expense has exactly 10 categories: Ăn uống (Food & drink), Di chuyển (Transport), Mua sắm (Shopping), Hoá đơn & tiện ích (Bills & utilities), Nhà ở (Housing), Sức khoẻ (Health), Giáo dục (Education), Giải trí (Entertainment), Gia đình & quà tặng (Family & gifts), Khác (Other). Income has exactly 5: Lương (Salary), Thưởng (Bonus), Kinh doanh (Business), Được tặng (Gifts received), Khác (Other) |

#### TC-087 — Renaming and changing the icon of a default category shows on transactions using it

| Item | Content |
|---|---|
| Purpose | Checks users can rename a default category the way they are used to, and the new name applies everywhere |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | An Expense 50.000 đ with category "Di chuyển" (Transport) exists (create: add via F1.01; source: FR-05) |
| Trace | F1.09 flow B · US-11 AC-1 · FR-22 · BR-15 · SCR-06, SCR-04, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 tap "Di chuyển" | — | SCR-04 opens allowing only name and icon changes; no delete, no type change |
| 2 | Change the name, choose a different icon, tap "Lưu" (Save) | `"Xăng xe"` (Fuel) · an icon other than the current one | Back on SCR-06; the category shows "Xăng xe" with the new icon |
| 3 | Open SCR-01 | — | The 50.000 đ transaction shows category "Xăng xe" with the new icon |

#### TC-088 — A hidden default category is not offered when choosing a category for a new transaction

| Item | Content |
|---|---|
| Purpose | Checks the purpose of hiding: the choose list keeps only categories the user really uses (BR-15) |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | "Giải trí" (Entertainment) is shown |
| Trace | F1.09 flow C · US-11 AC-2 · FR-22 · BR-15 · SCR-06, SCR-03 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 hide "Giải trí" | — | SCR-06 shows "Giải trí" as hidden |
| 2 | Tap "+" on SCR-01, open the category field | — | SCR-03 has no "Giải trí" |

#### TC-089 — A hidden category still shows on existing transactions and recurring templates

| Item | Content |
|---|---|
| Purpose | Checks hiding a category does not strip the category from existing transactions |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | An Expense 150.000 đ with category "Giải trí" and a recurring template with note "Netflix" 260.000 đ, category "Giải trí", start date 05/01/2027 exist (create: via F1.01 and F1.10; source: FR-05, FR-23) |
| Trace | F1.09 step C3 · US-11 AC-2 · FR-22 · SCR-06, SCR-01, SCR-07, SCR-08 · SRS error row 21 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 hide "Giải trí" | — | "Giải trí" is hidden |
| 2 | Open SCR-01 | — | The 150.000 đ transaction still shows category "Giải trí" |
| 3 | Open SCR-07, tap the template "Netflix" | — | SCR-08 still shows category "Giải trí" |

#### TC-090 — Showing a hidden category again puts it back in the choose list

| Item | Content |
|---|---|
| Purpose | Checks hiding can be undone |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | "Giải trí" is hidden (create: hide via F1.09 flow C; source: FR-22) |
| Trace | F1.09 flow C · US-11 AC-2 · FR-22 · SCR-06, SCR-03 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 show "Giải trí" again | — | "Giải trí" is shown |
| 2 | Tap "+" on SCR-01, open the category field | — | SCR-03 has "Giải trí" |

## 2. Errors and exceptions

#### TC-091 — No delete option for a default category

| Item | Content |
|---|---|
| Purpose | Checks the default category set cannot be deleted (BR-15) |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.09 step \*a · US-11 AC-3 · FR-22 · BR-15 · SCR-06, SCR-04 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 look for a delete option for "Ăn uống" (Food & drink) | — | No delete option; only rename, change icon, hide / show |
| 2 | Tap "Ăn uống" | — | SCR-04 has only the name and icon fields; no delete button |

#### TC-092 — Error when renaming a default category to a duplicate or too-long name

| Item | Content |
|---|---|
| Purpose | Checks a default category's new name follows the same rules as custom categories |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.09 step B4a · US-11 AC-4 · FR-22, FR-18 · MSG-07 · SCR-04 · SRS error row 7 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 tap "Di chuyển", change the name, tap "Lưu" (Save) | `"Ăn uống"` (same as another Expense category) | MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" (Category name must be 2–30 characters and not already exist) appears at the name field; still on SCR-04 |
| 2 | Change the name, tap "Lưu" (Save) | `"A" × 31` (31 characters, FR-18) | MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" (Category name must be 2–30 characters and not already exist) appears at the name field; still on SCR-04 |

#### TC-093 — Default category not renamed when offline

| Item | Content |
|---|---|
| Purpose | Checks the category stays unchanged when the save fails (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | — |
| Trace | F1.09 step B4b · US-11 AC-5 · FR-22 · BR-06 · MSG-05 · SCR-04 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 tap "Di chuyển", change the name | `"Xăng xe"` (Fuel) | The name field shows "Xăng xe" |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Tap "Lưu" (Save) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; still on SCR-04 |

#### TC-094 — Default category not hidden when offline

| Item | Content |
|---|---|
| Purpose | Checks the display state stays unchanged when the save fails (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | "Giải trí" (Entertainment) is shown |
| Trace | F1.09 step C2a · US-11 AC-5 · FR-22 · BR-06 · MSG-05 · SCR-06 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06, turn off the device network (airplane mode) | — | The device shows no connection |
| 2 | Hide "Giải trí" | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; "Giải trí" is still shown |
