---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
lang: en
source: expense-tracking-testcases-f1-07.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.07 — Choose a category — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.07](../../frd/expense-tracking-frd.en.md#37-f107--choose-a-category).
> Shared with F1.01: no category → MSG-03 (TC-008), type switch clears the category (TC-009). AI suggestion and category source: F2.01 (TC-060 → TC-067). Hidden categories not shown when choosing: F1.09 (batch 2).

## 1. Main flow

#### TC-057 — The category screen shows only categories of the same type

| Item | Content |
|---|---|
| Purpose | Checks users cannot pick a category of a different type than the transaction (BR-02) |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | The account has no custom Income categories and no default Income category is hidden |
| Trace | F1.07 step 1–2 · US-02 AC-1 · FR-17, FR-21 · BR-02 · SCR-02, SCR-03 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, change the type | `Thu` (Income) | Income form, category field empty |
| 2 | Open the category field | — | SCR-03 shows 5 Income categories: Lương (Salary), Thưởng (Bonus), Kinh doanh (Business), Được tặng (Gifts received), Khác (Other), and "+ Tạo danh mục mới" (+ Create new category); no Expense category (e.g. "Ăn uống" (Food & drink)) |

#### TC-058 — Choosing an existing category shows it in the category field

| Item | Content |
|---|---|
| Purpose | Checks the most common way of choosing a category |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.07 step 3–4 · US-02 AC-2 · FR-17 · SCR-02, SCR-03 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, open the category field | — | SCR-03 opens with the Expense categories |
| 2 | Choose a category | `"Di chuyển"` (Transport) | SCR-03 closes, back on SCR-02; the category field shows "Di chuyển" |

#### TC-059 — Create a new category from the choose screen and have it selected at once

| Item | Content |
|---|---|
| Purpose | Checks users can create a category without leaving the form they are filling |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | No Expense category named "Cà phê" (Coffee) exists |
| Trace | F1.07 step 3b · US-09 AC-2 · FR-17, FR-18 · SCR-02, SCR-03, SCR-04 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, open the category field, choose "+ Tạo danh mục mới" (+ Create new category) | — | SCR-04 opens in create mode, type = Chi (Expense) |
| 2 | Enter the name, tap "Lưu" (Save) | `"Cà phê"` | Back on SCR-02; the category field shows "Cà phê" |
