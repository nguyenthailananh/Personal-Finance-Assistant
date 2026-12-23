---
type: frd
feature: expense-tracking
status: draft
updated: 2026-12-23
lang: en
source: expense-tracking-frd.md
sources:
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
  - docs/expense-tracking/wireframes/expense-tracking-wireframes.md
  - docs/_product/diagrams/pfa-erd.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
---

# Expense Tracking — Functional Requirements Document

## 1. Introduction

- **Scope:** the 11 functions F1.01 → F1.11 of the Expense Tracking module, plus F2.01 (Category suggestion — AI Categorization module), because the category picker SCR-03 is part of the Expense Tracking user flow (same as US-17).
- **Not included:** F1.12 (FR-32 `[detail later]`, waits for Q-16), F2.02 (FR-35 `[detail later]`), F1.13 → F1.15 (Won't); per-screen element tables (belong to `/wireframe`); test cases (belong to `/test-cases`); the Account information group (waits for Q-01).
- **Sources:** SRS sections 3.1, 3.2, 4, 7; user stories US-01 → US-17; user flow (SCR-01 → SCR-09, screen transition table); ERD; Discovery sections 7–8.
- **Screens:** button and field names in the flows follow the [wireframes](../wireframes/expense-tracking-wireframes.en.md) (SCR-01, SCR-05: Flow 2; SCR-02, SCR-03: Flow 3); screens without a wireframe follow the user flow.
- **How to read the flows:** main steps are numbered `1, 2, 3…`; a branch is attached to the step where it splits off (`6a`, sub-step `6a1`); `*a` is a branch that can happen at several steps. Functions with several sub-flows use a letter prefix (`A1`, `B3a`). Cite in other documents as `F1.01 step 6a`.

## 2. Function list

| F | Function | Actor | Trigger | FR | US | SCR | Diagram |
|---|---|---|---|---|---|---|---|
| F1.01 | Add a transaction | User | Tap "+" | FR-01 → FR-08 | US-01 | SCR-01, SCR-02 | [Activity](../diagrams/expense-tracking-activity.en.md#1-f101-add-a-transaction) |
| F1.02 | View the transaction list | User | Open the Transactions tab | FR-09 | US-04 | SCR-01 | — |
| F1.03 | Filter, search transactions | User | Tap "Lọc" (Filter) / type in the search box | FR-10, FR-11 | US-05, US-06 | SCR-01, SCR-05 | — |
| F1.04 | Edit a transaction | User | Tap a transaction | FR-12 | US-07, US-04 | SCR-01, SCR-02, SCR-03 | — |
| F1.05 | Delete a transaction | User | Tap "Xoá giao dịch" (Delete transaction) on the edit form | FR-13 | US-08 | SCR-02, SCR-01 | — |
| F1.06 | Attach a receipt photo | User | Choose to add a photo on the form | FR-14 | US-03 | SCR-02 | — |
| F1.07 | Choose a category | User | Open the category field | FR-15, FR-16, FR-17 | US-02 | SCR-02, SCR-03, SCR-08 | — |
| F1.08 | Custom categories | User | Create / edit / delete on SCR-06, quick create on SCR-03 | FR-18, FR-19, FR-20 | US-09, US-10 | SCR-03, SCR-04, SCR-06 | — |
| F1.09 | Default categories | App, User | Account created / open a default category on SCR-06 | FR-21, FR-22 | US-02, US-11 | SCR-04, SCR-06 | — |
| F1.10 | Recurring transactions (create / edit / delete template) | User | Tap "Create new" / tap a template on SCR-07 | FR-23 → FR-27 | US-12, US-13, US-14 | SCR-07, SCR-08, SCR-03 | [State](../diagrams/expense-tracking-state.en.md#1-recurring-occurrence) |
| F1.11 | Record / remind recurring transactions | System (scheduler), Push notification service, User | 8:00 on the due date | FR-25, FR-28 → FR-31 | US-15, US-16 | SCR-01, SCR-09, SCR-02 | [Activity](../diagrams/expense-tracking-activity.en.md#2-f111-record--remind-recurring-transactions-at-800) · [Activity](../diagrams/expense-tracking-activity.en.md#3-f111-handle-an-awaiting-occurrence) · [State](../diagrams/expense-tracking-state.en.md#1-recurring-occurrence) |
| F2.01 | Category suggestion *(AI Categorization module)* | User, App, AI service | Open an empty category field | FR-33, FR-34 | US-17 | SCR-03 | [Sequence](../diagrams/expense-tracking-sequence.en.md#1-f201-category-suggestion) |

## 3. Function specifications

### 3.1 F1.01 — Add a transaction

| Item | Content |
|---|---|
| Description | The user records a new income or expense right when it happens. |
| Actor | User |
| Trigger | Tap "+" on SCR-01, or [Add another] after saving |
| Preconditions | The user is signed in (BR-01, Q-01) |
| Success outcome | 1 new transaction is saved with all fields in section 4.1, including the category source; the list and monthly totals on SCR-01 are recalculated |
| Failure guarantee | No transaction is created, not even a partial one; the data on the form is kept (except when leaving the app — `*a`) |

**Main flow**

1. The user taps "+" on SCR-01.
2. The App opens SCR-02 in add mode: type = Expense, date = today, other fields empty (FR-01, FR-02).
3. The user chooses the type, enters the amount, chooses the date, enters a note (optional) and attaches a photo (optional — F1.06).
4. The user chooses the category (F1.07; AI suggestion — F2.01).
5. The user taps "Lưu" (Save).
6. The App checks the amount, date and category (FR-03, FR-04, FR-15).
7. The App checks the number of transactions created today (FR-08, BR-17) and the network connection (BR-06).
8. The App saves the transaction with its category source and creation time (FR-05, BR-04).
9. The App shows MSG-10 with 2 buttons [Back to list] [Add another].
10. The user chooses [Back to list]; the App opens SCR-01, the new transaction sits in its date group, and the monthly income / expense totals are recalculated.

**Branches & exceptions**

- **3a. The user switches Income ↔ Expense after choosing a category:**
  - 3a1. The App clears the category (FR-16, BR-08).
  - 3a2. Continue at step 4.
- **5a. The user taps "Lưu" several times in a row:**
  - 5a1. The App handles only the first tap and ignores later taps until there is a result (FR-07, BR-07).
  - 5a2. Only 1 transaction is created; continue at step 6.
- **6a. Amount is empty:**
  - 6a1. The App shows MSG-01 at the amount field, does not save, keeps the data.
  - 6a2. Back to step 3.
- **6b. Amount outside 1,000 – 10,000,000,000 VND or not a whole number:**
  - 6b1. The App shows MSG-02 at the amount field, does not save, keeps the data.
  - 6b2. Back to step 3.
- **6c. Date is in the future:**
  - 6c1. The App shows MSG-04, does not save (BR-05).
  - 6c2. Back to step 3.
- **6d. No category chosen:**
  - 6d1. The App shows MSG-03, does not save (BR-02).
  - 6d2. Back to step 4.
- **7a. The account has already created 200 transactions today (recurring auto-records not counted):**
  - 7a1. The App shows MSG-08 "Bạn đã đạt giới hạn 200 giao dịch", does not save, keeps the form.
  - 7a2. End.
- **7b. No network:**
  - 7b1. The App shows MSG-05, does not save, keeps the data on the form (BR-06).
  - 7b2. Back to step 5.
- **9a. The user chooses [Add another]:**
  - 9a1. The App reopens an empty SCR-02 as in step 2.
- **\*a. The user leaves the app at any of steps 2–5:**
  - \*a1. The App keeps no draft; next time "+" opens an empty form as in step 2 (SRS error row 11).
  - \*a2. End.

**Rules:** BR-02 — category mandatory, same type · BR-04 — record the category source · BR-05 — date not in the future · BR-06 — network required to save · BR-07 — multiple Save taps create only 1 · BR-08 — switching type clears the category · BR-17 — 200 transactions / day

> Diagram: [expense-tracking-activity.en.html](../diagrams/expense-tracking-activity.en.html) — section 1

**Traceability**

| Part | FR | AC |
|---|---|---|
| Main flow | FR-01, FR-02, FR-05 | US-01 AC-1, AC-2 |
| 3a | FR-16 | US-02 AC-4 |
| 5a | FR-07 | US-01 AC-6 |
| 6a, 6b | FR-03 | US-01 AC-3 |
| 6c | FR-04 | US-01 AC-4 |
| 6d | FR-15 | US-02 AC-3 |
| 7a | FR-08 | US-01 AC-7 |
| 7b | FR-06 | US-01 AC-5 |
| 9a | FR-05 | US-01 AC-2 |
| \*a | FR-01 | US-01 AC-8 |

### 3.2 F1.02 — View the transaction list

| Item | Content |
|---|---|
| Description | The user views the month's transactions, newest first, with total income and total expense. |
| Actor | User |
| Trigger | Open the Transactions tab (home screen) |
| Preconditions | The user is signed in (Q-01) |
| Success outcome | SCR-01 shows the transactions of the month being viewed (default: current month), grouped by date, with income / expense totals |
| Failure guarantee | No stale or wrong data is shown; the user can retry |

**Main flow**

1. The user opens the Transactions tab (SCR-01).
2. The App loads the transactions of the month being viewed — default current month.
3. The App shows the newest transactions first, grouped by date; at the top are the month's total income and total expense; amounts formatted as `1.000.000 đ` (FR-09, NFR-02, NFR-10).
4. If any recurring occurrence is "Awaiting confirmation", the App shows the bar "Có n khoản chờ xác nhận" (n items awaiting confirmation) (FR-31; see F1.11 flow C).
5. The user taps a transaction → F1.04.

**Branches & exceptions**

- **2a. No network (BA decided 2026-12-20):**
  - 2a1. The App shows MSG-05 with a "Thử lại" (Retry) button, and shows no stale data.
  - 2a2. The user taps "Thử lại" → back to step 2.
- **3a. The account has no transactions at all (BA decided 2026-12-20):**
  - 3a1. The App shows MSG-29 on an empty screen; total income and total expense = 0 đ.
  - 3a2. End.
- **3b. The month being viewed has no transactions but the account has transactions in other months (FR-09; BA decided 2026-12-21, Q-21):**
  - 3b1. The App shows an empty list, total income and total expense = 0 đ, no message (MSG-29 is not used).
  - 3b2. The user can still switch months (where: Q-24) or tap "+" as usual.

**Rules:** BR-06 — network required (also for viewing — BA decided 2026-12-20)

**Diagram:** —

**Traceability**

| Part | FR | AC |
|---|---|---|
| Main flow | FR-09 | US-04 AC-1 |
| Step 4 | FR-31 | US-16 AC-1 |
| Step 5 | FR-12 | US-04 AC-2 |
| 2a | FR-09 (BR-06, SRS error row 22) | US-04 AC-4 |
| 3a | FR-09 | US-04 AC-3 |
| 3b | FR-09 | US-04 AC-5 |

### 3.3 F1.03 — Filter, search transactions

| Item | Content |
|---|---|
| Description | The user filters transactions by month / type / category, or searches by note. |
| Actor | User |
| Trigger | A: tap "Lọc" (Filter) on SCR-01 · B: type a keyword in the search box on SCR-01 |
| Preconditions | On SCR-01 |
| Success outcome | SCR-01 shows only matching transactions, newest first, grouped by date |
| Failure guarantee | The list and the active filter stay unchanged |

**Main flow — A. Filter**

1. The user taps "Lọc" (Filter) on SCR-01.
2. The App opens SCR-05 with the active filter (default: current month, both Income and Expense, all categories).
3. The user chooses month, type, category (one or several categories: Q-25) and taps "Áp dụng" (Apply). Whether there is a "Xoá lọc" (Clear filter) button resetting to defaults: Q-27.
4. The App shows on SCR-01 the transactions matching all conditions; income / expense totals are for the chosen month (FR-10, NFR-02).

**Main flow — B. Search by note**

1. The user types a keyword in the search box on SCR-01.
2. The App searches the notes of transactions in **all months**: partial match, case-insensitive, with or without Vietnamese accents; if a type / category filter is active, those conditions are kept (FR-11; BA decided 2026-12-20).
3. The App shows the results, newest first, grouped by date (NFR-02).

**Branches & exceptions**

- **A2a. The user taps "Đóng" (Close) on SCR-05 without applying:**
  - A2a1. The App keeps the old filter and returns to SCR-01.
- **A4a, B3a. No matching transactions:**
  - The App shows MSG-27 on an empty screen (FR-10, FR-11).
- **A4b, B2a. No network (BA decided 2026-12-20):**
  - The App shows MSG-05 with a "Thử lại" (Retry) button; tapping "Thử lại" → back to A4 / B2.

**Rules:** BR-06 — network required (BA decided 2026-12-20)

**Diagram:** —

**Traceability**

| Part | FR | AC |
|---|---|---|
| A. Filter | FR-10 | US-05 AC-1 |
| B. Search | FR-11 | US-06 AC-1, AC-4 |
| A4a, B3a | FR-10, FR-11 | US-05 AC-2, US-06 AC-2 |
| A4b, B2a | FR-10, FR-11 (BR-06, SRS error row 22) | US-05 AC-3, US-06 AC-3 |

### 3.4 F1.04 — Edit a transaction

| Item | Content |
|---|---|
| Description | The user edits a recorded transaction. |
| Actor | User |
| Trigger | Tap a transaction on SCR-01 |
| Preconditions | The transaction exists |
| Success outcome | The transaction is updated with its edit time; MSG-11 is shown; monthly totals are recalculated |
| Failure guarantee | The transaction stays as before the edit; the data on the form is kept |

**Main flow**

1. The user taps a transaction on SCR-01.
2. The App opens SCR-02 in edit mode, prefilled, with an extra "Xoá giao dịch" (Delete transaction) button (F1.05). Whether a transaction created by a recurring template shows a sub-line about its source: Q-28.
3. The user edits the type, amount, date, category, note or photo (F1.06, F1.07).
4. The user taps "Lưu" (Save).
5. The App checks as in F1.01 step 6, plus the network connection (FR-12, BR-06). The 200 transactions / day limit does not apply because no new transaction is created.
6. The App saves the changes and the edit time.
7. The App shows MSG-11 and opens SCR-01.

**Branches & exceptions**

- **3a. Switch Income ↔ Expense after choosing a category:** as F1.01 step 3a.
- **5a. Invalid data:** as F1.01 steps 6a – 6d (MSG-01, MSG-02, MSG-04, MSG-03); back to step 3.
- **5b. No network:**
  - 5b1. The App shows MSG-05; the transaction is unchanged; the data on the form is kept.
  - 5b2. Back to step 4.
- **6a. The transaction was created by a recurring template:**
  - 6a1. Only that transaction changes; the template and later occurrences stay the same (BR-19).

**Rules:** BR-05, BR-06, BR-08 (as F1.01) · BR-19 — editing a recurring-created transaction does not change the template

**Diagram:** —

**Traceability**

| Part | FR | AC |
|---|---|---|
| Main flow | FR-12 | US-07 AC-1, US-04 AC-2 |
| Step 5 (no 200 limit) | FR-12 | US-07 AC-4 |
| 3a, 5a, 5b | FR-12 (FR-03, FR-04, FR-06, FR-15, FR-16) | US-07 AC-3 |
| 6a | FR-12 | US-07 AC-2 |

### 3.5 F1.05 — Delete a transaction

| Item | Content |
|---|---|
| Description | The user permanently deletes a mistaken transaction, after confirming. |
| Actor | User |
| Trigger | Tap "Xoá giao dịch" (Delete transaction) on SCR-02 in edit mode |
| Preconditions | A transaction is open in edit mode (F1.04 step 2) |
| Success outcome | The transaction is permanently deleted (no trash); MSG-12 is shown; monthly totals are recalculated |
| Failure guarantee | The transaction is intact |

**Main flow**

1. The user taps "Xoá giao dịch" (Delete transaction) on SCR-02.
2. The App shows the MSG-20 dialog with [Cancel] [Delete].
3. The user chooses [Delete].
4. The App checks the network connection and permanently deletes the transaction (FR-13, BR-09).
5. The App shows MSG-12, opens SCR-01, and recalculates monthly totals.

**Branches & exceptions**

- **3a. The user chooses [Cancel]:**
  - 3a1. The App closes the dialog, keeps the transaction; the user stays on SCR-02.
- **4a. No network:**
  - 4a1. The App shows MSG-05, does not delete; the user stays on SCR-02 (BR-06).
- **4b. The transaction was created by a recurring template:**
  - 4b1. Only that transaction is deleted; the template and later occurrences stay the same (BR-19).

**Rules:** BR-06 · BR-09 — permanent delete, always confirm · BR-19

**Diagram:** —

**Traceability**

| Part | FR | AC |
|---|---|---|
| Main flow | FR-13 | US-08 AC-1 |
| 3a | FR-13 | US-08 AC-2 |
| 4a | FR-13 | US-08 AC-4 |
| 4b | FR-13 | US-08 AC-3 |

### 3.6 F1.06 — Attach a receipt photo

| Item | Content |
|---|---|
| Description | The user attaches, replaces or removes 1 receipt photo on a transaction. |
| Actor | User |
| Trigger | Choose to add a photo on SCR-02 (add or edit mode) |
| Preconditions | On SCR-02 |
| Success outcome | The photo is attached to the form; saved with the transaction on "Lưu" (F1.01 step 8, F1.04 step 6) |
| Failure guarantee | The existing photo (if any) is kept |

**Main flow**

1. The user chooses to add a photo on SCR-02.
2. The user picks 1 photo.
3. The App checks that the photo is JPG or PNG and no larger than 5MB (FR-14).
4. The App attaches the photo to the form. The photo is only stored, never sent to the AI service (NFR-07).

**Branches & exceptions**

- **1a. The transaction already has a photo and the user taps "Đổi ảnh" (Change photo) and picks another (BA decided 2026-12-20):**
  - 1a1. As steps 2–3; the new photo replaces the old one at step 4.
- **1b. The user taps "Gỡ ảnh" (Remove photo) (BA decided 2026-12-20):**
  - 1b1. The App removes the photo from the form; after saving, the transaction has no photo.
- **3a. Wrong format or larger than 5MB:**
  - 3a1. The App shows MSG-06, does not attach.
  - 3a2. Back to step 1.

**Rules:** at most 1 photo per transaction (FR-14)

**Diagram:** —

**Traceability**

| Part | FR | AC |
|---|---|---|
| Main flow | FR-14 | US-03 AC-1 |
| 1a, 1b | FR-14 | US-03 AC-2 |
| 3a | FR-14 | US-03 AC-3 |

### 3.7 F1.07 — Choose a category

| Item | Content |
|---|---|
| Description | The user chooses a same-type category for a transaction or recurring template. |
| Actor | User |
| Trigger | Open the category field on SCR-02 or SCR-08 |
| Preconditions | The form already has an Income / Expense type |
| Success outcome | The category field shows the chosen category; the category source is recorded on save (BR-04) |
| Failure guarantee | The category field keeps its previous value |

**Main flow**

1. The user opens the category field on SCR-02 (or SCR-08).
2. The App opens SCR-03: the AI suggestion at the top when the field is empty (F2.01), the **visible** same-type categories (hidden default categories are not listed), and "+ Tạo danh mục mới" (+ Create new category) (FR-17, FR-22).
3. The user picks an existing category.
4. The App closes SCR-03; the field shows the chosen category; category source = "Picked".

**Branches & exceptions**

- **3a. The user keeps the AI suggestion:** see F2.01 step 6; category source = "Kept suggestion".
- **3b. The user chooses "+ Tạo danh mục mới":**
  - 3b1. The App opens SCR-04 → F1.08 flow A.
  - 3b2. After saving, the App returns to the form with the new category selected; category source = "Newly created".
- **\*a. On the form, the user switches Income ↔ Expense after choosing a category:** the App clears the category (FR-16, BR-08).
- **\*b. Tapping "Lưu" with no category chosen:** see F1.01 step 6d (MSG-03).

**Rules:** BR-02 — category mandatory, same type · BR-04 — category source · BR-08 · BR-15 — hidden categories not offered for new items

**Diagram:** —

**Traceability**

| Part | FR | AC |
|---|---|---|
| Main flow | FR-17 | US-02 AC-1, AC-2 |
| 3a | FR-17, FR-33 | US-17 AC-2 |
| 3b | FR-17, FR-18 | US-09 AC-2 |
| \*a | FR-16 | US-02 AC-4 |
| \*b | FR-15 | US-02 AC-3 |

### 3.8 F1.08 — Custom categories

| Item | Content |
|---|---|
| Description | The user creates, edits (name, icon) and deletes their own categories. |
| Actor | User |
| Trigger | A: tap create / tap a custom category on SCR-06, or "+ Tạo danh mục mới" on SCR-03 · B: choose to delete a custom category on SCR-06 |
| Preconditions | — |
| Success outcome | A: the category is saved and shown in its type's list · B: the category is deleted, all transactions / recurring templates using it have been moved to another category |
| Failure guarantee | No category is half-created / half-edited / half-deleted; no transaction loses its category |

**Main flow — A. Create / edit**

1. The user taps create on SCR-06, chooses "+ Tạo danh mục mới" on SCR-03, or taps a custom category on SCR-06.
2. The App opens SCR-04. Create: the type follows the open form (from SCR-03) or is chosen by the user (from SCR-06). Edit: prefilled; **the type cannot be changed** (BA decided 2026-12-20).
3. The user enters a name and picks an icon from the built-in icon set; if none is picked, the generic icon is used (BA decided 2026-12-20).
4. The user taps "Lưu" (Save).
5. The App checks: name 2–30 characters, not a duplicate of a same-type category name (FR-18); on create: the account has fewer than 50 custom categories (FR-19); network available (BR-06).
6. The App saves the category. From SCR-06 → back to SCR-06. From SCR-03 → back to the form with the new category selected. The new name / icon shows on every transaction and template using the category.

Duplicate name check: case-insensitive, leading and trailing spaces ignored, **accent-sensitive** — "Cà phê" duplicates "cà phê ", "Ca phe" does not (BA decided 2026-12-20).

**Main flow — B. Delete**

1. The user chooses to delete a custom category on SCR-06.
2. The App checks whether any transaction or recurring template uses the category.
3. Not used: the App shows the MSG-28 dialog with [Cancel] [Delete].
4. The user chooses [Delete].
5. The App checks the network connection, deletes the category and updates SCR-06 (FR-20).

**Branches & exceptions**

- **A5a. Name shorter than 2 or longer than 30 characters, or duplicate within the type:**
  - A5a1. The App shows MSG-07, does not save.
  - A5a2. Back to step A3.
- **A5b. Create when there are already 50 custom categories:**
  - A5b1. The App shows MSG-08 "Bạn đã đạt giới hạn 50 danh mục", does not create.
  - A5b2. End.
- **A5c. No network:**
  - A5c1. The App shows MSG-05, does not save, keeps the entered data (BR-06).
  - A5c2. Back to step A4.
- **B3a. The category is in use:**
  - B3a1. The App shows MSG-24 with the number of transactions using it and a same-type replacement picker, default "Khác" (Other).
  - B3a2. The user picks the replacement and confirms.
  - B3a3. The App moves all transactions and recurring templates to the chosen category, then deletes the category (BR-16); continue at step B5.
- **B4a. The user chooses [Cancel] on MSG-28 or MSG-24:**
  - B4a1. The App closes the dialog; nothing is deleted or moved.
- **B5a. No network:**
  - B5a1. The App shows MSG-05; the category and transactions are unchanged (BR-06).

**Rules:** BR-06 · BR-16 — deleting a used category must move transactions and templates to another category · BR-17 — 50 custom categories

**Diagram:** —

**Traceability**

| Part | FR | AC |
|---|---|---|
| A. Create / edit | FR-17, FR-18 | US-09 AC-1, AC-2, AC-6 |
| A5a | FR-18 | US-09 AC-3 |
| A5b | FR-19 | US-09 AC-4 |
| A5c | FR-18 | US-09 AC-5 |
| B. Delete (not used) | FR-20 | US-10 AC-1 |
| B3a | FR-20 | US-10 AC-2 |
| B4a | FR-20 | US-10 AC-3 |
| B5a | FR-20 | US-10 AC-4 |

### 3.9 F1.09 — Default categories

| Item | Content |
|---|---|
| Description | Every account gets a set of default categories; the user can rename, change the icon, hide / show them, but not delete them. |
| Actor | App (pre-creates), User |
| Trigger | A: the account is created (Q-01) · B: tap a default category on SCR-06 · C: hide / show a default category on SCR-06 |
| Preconditions | — |
| Success outcome | A: the account has 10 Expense and 5 Income categories · B: the new name / icon shows everywhere · C: a hidden category is no longer offered for new transactions / templates |
| Failure guarantee | The category is unchanged |

**Main flow — A. Pre-create**

1. When the account is created (Q-01), the App creates the default category set for that account (FR-21, DEC-09):
   - Expense (10): Ăn uống (Food & drink), Di chuyển (Transport), Mua sắm (Shopping), Hoá đơn & tiện ích (Bills & utilities), Nhà ở (Housing), Sức khoẻ (Health), Giáo dục (Education), Giải trí (Entertainment), Gia đình & quà tặng (Family & gifts), Khác (Other).
   - Income (5): Lương (Salary), Thưởng (Bonus), Kinh doanh (Business), Được tặng (Gifts received), Khác (Other).

**Main flow — B. Rename / change icon**

1. The user taps a default category on SCR-06.
2. The App opens SCR-04 allowing only name and icon changes; no delete, no type change (BR-15).
3. The user edits and taps "Lưu" (Save).
4. The App checks the name as in F1.08 step A5 (FR-22; BA decided 2026-12-20) and the network connection.
5. The App saves; the new name / icon shows on SCR-06 and on every transaction and template using it.

**Main flow — C. Hide / show**

1. The user hides (or shows again) a default category on SCR-06.
2. The App checks the network connection and saves the visibility.
3. A hidden category is not shown on SCR-03 when choosing for a new transaction / template; it still shows on existing transactions and templates; templates using it still record / remind normally (FR-22; SRS error row 21).

**Branches & exceptions**

- **B4a. Invalid name:** as F1.08 step A5a (MSG-07).
- **B4b, C2a. No network:** the App shows MSG-05; the category is unchanged (BR-06).
- **\*a. The user tries to delete a default category:** there is no delete option (BR-15).

**Rules:** BR-06 · BR-15 — default categories can only be renamed / re-iconed / hidden, not deleted

**Diagram:** —

**Traceability**

| Part | FR | AC |
|---|---|---|
| A. Pre-create | FR-21 | US-02 AC-1 |
| B. Rename / change icon | FR-22 | US-11 AC-1 |
| C. Hide / show | FR-22 | US-11 AC-2 |
| B4a | FR-22 | US-11 AC-4 |
| B4b, C2a | FR-22 | US-11 AC-5 |
| \*a | FR-22 | US-11 AC-3 |

### 3.10 F1.10 — Recurring transactions (create / edit / delete template)

| Item | Content |
|---|---|
| Description | The user declares a repeating item once (recurring template), edits or deletes the template. |
| Actor | User |
| Trigger | A: tap "Tạo mới" (Create new) on SCR-07 · B: tap a template on SCR-07 · C: tap "Xoá mẫu" (Delete template) on SCR-08 |
| Preconditions | — |
| Success outcome | A: the template is saved with a next due date · B: the template / occurrence is updated according to the BR-13 choice · C: the template is deleted, recorded transactions remain |
| Failure guarantee | The template and recorded occurrences are unchanged |

**Main flow — A. Create template**

1. The user taps "Tạo mới" on SCR-07.
2. The App checks that the account has fewer than 20 templates (FR-24) and opens SCR-08: type = Expense, start date = today, mode = Confirm reminder (FR-23, DEC-05).
3. The user enters type, amount, category (F1.07 / F2.01), note, cycle, start date and mode Automatic / Confirm reminder.
4. The user taps "Lưu" (Save).
5. The App checks amount and category as in F1.01 step 6 — no future-date check — and the network connection.
6. The App saves the template and calculates the first due date: the start date if it is today or in the future; if the start date is in the past, the next period after today (a period falling exactly on today does not count; BA decided 2026-12-21), with no back-filling of past periods (FR-23; BA decided 2026-12-20). Template starting today but created after 8:00: today's occurrence is handled as soon as it is saved — see F1.11 branches A1b, B1b (BA decided 2026-12-21, Q-22).
7. The App shows MSG-13 and opens SCR-07; the new template shows its next due date.

The cycle is only **every 1** day / week / month / year; there is no end date — the template runs until deleted. Weekly: repeats on the weekday of the start date. Monthly: repeats on the same day of the month (days 29–31 that don't exist → last day of the month — FR-25). Yearly: same day and month (29/02 in a non-leap year → 28/02). Templates have no photo (BA decided 2026-12-20).

**Main flow — B. Edit template**

1. The user taps a template on SCR-07.
2. The App opens SCR-08 in edit mode, prefilled, with a "Xoá mẫu" button.
3. The user edits and taps "Lưu".
4. The App checks as in step A5.
5. The App asks "This occurrence only / This and following occurrences" (FR-26, BR-13).
6. The user chooses "This and following occurrences"; the App updates the template; this occurrence and all later ones use the new details.
7. The App opens SCR-07.

"This occurrence" = the nearest due occurrence not yet recorded; if an occurrence is "Awaiting confirmation", it is that one (FR-26). Recorded occurrences and created transactions never change (BR-13).

**Main flow — C. Delete template**

1. The user taps "Xoá mẫu" on SCR-08.
2. The App shows the MSG-26 dialog with [Cancel] [Delete].
3. The user chooses [Delete].
4. The App checks the network connection and deletes the template; recorded transactions are kept; an occurrence "Awaiting confirmation" moves to "Cancelled" and disappears from SCR-09; no further occurrences (FR-27, BR-18; "Cancelled" state: BA decided 2026-12-20).
5. The App opens SCR-07.

**Branches & exceptions**

- **A2a. There are already 20 templates:**
  - A2a1. The App shows MSG-08 "Bạn đã đạt giới hạn 20 giao dịch định kỳ", does not open SCR-08; the user stays on SCR-07.
- **A5a, B4a. Invalid data:** the App shows MSG-01 / MSG-02 / MSG-03 as F1.01 steps 6a, 6b, 6d; does not save; back to step A3 / B3.
- **A5b, B4b. No network:** the App shows MSG-05, does not save, keeps the form data (BR-06); back to step A4 / B3.
- **B5a. The change includes the cycle, mode or start date (FR-26, BR-13; BA decided 2026-12-21, Q-20):**
  - B5a1. The App does not ask "This occurrence only / This and following occurrences"; it updates the template, and all changes (including amount or category edited at the same time) apply to occurrences not yet due.
  - B5a2. An occurrence "Awaiting confirmation" (if any) keeps its due date and details and still awaits the user — even when switching to Automatic.
  - B5a3. The App recalculates the next due occurrence from the start date with the new cycle: the start date if in the future, otherwise the next period after today; no back-fill; if it falls on the date of a recorded / pending occurrence, take the following period.
  - B5a4. Continue at step B7.
- **B6a. The user chooses "This occurrence only":**
  - B6a1. The App stores the new details as this occurrence's own details; the template and later occurrences stay the same.
  - B6a2. Continue at step B7.
- **C3a. The user chooses [Cancel]:**
  - C3a1. The App closes the dialog; the template is unchanged; the user stays on SCR-08.
- **C4a. No network:**
  - C4a1. The App shows MSG-05, does not delete (BR-06).

**Rules:** BR-06 · BR-10 — cycle, mode · BR-12 — days 29–31 · BR-13 — edit this occurrence only / following, never recorded occurrences · BR-17 — 20 templates · BR-18 — deleting a template keeps recorded transactions, cancels the pending occurrence

> Diagram: [expense-tracking-state.en.html](../diagrams/expense-tracking-state.en.html) — section 1

**Traceability**

| Part | FR | AC |
|---|---|---|
| A. Create template | FR-23 | US-12 AC-1, AC-2, AC-5 |
| A2a | FR-24 | US-12 AC-3 |
| A5a, A5b | FR-23 | US-12 AC-2, AC-4 |
| B. Edit template ("This and following occurrences") | FR-26 | US-13 AC-2, AC-3 |
| B6a | FR-26 | US-13 AC-1 |
| B4b | FR-26 | US-13 AC-4 |
| B5a | FR-26 | US-13 AC-5, AC-6 |
| C. Delete template | FR-27 | US-14 AC-1 |
| C3a | FR-27 | US-14 AC-2 |
| C4a | FR-27 | US-14 AC-3 |

### 3.11 F1.11 — Record / remind recurring transactions

| Item | Content |
|---|---|
| Description | On the due date, the system records automatically (Automatic mode) or reminds the user to confirm (Confirm reminder mode). |
| Actor | System (scheduler), Push notification service, User |
| Trigger | A, B: 8:00 a.m. on the due date (or when a template starting today is saved after 8:00 — A1b, B1b) · C: the user taps the MSG-22 notification or the bar "Có n khoản chờ xác nhận" |
| Preconditions | A recurring template has an occurrence due today |
| Success outcome | A: the transaction is recorded, occurrence "Recorded", MSG-23 sent · B: occurrence "Awaiting confirmation", MSG-22 sent · C: occurrence "Recorded" (with a transaction) or "Skipped" |
| Failure guarantee | No occurrence is lost: Automatic still records on the due date; Confirm reminder stays "Awaiting confirmation" |

`{tên}` ({name}) in MSG-22 / MSG-23 is the template's note (or the occurrence's, if edited "This occurrence only"); if the note is empty, the category name (BA decided 2026-12-20). Due dates are calculated per F1.10 (FR-25, BR-12).

**Main flow — A. Automatic mode**

1. At 8:00 on the due date, the System (scheduler) picks the occurrences due today of Automatic templates.
2. The System creates a transaction from the occurrence's details (its own details if any, otherwise the template's), date = due date; this transaction does not count toward the 200 / day limit (FR-28, FR-08).
3. The System moves the occurrence to "Recorded" and calculates the next due occurrence.
4. The Push notification service sends MSG-23 to the user's phone, between 8:00 and 8:15 (FR-28, BR-11, NFR-05).
5. The user taps the notification; the App opens SCR-01 showing the transaction just recorded.

**Main flow — B. Confirm reminder mode**

1. At 8:00 on the due date, the System (scheduler) picks the occurrences due today of Confirm reminder templates.
2. The System moves the occurrence to "Awaiting confirmation" and calculates the next due occurrence (FR-29).
3. The Push notification service sends MSG-22 with [Skip] [Record], between 8:00 and 8:15 (BR-11, NFR-05).
4. The App shows the bar "Có n khoản chờ xác nhận" on SCR-01 (FR-31).
5. The user taps the notification or the bar; the App opens SCR-09 → flow C.

**Main flow — C. Handle pending occurrences**

1. The App shows on SCR-09 the occurrences "Awaiting confirmation": name, amount, due date, [Record] [Skip], and a way to edit before recording (C2b).
2. The user taps [Record] on SCR-09 (or on the MSG-22 notification).
3. The App checks the network connection, then creates a transaction from the occurrence's details, date = due date, even when recorded late; it does not count toward the 200 / day limit (FR-30, BR-14).
4. The App moves the occurrence to "Recorded"; the row disappears from SCR-09 and the bar on SCR-01 counts down.

**Branches & exceptions**

- **A1a, B1a. At 8:00 the user's phone is off or offline:** the System still records (A) / still moves to "Awaiting confirmation" (B); the user sees the result when opening the app (SRS error row 12).
- **A1b, B1b. The template's start date is today but it is created after 8:00 (FR-23, FR-28, FR-29; BA decided 2026-12-21, Q-22):**
  - A1b1. Automatic mode: as soon as the template is saved, the App records today's occurrence as in steps A2–A3; MSG-23 is not sent (the user has already seen MSG-13).
  - B1b1. Confirm reminder mode: as soon as the template is saved, the App moves today's occurrence to "Awaiting confirmation" as in step B2, shown in SCR-09 and the bar on SCR-01; MSG-22 is not sent.
  - A1b2, B1b2. Later occurrences run at 8:00 as in the main flow.
- **A2a. The template uses a default category that has been hidden:** still records with that category (error row 21).
- **A2b. The user has already created 200 transactions today:** still records (error row 20).
- **A4a, B3a. The Push notification service fails:** no notification is sent; the transaction / pending occurrence still exists, and the user sees it when opening the app (error row 13).
- **C2a. The user taps [Skip]:**
  - C2a1. The App creates no transaction and moves the occurrence to "Skipped"; the row disappears from SCR-09.
- **C2b. The user chooses to edit before recording (BA decided 2026-12-20):**
  - C2b1. The App opens SCR-02 prefilled with the occurrence's details; date = due date, not editable (BR-14).
  - C2b2. The user edits type, amount, category or note and taps "Lưu" (Save).
  - C2b3. The App checks as in F1.01 step 6 (no 200 / day limit) and the network connection.
  - C2b4. Continue at step C3 with the edited details; then back to SCR-09.
- **C2c. The user does not handle it:** the occurrence stays "Awaiting confirmation" indefinitely, even after the next due date arrives; it is never auto-cancelled (FR-31, BR-14).
- **C2d. The user chooses [Record] with a hidden category or after 200 transactions today:** the transaction is still created (error rows 20, 21).
- **C3a. No network (BA decided 2026-12-20):**
  - C3a1. The App shows MSG-05; the occurrence stays "Awaiting confirmation"; no transaction is created (BR-06).
- **\*a. The template is deleted while an occurrence is pending:** see F1.10 step C4 (occurrence → "Cancelled").

**Rules:** BR-06 · BR-11 — 8:00 via push notification · BR-12 · BR-14 — pending occurrences never auto-cancel, late recording still uses the due date · BR-17 — recurring-recorded transactions don't count toward the 200 limit · BR-18

> Diagram: [expense-tracking-activity.en.html](../diagrams/expense-tracking-activity.en.html) — section 2

> Diagram: [expense-tracking-activity.en.html](../diagrams/expense-tracking-activity.en.html) — section 3

> Diagram: [expense-tracking-state.en.html](../diagrams/expense-tracking-state.en.html) — section 1

**Traceability**

| Part | FR | AC |
|---|---|---|
| A. Automatic | FR-28 | US-15 AC-1, AC-2 |
| Due days 29–31 | FR-25 | US-15 AC-3, US-16 AC-5 |
| A1a, A4a | FR-28 | US-15 AC-4 |
| A1b, B1b | FR-23, FR-28, FR-29 | US-12 AC-6 |
| A2a | FR-22, FR-28 | US-15 AC-6 |
| A2b | FR-28 | US-15 AC-5 |
| B. Confirm reminder | FR-29 | US-16 AC-1 |
| B1a, B3a | FR-29, FR-31 | US-16 AC-6 |
| C. Record | FR-30 | US-16 AC-2 |
| C2a | FR-30 | US-16 AC-3 |
| C2b | FR-44 | US-16 AC-10, AC-11 |
| C2c | FR-31 | US-16 AC-4 |
| C2d | FR-30 | US-16 AC-7, AC-8 |
| C3a | FR-30 | US-16 AC-9 |

### 3.12 F2.01 — Category suggestion *(AI Categorization module)*

| Item | Content |
|---|---|
| Description | When the category field is empty, the app asks the AI service and shows 1 suggested category at the top of the list. |
| Actor | User, App, AI service |
| Trigger | The user opens an empty category field on SCR-02 or SCR-08 |
| Preconditions | The form already has an Income / Expense type |
| Success outcome | 1 valid suggested category shows at the top of SCR-03 within ≤ 3 seconds; on save, the category source reflects the user's choice |
| Failure guarantee | The user can still choose a category and save normally |

**Main flow**

1. The user opens the empty category field (even with no note yet).
2. The App sends the AI service the transaction's type, amount and note — never the photo, name, email or phone number (FR-33, NFR-07).
3. The App opens SCR-03 with the category list (F1.07 step 2) and waits for the suggestion for at most 3 seconds (BR-03).
4. The AI service returns 1 category.
5. The App checks that the category is visible and of the same type as the form (BA decided 2026-12-20), then shows it at the top of the list, marked as the suggestion.
6. The user keeps the suggestion; the App closes SCR-03; the field shows the suggested category; category source = "Kept suggestion" (BR-04).

**Branches & exceptions**

- **1a. The category field already has a category:**
  - 1a1. The App does not ask the AI service; SCR-03 shows only the category list (BR-03). Continue at F1.07 step 3.
- **4a. The AI service does not answer within 3 seconds or returns an error:**
  - 4a1. The App shows the list with MSG-21; a late answer is ignored (FR-34).
  - 4a2. The user picks manually → F1.07 step 3; saving still works normally.
- **5a. The suggested category is invalid (hidden, other type, or not in the account's category set) (BA decided 2026-12-20):**
  - 5a1. As 4a.
- **6a. The user picks another existing category:** category source = "Picked" (F1.07 steps 3–4).
- **6b. The user creates a new category:** category source = "Newly created" (F1.07 step 3b).

**Rules:** BR-03 — suggest when the field is empty, 1 suggestion, wait at most 3 seconds · BR-04 — category source

> Diagram: [expense-tracking-sequence.en.html](../diagrams/expense-tracking-sequence.en.html) — section 1

**Traceability**

| Part | FR | AC |
|---|---|---|
| Main flow | FR-33 | US-17 AC-1, AC-2 |
| 1a | FR-33 | US-17 AC-3 |
| 4a | FR-34 | US-17 AC-4 |
| 5a | FR-33, FR-34 | US-17 AC-4 |
| 6a, 6b | FR-33 | US-17 AC-2 |

## 4. Data

Details the information groups of the [ERD](../../_product/diagrams/pfa-erd.en.md). The Account group waits for Q-01.

### 4.1 Transaction

| Field | Meaning | Required | Limits / format | Default | Source |
|---|---|---|---|---|---|
| Type | Income or Expense | Yes | Income / Expense | Expense | FR-01, BR-02 |
| Amount | Value of the income / expense | Yes | Whole number, 1,000 – 10,000,000,000 VND; shown as `1.000.000 đ` | — | FR-03, NFR-10 |
| Date | Date it happened | Yes | Not in the future; recurring-recorded = due date | Today | FR-04, BR-05, BR-14 |
| Category | Classification | Yes | Same type as the transaction; only visible categories offered for new choices | — | BR-02, FR-22 |
| Note | Extra description | No | Up to 200 characters | Empty | FR-02 |
| Receipt photo | Proof image | No | At most 1 photo, JPG / PNG, ≤ 5MB; replaceable, removable; never sent to the AI service | None | FR-14, NFR-07 |
| Category source | How the category was chosen | Set by App | Kept suggestion / Picked / Newly created | — | BR-04 |
| From recurring occurrence | The recurring occurrence that created the transaction | Set by App | Empty if entered manually | Empty | BR-19, ERD |
| Created at | When the transaction was created | Set by App | Used to count the 200 transactions / day limit | — | FR-08, BR-17 |
| Last edited at | When it was last edited | Set by App | — | Empty | Discovery section 7 |

### 4.2 Category

| Field | Meaning | Required | Limits / format | Default | Source |
|---|---|---|---|---|---|
| Name | Display name | Yes | 2–30 characters; unique within the type (case-insensitive, leading / trailing spaces ignored, accent-sensitive) | Default set: per F1.09 | FR-18, FR-22; BA decided 2026-12-20 |
| Icon | Identifying image | Yes | Picked from the built-in icon set; no uploads | Generic icon | FR-18, FR-22; BA decided 2026-12-20 |
| Type | Income or Expense | Yes | Income / Expense; chosen only at creation, cannot be changed later | Follows the open form | BR-02; BA decided 2026-12-20 |
| Kind | Default or custom | Set by App | Default / Custom; at most 50 custom categories per account | — | BR-15, BR-17 |
| Visibility | Offered when choosing for new transactions | Set by App | Visible / Hidden; only default categories can be hidden | Visible | FR-22, BR-15 |

### 4.3 Recurring template

| Field | Meaning | Required | Limits / format | Default | Source |
|---|---|---|---|---|---|
| Type | Income or Expense | Yes | As transaction | Expense | FR-23 |
| Amount | Value per period | Yes | As transaction | — | FR-23 |
| Category | Classification | Yes | As transaction | — | FR-23, BR-02 |
| Note | Description; used as `{tên}` in MSG-22 / MSG-23 | No | Up to 200 characters | Empty | FR-23; BA decided 2026-12-20 |
| Cycle | How often it repeats | Yes | Every 1 day / week / month / year | — | BR-10; BA decided 2026-12-20 |
| Start date | Anchor for the periods | Yes | May be in the future; in the past → starts from the next period after today, no back-filling | Today | FR-23 |
| Mode | Auto-record or confirm reminder | Yes | Automatic / Confirm reminder | Confirm reminder | BR-10, DEC-05 |
| Next due date | When it next records / reminds | Calculated by App | Per cycle; days 29–31 that don't exist → last day of the month; 29/02 in a non-leap year → 28/02 | — | FR-25, BR-12 |

Templates have no photo and no end date; at most 20 templates per account (BR-17).

### 4.4 Recurring occurrence

| Field | Meaning | Required | Limits / format | Default | Source |
|---|---|---|---|---|---|
| Due date | Date this occurrence is due | Set by App | Per template (section 4.3) | — | FR-25, BR-12 |
| State | Where this occurrence stands | Set by App | Not yet due / Awaiting confirmation / Recorded / Skipped / Cancelled | Not yet due | BR-14, BR-18; "Cancelled": BA decided 2026-12-20 |
| Own details | Type, amount, category, note differing from the template | No | Only when the template was edited with "This occurrence only" | Per template | FR-26 |
| Recorded transaction | The transaction created from this occurrence | Set by App | Only when "Recorded" | Empty | FR-28, FR-30 |

| From state | To | When |
|---|---|---|
| Not yet due | Recorded | 8:00 on the due date, Automatic mode (F1.11 A); or when a template starting today is saved after 8:00 (A1b) |
| Not yet due | Awaiting confirmation | 8:00 on the due date, Confirm reminder mode (F1.11 B); or when a template starting today is saved after 8:00 (B1b) |
| Awaiting confirmation | Recorded | User [Record] or edit then record (F1.11 C, C2b) |
| Awaiting confirmation | Skipped | User [Skip] (F1.11 C2a) |
| Awaiting confirmation | Cancelled | Template deleted (F1.10 C4) |

## 5. Messages

| Code | Displayed text (verbatim SRS) | English translation | How shown | Function · step |
|---|---|---|---|---|
| MSG-01 | "Vui lòng nhập số tiền" | "Please enter the amount" | At the amount field | F1.01 6a · F1.04 5a · F1.10 A5a · F1.11 C2b3 |
| MSG-02 | "Số tiền phải từ 1.000 đến 10.000.000.000 đ" | "Amount must be between 1,000 and 10,000,000,000 VND" | At the amount field | F1.01 6b · F1.04 5a · F1.10 A5a · F1.11 C2b3 |
| MSG-03 | "Vui lòng chọn danh mục" | "Please choose a category" | Right under the category field (pattern P-06) | F1.01 6d · F1.04 5a · F1.07 \*b · F1.10 A5a |
| MSG-04 | "Không thể chọn ngày trong tương lai" | "You can't choose a future date" | Right under the date field (pattern P-06) | F1.01 6c · F1.04 5a |
| MSG-05 | "Không có kết nối mạng. Vui lòng thử lại" | "No internet connection. Please try again" | On the open screen; on SCR-01 with a "Thử lại" (Retry) button | F1.01 7b · F1.02 2a · F1.03 A4b, B2a · F1.04 5b · F1.05 4a · F1.08 A5c, B5a · F1.09 B4b, C2a · F1.10 A5b, B4b, C4a · F1.11 C3a |
| MSG-06 | "Ảnh phải là JPG/PNG và không quá 5MB" | "Photo must be JPG/PNG and no larger than 5MB" | Right under the photo field, old photo kept (pattern P-06) | F1.06 3a |
| MSG-07 | "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" | "Category name must be 2–30 characters and not already exist" | At the name field on SCR-04 | F1.08 A5a · F1.09 B4a |
| MSG-08 | "Bạn đã đạt giới hạn {số} {loại}" | "You have reached the limit of {number} {type}" | On the open screen | F1.01 7a (200 transactions) · F1.08 A5b (50 categories) · F1.10 A2a (20 recurring transactions) |
| MSG-10 | "Đã lưu giao dịch thành công" + [Về danh sách] [Thêm khoản khác] | "Transaction saved" + [Back to list] [Add another] | Dialog with 2 buttons | F1.01 9 |
| MSG-11 | "Đã cập nhật giao dịch" | "Transaction updated" | Short notice at the bottom, auto-hides (pattern P-07) | F1.04 7 |
| MSG-12 | "Đã xoá giao dịch" | "Transaction deleted" | Short notice at the bottom, auto-hides (pattern P-07) | F1.05 5 |
| MSG-13 | "Đã tạo giao dịch định kỳ" | "Recurring transaction created" | Short notice at the bottom, auto-hides (pattern P-07) | F1.10 A7 |
| MSG-20 | "Xoá giao dịch này? Bạn không thể khôi phục lại" [Huỷ] [Xoá] | "Delete this transaction? You can't restore it" [Cancel] [Delete] | Confirmation dialog | F1.05 2 |
| MSG-21 | "Chưa có gợi ý, vui lòng chọn danh mục" | "No suggestion yet, please choose a category" | Line on SCR-03 | F2.01 4a, 5a |
| MSG-22 | "Hôm nay có khoản {tên} {số tiền} đ. Xác nhận ghi?" [Bỏ qua] [Ghi nhận] | "Today you have {name} {amount} VND. Record it?" [Skip] [Record] | Push notification | F1.11 B3 |
| MSG-23 | "Đã tự ghi {tên} {số tiền} đ" | "Automatically recorded {name} {amount} VND" | Push notification | F1.11 A4 |
| MSG-24 | "Danh mục có {n} giao dịch. Chuyển sang danh mục:" [chọn, mặc định "Khác"] | "This category has {n} transactions. Move them to:" [pick, default "Other"] | Confirmation dialog | F1.08 B3a |
| MSG-26 | "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" [Huỷ] [Xoá] | "Delete this recurring transaction? Recorded entries will be kept" [Cancel] [Delete] | Confirmation dialog | F1.10 C2 |
| MSG-27 | "Không tìm thấy giao dịch phù hợp" | "No matching transactions found" | Empty screen | F1.03 A4a, B3a |
| MSG-28 | "Xoá danh mục này?" [Huỷ] [Xoá] | "Delete this category?" [Cancel] [Delete] | Confirmation dialog | F1.08 B3 |
| MSG-29 | "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên" | "No transactions yet. Tap + to record your first one" | Empty screen | F1.02 3a |

MSG-09 belongs to AI Chatbot; MSG-25 waits for Q-01 — not used in this FRD.

## 6. Traceability matrix

| FR | Function · part | US · AC | SCR | Notes |
|---|---|---|---|---|
| FR-01 | F1.01 main flow, \*a | US-01 AC-1, AC-8 | SCR-01, SCR-02 | |
| FR-02 | F1.01 steps 2–3 | US-01 AC-1 | SCR-02 | |
| FR-03 | F1.01 6a, 6b · F1.04 5a · F1.10 A5a | US-01 AC-3, US-07 AC-3, US-12 AC-2 | SCR-02, SCR-08 | |
| FR-04 | F1.01 6c · F1.04 5a | US-01 AC-4, US-07 AC-3 | SCR-02 | |
| FR-05 | F1.01 steps 8–10, 9a | US-01 AC-2 | SCR-02, SCR-01 | |
| FR-06 | F1.01 7b · F1.04 5b | US-01 AC-5, US-07 AC-3 | SCR-02 | |
| FR-07 | F1.01 5a | US-01 AC-6 | SCR-02 | |
| FR-08 | F1.01 7a · F1.11 A2, A2b, C3 | US-01 AC-7, US-15 AC-5, US-16 AC-7 | SCR-02 | |
| FR-09 | F1.02 | US-04 AC-1, AC-3 → AC-5 | SCR-01 | |
| FR-10 | F1.03 A | US-05 AC-1 → AC-3 | SCR-01, SCR-05 | |
| FR-11 | F1.03 B | US-06 AC-1 → AC-4 | SCR-01 | |
| FR-12 | F1.04 · F1.02 step 5 | US-07 AC-1 → AC-3, US-04 AC-2 | SCR-01, SCR-02, SCR-03 | |
| FR-13 | F1.05 | US-08 AC-1 → AC-4 | SCR-02, SCR-01 | |
| FR-14 | F1.06 | US-03 AC-1 → AC-3 | SCR-02 | |
| FR-15 | F1.01 6d · F1.07 \*b | US-02 AC-3 | SCR-02 | |
| FR-16 | F1.01 3a · F1.07 \*a | US-02 AC-4 | SCR-02 | |
| FR-17 | F1.07 · F1.08 A | US-02 AC-1, AC-2, US-09 AC-2 | SCR-03, SCR-04 | |
| FR-18 | F1.08 A, A5a, A5c | US-09 AC-1 → AC-3, AC-5, AC-6 | SCR-04, SCR-06 | |
| FR-19 | F1.08 A5b | US-09 AC-4 | SCR-04 | |
| FR-20 | F1.08 B | US-10 AC-1 → AC-4 | SCR-06 | |
| FR-21 | F1.09 A | US-02 AC-1 | SCR-03 | |
| FR-22 | F1.09 B, C · F1.07 step 2 · F1.11 A2a | US-11 AC-1 → AC-5, US-15 AC-6, US-16 AC-8 | SCR-04, SCR-06, SCR-03 | |
| FR-23 | F1.10 A · F1.11 A1b, B1b | US-12 AC-1, AC-2, AC-4 → AC-6 | SCR-07, SCR-08 | |
| FR-24 | F1.10 A2a | US-12 AC-3 | SCR-07 | |
| FR-25 | F1.10 A6 · F1.11 | US-15 AC-3, US-16 AC-5 | — | |
| FR-26 | F1.10 B, B5a | US-13 AC-1 → AC-6 | SCR-07, SCR-08 | |
| FR-27 | F1.10 C | US-14 AC-1 → AC-3 | SCR-08, SCR-07 | |
| FR-28 | F1.11 A, A1b | US-15 AC-1 → AC-6, US-12 AC-6 | SCR-01 | |
| FR-29 | F1.11 B, B1b | US-16 AC-1, AC-6, US-12 AC-6 | SCR-01, SCR-09 | |
| FR-30 | F1.11 C | US-16 AC-2, AC-3, AC-7 → AC-9 | SCR-09 | |
| FR-31 | F1.11 C2c · F1.02 step 4 | US-16 AC-4 | SCR-01, SCR-09 | |
| FR-32 | — | — | — | `[detail later]` — waits for Q-16 |
| FR-33 | F2.01 | US-17 AC-1 → AC-3 | SCR-03 | |
| FR-34 | F2.01 4a | US-17 AC-4 | SCR-03 | |
| FR-35 | — | — | — | F2.02 `[detail later]` |
| FR-44 | F1.11 C2b | US-16 AC-10, AC-11 | SCR-09, SCR-02 | |

Every SCR of the user flow (SCR-01 → SCR-09) appears in ≥ 1 step. SRS section 3.1 error row 14 (MSG-25) has no branch — waits for Q-01.

## 7. Open questions

| Code | Question | Affected function | Who answers |
|---|---|---|---|
| Q-01 | Which module owns sign-in / sign-up / the 1-device rule? | F1.09 A (create the category set when the account is created); error row 14 | BA / PO |
| Q-16 | What counts as a "repeating expense" for suggesting a recurring transaction? | F1.12 (not specified) | BA / PO |
| Q-24 | Change the viewed month only in the Filter, or add ‹ › buttons on SCR-01? (from wireframe Flow 2) | F1.02 step 3b2, F1.03 A | BA |
| Q-25 | Filter by one or several categories? Does the category list follow the Income / Expense type? (from wireframe Flow 2) | F1.03 step A3 — blocking | BA / PO |
| Q-27 | Does the filter have a "Xoá lọc" (Clear filter) button resetting to defaults? (from wireframe Flow 2) | F1.03 step A3 — blocking | BA / PO |
| Q-28 | Does a transaction created by a recurring template show a sub-line when opened for editing? (from wireframe Flow 3) | F1.04 step 2 — not blocking | BA |

Closed (BA decided 2026-12-21): Q-20 — see F1.10 step B5a · Q-21 — F1.02 step 3b · Q-22 — F1.11 branches A1b, B1b.

**Updates needed in other documents** (decided by the BA while writing the FRD 2026-12-20; to be applied when running the matching skill):

| # | Content | Updated | Still to update | Function |
|---|---|---|---|---|
| 1 | No network when opening the list / filtering / searching → MSG-05 with "Thử lại" (Retry), no stale data shown | SRS BR-06, error row 22; US-04 AC-4, US-05 AC-3, US-06 AC-3 | — | F1.02, F1.03 |
| 2 | Note search covers all months, keeping the active type / category filter | SRS FR-11; US-06 AC-4 | — | F1.03 |
| 3 | A category's type is chosen only at creation; duplicate name check is case-insensitive, ignores leading / trailing spaces, accent-sensitive; icons come from the built-in set, default generic icon | SRS FR-18; US-09 AC-1, AC-3, AC-6 | — | F1.08, F1.09 |
| 4 | The AI suggestion must be a visible, same-type category; invalid → handled as an error (MSG-21) | SRS FR-33, FR-34, error row 9; US-17 AC-1, AC-4 | — | F2.01 |
| 5 | Recurring occurrence gets a "Cancelled" state (BR-18) | ERD, SRS sections 1.4, 5, BR-18, FR-27 | — | F1.10, F1.11 |
| 6 | `{tên}` in MSG-22 / MSG-23 = template note, else category name | SRS section 7 | — | F1.11 |
| 7 | SCR-09 offers editing the details before recording (date stays = due date) | SRS FR-44; user flow rows 54, 55; US-16 AC-10, AC-11 | — | F1.11 |
| 8 | Cycle is only "every 1" day / week / month / year, no end date; weekly by weekday, monthly by day of the start date; templates have no photo | SRS FR-23, BR-10, section 5; ERD; US-12 AC-1, AC-5 | — | F1.10 |
| 9 | Q-20: changing the cycle, mode or start date does not ask and applies to occurrences not yet due; the pending occurrence stays; the next one is recalculated (BA decided 2026-12-21) | SRS FR-26, BR-13; US-13 AC-5, AC-6 | — | F1.10 |
| 10 | Q-21: empty viewed month → empty list, 0 đ, no message. Q-22: template starting today, created after 8:00 → today's occurrence handled as soon as it is saved, no push notification (BA decided 2026-12-21) | SRS FR-09, FR-23, FR-28, FR-29; US-04 AC-5, US-12 AC-6; state diagram, F1.11 swimlane | — | F1.02, F1.10, F1.11 |
| 11 | Editing a transaction is not subject to the 200 transactions / day limit (F1.04 step 5) | US-07 AC-4; TC-044 | User flow Flow 3 step 4a and transition table row 13: drop MSG-08; row 18 rename "Xoá" → "Xoá giao dịch" (`/diagram-userflow`). Test case matrix row 69: point to US-07 AC-4 (`/test-cases`) | F1.04, F1.05 |
