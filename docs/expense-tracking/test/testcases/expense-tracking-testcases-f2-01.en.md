---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
lang: en
source: expense-tracking-testcases-f2-01.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F2.01 — Category suggestion (AI Categorization module) — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F2.01](../../frd/expense-tracking-frd.en.md#312-f201--category-suggestion-ai-categorization-module).
> TCs that simulate a slow / failing AI service or a specific suggestion rely on the test environment in Q-23.

## 1. Main flow

#### TC-060 — Show 1 same-type suggestion at the top of the list within 3 seconds

| Item | Content |
|---|---|
| Purpose | Checks the core value of AI: a fast, same-type suggestion, even without a note (BR-03) |
| Type | Happy |
| Priority | High |
| Run | Manual |
| Preconditions | The AI service works normally |
| Trace | F2.01 step 1–5 · US-17 AC-1 · FR-33 · BR-03 · SCR-02, SCR-03 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount and note; leave the category empty | `50.000` · `"Cà phê sáng"` (Morning coffee) | Expense form, category field empty |
| 2 | Open the category field, time until the suggestion appears | — | Within ≤ 3 seconds, the top of SCR-03 has 1 category marked as suggested; it is an Expense category and is in the list shown |
| 3 | Tap "+" for a new form, enter the amount, leave note and category empty, open the category field | `50.000` | Within ≤ 3 seconds there is still 1 Expense suggestion at the top of SCR-03 |

#### TC-061 — Keeping the suggestion records source "Giữ đề xuất" (Kept suggestion)

| Item | Content |
|---|---|
| Purpose | Checks the app records that the user kept the suggestion — this data is used to improve the AI (BR-04) |
| Type | Happy |
| Priority | High |
| Run | Manual |
| Preconditions | The AI service works normally |
| Trace | F2.01 step 6 · US-17 AC-2 · FR-33, FR-05 · BR-04 · MSG-10 · SCR-02, SCR-03 |
| Ready | No — where QA can see the category source is missing |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount and note, open the category field | `50.000` · `"Cà phê sáng"` | The top of SCR-03 has 1 suggestion |
| 2 | Choose the suggested category | — | Back on SCR-02, the category field shows the suggested category |
| 3 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" (Transaction saved) appears; category source = "Giữ đề xuất" (Kept suggestion) — Need BA input: where QA can see the category source (the FRD names no screen showing it) |

#### TC-062 — Choosing a category other than the suggestion records source "Tự chọn" (Picked)

| Item | Content |
|---|---|
| Purpose | Checks the app records correctly when the user ignores the suggestion (BR-04) |
| Type | Happy |
| Priority | High |
| Run | Manual |
| Preconditions | The AI service works normally |
| Trace | F2.01 step 6a · US-17 AC-2 · FR-33, FR-05 · BR-04 · MSG-10 · SCR-02, SCR-03 |
| Ready | No — where QA can see the category source is missing |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount and note, open the category field | `50.000` · `"Cà phê sáng"` | The top of SCR-03 has 1 suggestion |
| 2 | Choose an Expense category other than the suggestion | `"Mua sắm"` (Shopping) (if the suggestion is "Mua sắm", choose `"Giải trí"` (Entertainment)) | Back on SCR-02, the category field shows the chosen category |
| 3 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" appears; category source = "Tự chọn" (Picked) — Need BA input: where QA can see the category source |

#### TC-063 — Creating a new category records source "Tạo mới" (Newly created)

| Item | Content |
|---|---|
| Purpose | Checks the app records correctly when the user creates a new category instead of using the suggestion (BR-04) |
| Type | Happy |
| Priority | High |
| Run | Manual |
| Preconditions | The AI service works normally; no Expense category named "Quán quen" (Usual spot) exists |
| Trace | F2.01 step 6b · US-17 AC-2 · FR-33, FR-17, FR-05 · BR-04 · MSG-10 · SCR-02, SCR-03, SCR-04 |
| Ready | No — where QA can see the category source is missing |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount and note, open the category field | `50.000` · `"Cà phê sáng"` | The top of SCR-03 has 1 suggestion |
| 2 | Choose "+ Tạo danh mục mới" (+ Create new category), enter the name, tap "Lưu" (Save) | `"Quán quen"` | Back on SCR-02, the category field shows "Quán quen" |
| 3 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" appears; category source = "Tạo mới" (Newly created) — Need BA input: where QA can see the category source |

#### TC-064 — No suggestion when the category field already has a category

| Item | Content |
|---|---|
| Purpose | Checks the app only asks the AI when the field is empty and does not get in the way when the user changes category (BR-03) |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | — |
| Trace | F2.01 step 1a · US-17 AC-3 · FR-33 · BR-03 · SCR-02, SCR-03 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, open the category field, choose a category | `"Ăn uống"` (Food & drink) | The category field shows "Ăn uống" |
| 2 | Open the category field again | — | SCR-03 shows only the category list; no suggestion, no MSG-21 |

## 2. Errors and exceptions

#### TC-065 — "No suggestion" when the AI service takes over 3 seconds or fails

| Item | Content |
|---|---|
| Purpose | Checks a slow / failing AI does not block the user, and a late answer does not pop in (FR-34) |
| Type | Error |
| Priority | High |
| Run | Manual |
| Preconditions | The AI service is simulated to answer after 5 seconds (Q-23) |
| Trace | F2.01 step 4a · US-17 AC-4 · FR-34 · BR-03 · MSG-21 · SCR-03 · SRS error row 9 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount and note | `50.000` · `"Cà phê sáng"` | Expense form, category field empty |
| 2 | Open the category field, wait 6 seconds | — | After 3 seconds SCR-03 shows the list with MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục" (No suggestion yet, please choose a category); by the 6th second still no suggestion has appeared |
| 3 | Switch the simulation to an AI service error; tap "+" for a new form, enter the amount, open the category field | `50.000` | SCR-03 shows the list with MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục"; no suggestion |

#### TC-066 — "No suggestion" when the AI suggests a hidden or different-type category

| Item | Content |
|---|---|
| Purpose | Checks the app never offers a suggestion the user is not allowed to choose |
| Type | Error |
| Priority | High |
| Run | Manual |
| Preconditions | The default category "Giải trí" (Entertainment) is hidden (create: hide via F1.09 flow C; source: FR-22); the AI service is simulated to return "Giải trí" (Q-23) |
| Trace | F2.01 step 5a · US-17 AC-4 · FR-33, FR-34 · MSG-21 · SCR-03 · SRS error row 9 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, open the category field | `50.000` | SCR-03 shows the list with MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục"; no suggestion; "Giải trí" is not in the list |
| 2 | Switch the simulation so the AI returns "Lương" (Salary, an Income category); tap "+" for a new Expense form, enter the amount, open the category field | `50.000` | SCR-03 shows the list with MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục"; no suggestion |

#### TC-067 — A category can still be chosen and saved after "no suggestion"

| Item | Content |
|---|---|
| Purpose | Checks an AI failure does not stop users from recording transactions |
| Type | Error |
| Priority | High |
| Run | Manual |
| Preconditions | The AI service is simulated to fail (Q-23) |
| Trace | F2.01 step 4a2 · US-17 AC-4 · FR-34 · MSG-21, MSG-10 · SCR-02, SCR-03 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, open the category field | `50.000` | SCR-03 shows MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục" |
| 2 | Choose a category | `"Ăn uống"` (Food & drink) | Back on SCR-02, the category field shows "Ăn uống" |
| 3 | Tap "Lưu" (Save) | — | MSG-10 "Đã lưu giao dịch thành công" (Transaction saved) appears |
