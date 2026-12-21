---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
lang: en
source: expense-tracking-testcases-f1-03.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.03 — Filter, search transactions — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.03](../../frd/expense-tracking-frd.en.md#33-f103--filter-search-transactions).
> **Filter data set** used in TC-029, 030, 033, 034, 036, 038 — created via F1.01 (source: FR-05): Expense 50.000 đ "Ăn uống" (Food & drink) 10/11/2026 · Expense 200.000 đ "Di chuyển" (Transport) 12/11/2026 · Income 15.000.000 đ "Lương" (Salary) 05/11/2026 · Expense 80.000 đ "Ăn uống" 02/12/2026.

## 1. Main flow

#### TC-029 — Filter by month, type and category

| Item | Content |
|---|---|
| Purpose | Checks the filter result matches all 3 conditions at once |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Today is 21/12/2026; the filter data set exists (see top of file) |
| Trace | F1.03 step A1–A4 · US-05 AC-1 · FR-10 · SCR-01, SCR-05 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the filter button on SCR-01 | — | SCR-05 opens with the default filter: 12/2026, both Income and Expense, all categories |
| 2 | Choose month, type, category, then tap "Áp dụng" (Apply) | `11/2026` · `Chi` (Expense) · `"Ăn uống"` | SCR-01 shows only the 50.000 đ "Ăn uống" transaction on 10/11/2026 |

#### TC-030 — Income / expense totals while filtering

| Item | Content |
|---|---|
| Purpose | Checks the totals shown at the top while filtering — users easily misread them |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The filter data set exists (see top of file) |
| Trace | F1.03 step A4 · US-05 AC-1 · FR-10 · SCR-01, SCR-05 |
| Ready | No — unclear whether totals cover the whole month or only the filtered part |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the filter button, choose month, type, category, then tap "Áp dụng" (Apply) | `11/2026` · `Chi` (Expense) · `"Ăn uống"` | SCR-01 shows only the 50.000 đ "Ăn uống" transaction |
| 2 | Look at the income / expense totals at the top of the list | — | Need BA input: whole-month totals for 11/2026 (income 15.000.000 đ, expense 250.000 đ) or only the filtered part (income 0 đ, expense 50.000 đ) |

#### TC-031 — Note search ignores case and accents

| Item | Content |
|---|---|
| Purpose | Checks users typing fast without accents still find the entry |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | A transaction with note "Cà phê sáng với Lan" (Morning coffee with Lan) exists (create: add via F1.01; source: FR-05) |
| Trace | F1.03 step B1–B3 · US-06 AC-1 · FR-11 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Type a keyword in the search box on SCR-01 (one keyword at a time) | `cà phê` · `ca phe` · `CA PHE SANG` | For all 3 keywords, the results include the "Cà phê sáng với Lan" transaction |

#### TC-032 — Search covers all months and keeps the type filter

| Item | Content |
|---|---|
| Purpose | Checks search is not limited to the month shown but still respects the active type / category filter |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Today is 21/12/2026; an Expense transaction with note "cà phê" on 10/10/2026 and an Income transaction with note "cà phê" on 10/12/2026 exist (create: add via F1.01; source: FR-05) |
| Trace | F1.03 step B2 · US-06 AC-4 · FR-11 · SCR-01, SCR-05 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the filter button, choose month and type, then tap "Áp dụng" (Apply) | `12/2026` · `Chi` (Expense) | SCR-01 is filtered to 12/2026, type Expense |
| 2 | Type a keyword in the search box | `cà phê` | Results include the Expense transaction on 10/10/2026; not the Income transaction on 10/12/2026 |

#### TC-033 — Closing the filter without applying keeps the previous filter

| Item | Content |
|---|---|
| Purpose | Checks unapplied changes do not change the list being viewed |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The filter data set exists (see top of file) |
| Trace | F1.03 step A2a · FR-10 · SCR-01, SCR-05 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the filter button, choose month, type, category, then tap "Áp dụng" (Apply) | `11/2026` · `Chi` (Expense) · `"Ăn uống"` | SCR-01 shows only the 50.000 đ "Ăn uống" transaction |
| 2 | Tap the filter button, change the type, close SCR-05 without tapping "Áp dụng" (Apply) | `Thu` (Income) | Back on SCR-01, still only the 50.000 đ "Ăn uống" transaction on 10/11/2026 |

## 2. Errors and exceptions

#### TC-034 — Show "no results" when the filter matches nothing

| Item | Content |
|---|---|
| Purpose | Checks users clearly see there are no results and do not think the app is broken |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The filter data set exists (see top of file) |
| Trace | F1.03 step A4a · US-05 AC-2 · FR-10 · MSG-27 · SCR-01, SCR-05 · SRS error row 18 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the filter button, choose month, type, category, then tap "Áp dụng" (Apply) | `11/2026` · `Thu` (Income) · `"Thưởng"` (Bonus) | MSG-27 "Không tìm thấy giao dịch phù hợp" (No matching transactions found) appears |

#### TC-035 — Show "no results" when the search matches no note

| Item | Content |
|---|---|
| Purpose | Checks the empty search screen |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | No transaction note contains "zzqq" |
| Trace | F1.03 step B3a · US-06 AC-2 · FR-11 · MSG-27 · SCR-01 · SRS error row 18 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Type a keyword in the search box on SCR-01 | `zzqq` | MSG-27 "Không tìm thấy giao dịch phù hợp" (No matching transactions found) appears |

#### TC-036 — Show the offline message when applying a filter

| Item | Content |
|---|---|
| Purpose | Checks filter results never come from old data while offline (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | The filter data set exists (see top of file) |
| Trace | F1.03 step A4b · US-05 AC-3 · FR-10 · BR-06 · MSG-05 · SCR-01, SCR-05 · SRS error row 22 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the filter button on SCR-01, choose the month | `11/2026` | SCR-05 shows 11/2026 |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Tap "Áp dụng" (Apply) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears with a "Thử lại" (Retry) button; no transactions are shown |

#### TC-037 — Show the offline message when searching notes

| Item | Content |
|---|---|
| Purpose | Checks search results never come from old data while offline (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | A transaction with note "Cà phê sáng với Lan" exists (create: add via F1.01; source: FR-05) |
| Trace | F1.03 step B2a · US-06 AC-3 · FR-11 · BR-06 · MSG-05 · SCR-01 · SRS error row 22 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 2 | Type a keyword in the search box on SCR-01 | `cà phê` | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" appears with a "Thử lại" (Retry) button; no transactions are shown |

## 3. Non-functional

#### TC-038 — Filter and search results appear within 2 seconds

| Item | Content |
|---|---|
| Purpose | Checks filter / search speed |
| Type | Non-functional |
| Priority | Medium |
| Run | Manual |
| Preconditions | The filter data set exists (see top of file) and a transaction with note "Cà phê sáng với Lan" exists (create: add via F1.01; source: FR-05) |
| Trace | F1.03 step A4, B3 · US-05, US-06 · NFR-02 · SCR-01, SCR-05 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Filter by month and type, time from tapping "Áp dụng" (Apply) until results appear | `11/2026` · `Chi` (Expense) | Results appear within ≤ 2 seconds |
| 2 | Type a keyword in the search box, time from finishing typing until results appear | `cà phê` | Results appear within ≤ 2 seconds |
