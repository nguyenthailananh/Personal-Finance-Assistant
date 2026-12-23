---
type: testcases
feature: expense-tracking
status: draft
updated: 2026-12-23
lang: en
source: expense-tracking-testcases-f1-05.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.05 — Delete a transaction — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.05](../../frd/expense-tracking-frd.en.md#35-f105--delete-a-transaction).
> **Sample transaction** used in TC-046, 047, 049, 050 — created via F1.01 (source: FR-05): Expense 50.000 đ "Ăn uống" (Food & drink) with note "Ghi nhầm" (Wrong entry) on 20/12/2026.

## 1. Main flow

#### TC-046 — Permanently delete a transaction after confirming

| Item | Content |
|---|---|
| Purpose | Checks the delete flow: asks for confirmation, deletes permanently, recalculates the monthly total (BR-09) |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | The sample transaction exists (see top of file); note the 12/2026 expense total shown on SCR-01, call it X |
| Trace | F1.05 step 1–5 · US-08 AC-1 · FR-13 · BR-09 · MSG-20, MSG-12 · SCR-02, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Ghi nhầm" transaction on SCR-01 | — | SCR-02 opens in edit mode with a "Xoá giao dịch" (Delete transaction) button |
| 2 | Tap "Xoá giao dịch" (Delete transaction) | — | The MSG-20 "Xoá giao dịch này? Bạn không thể khôi phục lại" (Delete this transaction? You can't restore it) dialog appears with [Huỷ] (Cancel) [Xoá] (Delete) |
| 3 | Choose [Xoá] (Delete) | — | MSG-12 "Đã xoá giao dịch" (Transaction deleted) appears; SCR-01 opens without the "Ghi nhầm" transaction; monthly expense total = X − 50.000 đ |

#### TC-047 — Choosing [Huỷ] (Cancel) in the confirmation keeps the transaction

| Item | Content |
|---|---|
| Purpose | Checks a mistaken tap on "Xoá giao dịch" (Delete transaction) can be backed out |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | The sample transaction exists (see top of file) |
| Trace | F1.05 step 3a · US-08 AC-2 · FR-13 · MSG-20 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Ghi nhầm" transaction on SCR-01, tap "Xoá giao dịch" (Delete transaction) | — | The MSG-20 "Xoá giao dịch này? Bạn không thể khôi phục lại" dialog appears |
| 2 | Choose [Huỷ] (Cancel) | — | The dialog closes; still on SCR-02 with the 50.000 "Ăn uống" "Ghi nhầm" transaction; MSG-12 does not appear |

#### TC-048 — Deleting a transaction recorded by a template does not delete the template

| Item | Content |
|---|---|
| Purpose | Checks deleting 1 recorded entry does not remove the recurring template (BR-19) |
| Type | Happy |
| Priority | High |
| Run | Manual |
| Preconditions | The recurring transaction "Gói cước" (Phone plan) 200.000 đ exists (create: as at the top of F1.04 — after 8:00 create an Automatic template starting today via F1.10; source: FR-23, FR-28) |
| Trace | F1.05 step 4b · US-08 AC-3 · FR-13 · BR-19 · MSG-12 · SCR-02, SCR-07 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Gói cước" transaction on SCR-01, tap "Xoá giao dịch" (Delete transaction), choose [Xoá] (Delete) | — | MSG-12 "Đã xoá giao dịch" (Transaction deleted) appears |
| 2 | Open SCR-07 | — | The "Gói cước" 200.000 đ template is still there, with its next due date |

## 2. Errors and exceptions

#### TC-049 — No deletion when the connection drops at confirmation

| Item | Content |
|---|---|
| Purpose | Checks the transaction is intact when deletion fails (BR-06) |
| Type | Error |
| Priority | High |
| Run | Manual |
| Preconditions | The sample transaction exists (see top of file) |
| Trace | F1.05 step 4a · US-08 AC-4 · FR-13 · BR-06 · MSG-05 · SCR-02 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Ghi nhầm" transaction on SCR-01, tap "Xoá giao dịch" (Delete transaction) | — | The MSG-20 "Xoá giao dịch này? Bạn không thể khôi phục lại" dialog appears |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Choose [Xoá] (Delete) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; still on SCR-02 with the "Ghi nhầm" transaction; MSG-12 does not appear |

## 3. Non-functional

#### TC-050 — The deleted message appears within 2 seconds

| Item | Content |
|---|---|
| Purpose | Checks users know at once the deletion is done |
| Type | Non-functional |
| Priority | Medium |
| Run | Manual |
| Preconditions | The sample transaction exists (see top of file) |
| Trace | F1.05 step 5 · US-08 · NFR-03 · MSG-12 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Ghi nhầm" transaction on SCR-01, tap "Xoá giao dịch" (Delete transaction) | — | The MSG-20 "Xoá giao dịch này? Bạn không thể khôi phục lại" dialog appears |
| 2 | Choose [Xoá] (Delete), time from the tap until MSG-12 appears | — | MSG-12 "Đã xoá giao dịch" appears within ≤ 2 seconds |
