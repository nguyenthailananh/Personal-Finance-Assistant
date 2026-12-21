---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
lang: en
source: expense-tracking-testcases-f1-02.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.02 — View the transaction list — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.02](../../frd/expense-tracking-frd.en.md#32-f102--view-the-transaction-list).
> Step 4 (the "Có n khoản chờ xác nhận" (n entries awaiting confirmation) bar) is tested under F1.11 — batch 2.

## 1. Main flow

#### TC-022 — Newest transactions first, grouped by date, with monthly totals

| Item | Content |
|---|---|
| Purpose | Checks the home screen: order, date groups, income / expense totals and amount format — users read their spending from this screen |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | Today is 21/12/2026; 12/2026 has exactly 3 transactions: Expense 50.000 đ "Ăn uống" (Food & drink) on 20/12/2026, Expense 1.200.000 đ "Mua sắm" (Shopping) on 21/12/2026, Income 15.000.000 đ "Lương" (Salary) on 05/12/2026 (create: add via F1.01; source: FR-05) |
| Trace | F1.02 step 1–3 · US-04 AC-1 · FR-09 · NFR-10 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open the Transactions tab (SCR-01) | — | Date group order: 21/12/2026 (Mua sắm 1.200.000 đ), 20/12/2026 (Ăn uống 50.000 đ), 05/12/2026 (Lương 15.000.000 đ); top of list: income total 15.000.000 đ, expense total 1.250.000 đ |

#### TC-023 — Tapping a transaction opens the edit form directly

| Item | Content |
|---|---|
| Purpose | Checks the entry point to edit / delete from the list |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | An Expense 50.000 đ "Ăn uống" transaction with note "Cà phê sáng" (Morning coffee) exists in the month shown (create: add via F1.01; source: FR-05) |
| Trace | F1.02 step 5 · US-04 AC-2 · FR-12 · SCR-01, SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Cà phê sáng" transaction on SCR-01 | — | SCR-02 opens in edit mode, prefilled with 50.000, "Ăn uống", "Cà phê sáng"; there is a "Xoá" (Delete) button |

#### TC-024 — Show MSG-29 when the account has no transactions at all

| Item | Content |
|---|---|
| Purpose | Checks the first-use empty screen — guides users to record their first entry |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | The account has no transactions (create: delete all transactions via F1.05; source: FR-13) |
| Trace | F1.02 step 3a · US-04 AC-3 · FR-09 · MSG-29 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open the Transactions tab (SCR-01) | — | MSG-29 "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên" (No transactions yet. Tap + to record your first one) appears; income total 0 đ, expense total 0 đ |

#### TC-025 — An empty month shows no message when the account has transactions in other months

| Item | Content |
|---|---|
| Purpose | Checks MSG-29 is only for accounts that never recorded anything, not shown by mistake when just this month is empty (Q-21) |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | Today is 21/12/2026; the account has only 1 Expense 50.000 đ "Ăn uống" transaction on 15/11/2026 (create: delete all transactions via F1.05, add 1 via F1.01; source: FR-13, FR-05) |
| Trace | F1.02 step 3b · US-04 AC-5 · FR-09 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open the Transactions tab (SCR-01), viewing 12/2026 | — | The list is empty; income total 0 đ, expense total 0 đ; neither MSG-29 nor any other message appears |

## 2. Errors and exceptions

#### TC-026 — Show the offline message and no old data when opening the list

| Item | Content |
|---|---|
| Purpose | Checks users do not mistake old figures for current ones (BR-06) |
| Type | Error |
| Priority | High |
| Run | Manual |
| Preconditions | An Expense 50.000 đ "Ăn uống" transaction exists in the month shown (create: add via F1.01; source: FR-05) |
| Trace | F1.02 step 2a · US-04 AC-4 · FR-09 · BR-06 · MSG-05 · SCR-01 · SRS error row 22 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 2 | Open the Transactions tab (SCR-01) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears with a "Thử lại" (Retry) button; neither the 50.000 đ transaction nor the monthly totals are shown |

#### TC-027 — Tapping "Thử lại" (Retry) after reconnecting shows the list

| Item | Content |
|---|---|
| Purpose | Checks users can recover from being offline without reopening the app |
| Type | Error |
| Priority | High |
| Run | Manual |
| Preconditions | An Expense 50.000 đ "Ăn uống" transaction exists in the month shown (create: add via F1.01; source: FR-05) |
| Trace | F1.02 step 2a2 · US-04 AC-4 · FR-09 · BR-06 · MSG-05 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Turn off the device network, open the Transactions tab | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" appears with a "Thử lại" (Retry) button |
| 2 | Turn the network back on | — | The device is online |
| 3 | Tap "Thử lại" (Retry) | — | The list shows the 50.000 đ "Ăn uống" transaction and the month's income / expense totals |

## 3. Non-functional

#### TC-028 — The transaction list appears within 2 seconds

| Item | Content |
|---|---|
| Purpose | Checks the speed of the most-opened screen |
| Type | Non-functional |
| Priority | Medium |
| Run | Manual |
| Preconditions | Transactions exist in the month shown (create: add via F1.01; source: FR-05) |
| Trace | F1.02 step 3 · US-04 · NFR-02 · SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open the Transactions tab, time from the tap until the list appears | — | The list and monthly totals appear within ≤ 2 seconds |
