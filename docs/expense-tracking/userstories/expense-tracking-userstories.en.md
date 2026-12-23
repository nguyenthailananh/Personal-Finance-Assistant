---
type: userstories
feature: expense-tracking
status: draft
updated: 2026-12-23
sources:
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
  - docs/expense-tracking/wireframes/expense-tracking-wireframes.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_product/feature-list.md
  - docs/expense-tracking/frd/expense-tracking-frd.md
lang: en
source: expense-tracking-userstories.md
---

# Expense Tracking — User Stories

Backlog draft: enough for the development team to read and estimate; needs refinement before being picked up.

ACs point to screen codes `SCR-xx` from the [user flow](../diagrams/expense-tracking-userflow.en.md). For the layout and button names of SCR-01, SCR-05 see [wireframe Flow 2](../wireframes/expense-tracking-flow-2.en.md); SCR-02, SCR-03 see [wireframe Flow 3](../wireframes/expense-tracking-flow-3.en.md) — index: [expense-tracking-wireframes.en.md](../wireframes/expense-tracking-wireframes.en.md).

## 1. Summary table

| Code | Story title | FR | SCR | Priority | Flow | Ready |
|---|---|---|---|---|---|---|
| US-01 | Record an income / expense | FR-01 → FR-08 | SCR-01, SCR-02 | Must | Flow 1 | Yes |
| US-02 | Choose a category for a transaction | FR-15, FR-16, FR-17, FR-21 | SCR-02, SCR-03 | Must | Flow 1 | Yes |
| US-03 | Attach a receipt photo | FR-14 | SCR-02 | Could | Flow 1 | Yes |
| US-17 | Get an AI category suggestion | FR-33, FR-34 | SCR-03 | Must | Flow 1 | Yes |
| US-04 | View transactions by month | FR-09 | SCR-01 | Must | Flow 2 | Yes |
| US-05 | Filter transactions | FR-10 | SCR-01, SCR-05 | Should | Flow 2 | No — Q-25, Q-27 |
| US-06 | Search transactions by note | FR-11 | SCR-01 | Should | Flow 2 | Yes |
| US-07 | Edit a transaction | FR-12 | SCR-01, SCR-02, SCR-03 | Must | Flow 3 | Yes |
| US-08 | Delete a transaction | FR-13 | SCR-02 | Must | Flow 3 | Yes |
| US-09 | Create / edit a custom category | FR-17, FR-18, FR-19 | SCR-03, SCR-04, SCR-06 | Should | Flow 4 | Yes |
| US-10 | Delete a custom category | FR-20 | SCR-06 | Should | Flow 4 | Yes |
| US-11 | Customise default categories | FR-22 | SCR-06, SCR-04 | Should | Flow 4 | Yes |
| US-12 | Create a recurring transaction | FR-23, FR-24, FR-28, FR-29 | SCR-07, SCR-08, SCR-03 | Should | Flow 5 | Yes |
| US-13 | Edit a recurring transaction | FR-26 | SCR-07, SCR-08 | Should | Flow 5 | Yes |
| US-14 | Delete a recurring template | FR-27 | SCR-08 | Should | Flow 5 | Yes |
| US-15 | Have recurring items recorded automatically | FR-25, FR-28 | SCR-01 | Should | Flow 6 | Yes |
| US-16 | Get reminded and confirm recurring items | FR-25, FR-29, FR-30, FR-31, FR-44 | SCR-09, SCR-01, SCR-02 | Should | Flow 6 | Yes |

Total: 17 stories · 86 ACs (49 `[Happy]`, 37 `[Error]`) · 16 stories ready; US-05 waits for Q-25, Q-27. US-17 belongs to function F2.01 (AI Categorization module) but is written here because screen SCR-03 is in the Expense Tracking user flow (BA decided 2026-12-20); `/user-story ai-categorization` points back to this story instead of rewriting it.

## 2. Stories by flow

### Flow 1 — Add a transaction

#### US-01 — Record an income / expense

**As a** user, **I want** to quickly record an income or expense as it happens **so that** I don't forget what I spent and know where my money went at month end.

| Item | Content |
|---|---|
| Function | F1.01 — Add income/expense transaction |
| Requirements | FR-01, FR-02, FR-03, FR-04, FR-05, FR-06, FR-07, FR-08 |
| Screens | SCR-01, SCR-02 |
| Rules | BR-04, BR-05, BR-06, BR-07, BR-17 |
| Messages | MSG-01, MSG-02, MSG-04, MSG-05, MSG-08, MSG-10 |
| Constraints | NFR-01 — finish adding 1 transaction in ≤ 15 seconds; NFR-03 — MSG-10 appears in ≤ 2 seconds |
| Dependencies | US-02 (choose a category — required to save) |

**Acceptance criteria**

**AC-1 [Happy] — FR-01, FR-02**

```gherkin
Given the user is on the transaction list (SCR-01)
When they tap "+"
Then the add-transaction form (SCR-02) opens with type = Expense, date = today
And the form has required fields: type, amount, date, category; optional fields: note (max 200 characters), photo
```

**AC-2 [Happy] — FR-05, BR-04**

```gherkin
Given the form has a type, a valid amount, a date not in the future, a category of the same type
And the device is online
When they tap "Lưu" (Save)
Then the transaction is saved with its category source (kept suggestion / picked / newly created)
And MSG-10 "Đã lưu giao dịch thành công" (Transaction saved successfully) appears with 2 buttons [Về danh sách] (Back to list) [Thêm khoản khác] (Add another)
```

**AC-3 [Error] — FR-03, MSG-01, MSG-02**

```gherkin
Given the add-transaction form is open
When they enter amount <amount> and tap "Lưu" (Save)
Then <message> appears at the amount field
And the form keeps the entered data, nothing is saved
```

| amount | message |
|---|---|
| (empty) | MSG-01 "Vui lòng nhập số tiền" (Please enter an amount) |
| 500 | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" (Amount must be from 1,000 to 10,000,000,000 VND) |
| 10.000.000.001 | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" (Amount must be from 1,000 to 10,000,000,000 VND) |

**AC-4 [Error] — FR-04, BR-05, MSG-04**

```gherkin
Given the add-transaction form is open
When they pick a date after today and tap "Lưu" (Save)
Then MSG-04 "Không thể chọn ngày trong tương lai" (Cannot choose a future date) appears
And the transaction is not saved
```

**AC-5 [Error] — FR-06, BR-06, MSG-05**

```gherkin
Given the form has valid data
And the device is offline
When they tap "Lưu" (Save)
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears
And the transaction is not saved, the form data is kept
```

**AC-6 [Error] — FR-07, BR-07**

```gherkin
Given the form has valid data
When they tap "Lưu" (Save) several times in a row
Then only 1 transaction is created
```

**AC-7 [Error] — FR-08, BR-17, MSG-08**

```gherkin
Given the user has already created 200 transactions today (not counting those recorded by recurring templates)
When they tap "Lưu" (Save) on a new valid transaction
Then MSG-08 "Bạn đã đạt giới hạn 200 giao dịch" (You have reached the limit of 200 transactions) appears
And the transaction is not saved
```

**AC-8 [Error] — FR-01 (SRS section 3.1 error row 11)**

```gherkin
Given the user is part-way through the add-transaction form
When they leave the app and open it again
Then there is no draft; tapping "+" opens an empty form as in AC-1
```

**Open questions:** None

#### US-02 — Choose a category for a transaction

**As a** user, **I want** to give each transaction a category of the right Income / Expense type **so that** I know what the money went on and reports have data.

| Item | Content |
|---|---|
| Function | F1.07 — Choose a category; F1.09 — Default categories |
| Requirements | FR-15, FR-16, FR-17, FR-21 |
| Screens | SCR-02, SCR-03 |
| Rules | BR-02, BR-08 |
| Messages | MSG-03 |
| Dependencies | — |

**Acceptance criteria**

**AC-1 [Happy] — FR-17, FR-21**

```gherkin
Given the transaction form is open with type <type>
When the user opens the category field (SCR-03)
Then they see the AI suggestion at the top (if any — see US-17), categories of type <type> and "+ Tạo danh mục mới" (Create new category)
And on first use there are already <count> default categories of that type
```

| type | count |
|---|---|
| Expense | 10 |
| Income | 5 |

**AC-2 [Happy] — FR-17**

```gherkin
Given the user is on the choose-category screen (SCR-03)
When they pick a category
Then they return to the form (SCR-02) and the category field shows the chosen category
```

**AC-3 [Error] — FR-15, BR-02, MSG-03**

```gherkin
Given the form has all data but no category chosen
When they tap "Lưu" (Save)
Then MSG-03 "Vui lòng chọn danh mục" (Please choose a category) appears
And the transaction is not saved
```

**AC-4 [Error] — FR-16, BR-08**

```gherkin
Given the user has chosen category "Ăn uống" (Food, type Expense)
When they switch the type to Income
Then the category field is cleared and the user must choose an Income category again
```

**Open questions:** None

#### US-03 — Attach a receipt photo

**As a** user, **I want** to store a receipt photo with a transaction **so that** I can check it later when needed.

| Item | Content |
|---|---|
| Function | F1.06 — Attach receipt photo |
| Requirements | FR-14 |
| Screens | SCR-02 |
| Messages | MSG-06 |
| Constraints | NFR-07 — receipt photos are not sent to the AI service |
| Dependencies | US-01 |

**Acceptance criteria**

**AC-1 [Happy] — FR-14**

```gherkin
Given the transaction form is open with no photo
When the user picks 1 JPG or PNG photo of at most 5MB and saves the transaction
Then the photo is stored with the transaction and can be viewed when the transaction is opened
And the photo is not sent to the AI service
```

**AC-2 [Happy] — FR-14 (BA decided 2026-12-20)**

```gherkin
Given the transaction already has 1 photo
When the user picks another photo
Then the new photo replaces the old one (max 1 photo per transaction)
And there is a remove-photo button so the transaction has no photo
```

**AC-3 [Error] — FR-14, MSG-06**

```gherkin
Given the transaction form is open
When the user picks photo <photo>
Then MSG-06 "Ảnh phải là JPG/PNG và không quá 5MB" (Photo must be JPG/PNG and no larger than 5MB) appears
And the photo is not attached
```

| photo |
|---|
| HEIC or PDF file |
| 6MB JPG photo |

**Open questions:** None

#### US-17 — Get an AI category suggestion

**As a** user, **I want** the app to suggest a category when I haven't chosen one **so that** I record transactions faster without searching the list.

| Item | Content |
|---|---|
| Function | F2.01 — Category suggestion (AI Categorization module) |
| Requirements | FR-33, FR-34 |
| Screens | SCR-03 |
| Rules | BR-03, BR-04 |
| Messages | MSG-21 |
| Constraints | NFR-07 — only type, amount, note are sent to the AI service; no photo, name, email, phone number |
| Dependencies | US-02 |

**Acceptance criteria**

**AC-1 [Happy] — FR-33, BR-03**

```gherkin
Given the transaction form has an empty category field (even with no note yet)
When the user opens the category field
Then within ≤ 3 seconds, 1 suggested category appears at the top of the list (SCR-03)
And the suggested category is a visible category of the same type as the transaction
```

**AC-2 [Happy] — BR-04**

```gherkin
Given the AI suggestion is shown
When the user <action> and saves the transaction
Then the transaction is saved with category source <source>
```

| action | source |
|---|---|
| Keeps the suggestion | Kept suggestion |
| Picks another existing category | Picked |
| Creates a new category | Newly created |

**AC-3 [Happy] — BR-03**

```gherkin
Given the category field already has a category
When the user opens the category field to change it
Then no AI suggestion is shown, only the category list
```

**AC-4 [Error] — FR-33, FR-34, MSG-21 (SRS error row 9)**

```gherkin
Given an Expense transaction with an empty category field
When the user opens the category field and <situation>
Then no suggestion is shown; the category list appears with MSG-21 "Chưa có gợi ý, vui lòng chọn danh mục" (No suggestion yet, please choose a category)
And the user can still choose a category and save normally
```

| situation |
|---|
| The AI service does not answer within 3 seconds |
| The AI service returns an error |
| The AI service suggests a hidden default category |
| The AI service suggests an Income category |

**Open questions:** None

### Flow 2 — View, filter, search

#### US-04 — View transactions by month

**As a** user, **I want** to see the newest transactions grouped by day, with the month's total income and expense **so that** I quickly grasp my spending.

| Item | Content |
|---|---|
| Function | F1.02 — View transaction list |
| Requirements | FR-09 |
| Screens | SCR-01 |
| Rules | BR-06 |
| Messages | MSG-05, MSG-29 |
| Constraints | NFR-02 — list appears in ≤ 2 seconds; NFR-10 — amounts shown as `1.000.000 đ` |
| Dependencies | US-01 |

**Acceptance criteria**

**AC-1 [Happy] — FR-09**

```gherkin
Given the user has transactions in the month being viewed
When they open the Transactions tab (SCR-01)
Then the newest transaction is at the top, grouped by day
And the top of the list shows the total income and total expense of the month being viewed
```

**AC-2 [Happy] — FR-12 (BA decided 2026-12-20, user flow)**

```gherkin
Given the transaction list is shown
When the user taps a transaction
Then the edit form for that transaction opens directly (SCR-02, edit mode)
```

**AC-3 [Happy] — FR-09, MSG-29 (BA decided 2026-12-20)**

```gherkin
Given the user has no transactions yet
When they open the Transactions tab
Then MSG-29 "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên" (No transactions yet. Tap + to record your first one) appears
And the month's total income and total expense = 0 đ
```

**AC-4 [Error] — FR-09, BR-06, MSG-05 (SRS error row 22)**

```gherkin
Given the device is offline
When the user opens the Transactions tab
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears with a "Thử lại" (Retry) button, and no old data is shown
And once back online, tapping "Thử lại" (Retry) shows the list as in AC-1
```

**AC-5 [Happy] — FR-09 (BA decided 2026-12-21, Q-21)**

```gherkin
Given the account has transactions in 11/2026 and none in 12/2026
When the user views 12/2026 on the Transactions tab
Then the list is empty, total income and total expense = 0 đ, and no message is shown (MSG-29 is not shown)
And the user can still switch to another month or tap "+"
```

**Open questions:** Q-24 — change the viewed month only in the Filter, or also with ‹ › buttons on SCR-01 (UI detail, does not block the story)

#### US-05 — Filter transactions

**As a** user, **I want** to filter transactions by month, Income / Expense type and category **so that** I can look at one group of items.

| Item | Content |
|---|---|
| Function | F1.03 — Filter, search transactions |
| Requirements | FR-10 |
| Screens | SCR-01, SCR-05 |
| Rules | BR-06 |
| Messages | MSG-05, MSG-27 |
| Constraints | NFR-02 — filter results appear in ≤ 2 seconds |
| Dependencies | US-04 |

**Acceptance criteria**

**AC-1 [Happy] — FR-10**

```gherkin
Given the user opens the filter (SCR-05)
When they choose month 11/2026, type Expense, category "Ăn uống" (Food) and apply
Then SCR-01 shows only Expense transactions in "Ăn uống" (Food) in 11/2026
And total income and total expense are for the chosen month
```

**AC-2 [Error] — FR-10, MSG-27**

```gherkin
Given the user applies a filter
When no transaction matches
Then MSG-27 "Không tìm thấy giao dịch phù hợp" (No matching transactions found) appears
```

**AC-3 [Error] — FR-10, BR-06, MSG-05 (SRS error row 22)**

```gherkin
Given the device is offline
When the user applies a filter
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears with a "Thử lại" (Retry) button, and no old data is shown
```

**Open questions:**
- Q-25 — filter by one or several categories; does the category list change with the selected Income / Expense type (blocks the story: ACs to add from the answer)
- Q-27 — does the filter have a "Xoá lọc" (Clear filter) button resetting to defaults (blocks the story)
- Q-26 — does the "Lọc" (Filter) button show the number of active conditions, e.g. "Lọc (2)" (UI detail, does not block)

#### US-06 — Search transactions by note

**As a** user, **I want** to search transactions by part of the note, typed with or without Vietnamese accents **so that** I can quickly find a specific item.

| Item | Content |
|---|---|
| Function | F1.03 — Filter, search transactions |
| Requirements | FR-11 |
| Screens | SCR-01 |
| Rules | BR-06 |
| Messages | MSG-05, MSG-27 |
| Constraints | NFR-02 — search results appear in ≤ 2 seconds |
| Dependencies | US-04 |

**Acceptance criteria**

**AC-1 [Happy] — FR-11**

```gherkin
Given there is a transaction with note "Cà phê sáng với Lan"
When the user types <keyword> in the search box
Then that transaction is in the results
```

| keyword |
|---|
| cà phê |
| ca phe |
| CA PHE SANG |

**AC-2 [Error] — FR-11, MSG-27**

```gherkin
Given the user types a keyword in the search box
When no note matches
Then MSG-27 "Không tìm thấy giao dịch phù hợp" (No matching transactions found) appears
```

**AC-3 [Error] — FR-11, BR-06, MSG-05 (SRS error row 22)**

```gherkin
Given the device is offline
When the user types a keyword in the search box
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears with a "Thử lại" (Retry) button, and no old data is shown
```

**AC-4 [Happy] — FR-11 (BA decided 2026-12-20, FRD)**

```gherkin
Given the list is filtered to 12/2026, type Expense
And there is an Expense transaction with note "cà phê" in 10/2026 and an Income transaction with note "cà phê"
When the user types "cà phê" in the search box
Then the results include the Expense transaction from 10/2026, not the Income transaction
```

**Open questions:** None

### Flow 3 — Edit, delete a transaction

#### US-07 — Edit a transaction

**As a** user, **I want** to edit a transaction I recorded wrongly **so that** my spending figures are always correct.

| Item | Content |
|---|---|
| Function | F1.04 — Edit transaction |
| Requirements | FR-12 (validated like FR-03, FR-04, FR-06, FR-15, FR-16) |
| Screens | SCR-01, SCR-02, SCR-03 |
| Rules | BR-05, BR-06, BR-08, BR-19 |
| Messages | MSG-01 → MSG-05, MSG-11 |
| Constraints | NFR-03 — MSG-11 appears in ≤ 2 seconds |
| Dependencies | US-01, US-02, US-04 |

**Acceptance criteria**

**AC-1 [Happy] — FR-12**

```gherkin
Given the user opens a transaction (SCR-02, edit mode) with its current data
When they change the amount, category or note validly and tap "Lưu" (Save)
Then the transaction is updated
And MSG-11 "Đã cập nhật giao dịch" (Transaction updated) appears
```

**AC-2 [Happy] — FR-12, BR-19**

```gherkin
Given a transaction created by a recurring template
When the user edits and saves that transaction
Then only that transaction changes; the recurring template and later occurrences stay the same
```

**AC-3 [Error] — FR-12, BR-05, BR-06, BR-08**

```gherkin
Given the edit-transaction form is open
When <action> and tap "Lưu" (Save)
Then <message> appears and the transaction does not change
```

| action | message |
|---|---|
| Clear the amount | MSG-01 "Vui lòng nhập số tiền" (Please enter an amount) |
| Enter amount 500 | MSG-02 "Số tiền phải từ 1.000 đến 10.000.000.000 đ" (Amount must be from 1,000 to 10,000,000,000 VND) |
| Switch Income ↔ Expense (category cleared) without choosing again | MSG-03 "Vui lòng chọn danh mục" (Please choose a category) |
| Pick a future date | MSG-04 "Không thể chọn ngày trong tương lai" (Cannot choose a future date) |
| Offline | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) |

**AC-4 [Happy] — FR-12, BR-17**

```gherkin
Given the user has already created 200 transactions today
When they edit an existing transaction with valid data and tap "Lưu" (Save)
Then the transaction is updated and MSG-11 "Đã cập nhật giao dịch" (Transaction updated) appears
And MSG-08 is not shown (the 200 transactions / day limit applies to new transactions only)
```

**Open questions:** Q-28 — when opening a transaction created by a recurring template for editing, is a sub-line "Tạo từ giao dịch định kỳ …" (Created from recurring transaction …) shown (UI detail, does not block the story; the behaviour is already in AC-2)

#### US-08 — Delete a transaction

**As a** user, **I want** to delete a transaction recorded by mistake, with a confirmation first **so that** the list has no wrong items and I don't delete by accident.

| Item | Content |
|---|---|
| Function | F1.05 — Delete transaction |
| Requirements | FR-13 |
| Screens | SCR-02 |
| Rules | BR-06, BR-09, BR-19 |
| Messages | MSG-05, MSG-12, MSG-20 |
| Constraints | NFR-03 — MSG-12 appears in ≤ 2 seconds |
| Dependencies | US-07 (open the transaction in edit mode) |

**Acceptance criteria**

**AC-1 [Happy] — FR-13, BR-09**

```gherkin
Given the user has a transaction open (SCR-02, edit mode)
When they tap "Xoá giao dịch" (Delete transaction) and choose [Xoá] (Delete) in dialog MSG-20 "Xoá giao dịch này? Bạn không thể khôi phục lại" (Delete this transaction? You cannot restore it)
Then the transaction is permanently deleted (no trash)
And MSG-12 "Đã xoá giao dịch" (Transaction deleted) appears, the list is shown again and the month totals are recalculated
```

**AC-2 [Happy] — FR-13**

```gherkin
Given dialog MSG-20 is shown
When they choose [Huỷ] (Cancel)
Then the transaction is unchanged and the user stays on the form
```

**AC-3 [Happy] — FR-13, BR-19**

```gherkin
Given a transaction created by a recurring template
When the user deletes that transaction
Then only that transaction is deleted; the recurring template and later occurrences stay the same
```

**AC-4 [Error] — FR-13, BR-06, MSG-05**

```gherkin
Given the device is offline
When the user confirms [Xoá] (Delete)
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears
And the transaction is not deleted
```

**Open questions:** None

### Flow 4 — Manage categories

#### US-09 — Create / edit a custom category

**As a** user, **I want** to create my own categories, on the management screen or while recording a transaction **so that** I classify spending my way without leaving the form.

| Item | Content |
|---|---|
| Function | F1.07 — Choose a category; F1.08 — Custom categories |
| Requirements | FR-17, FR-18, FR-19 |
| Screens | SCR-03, SCR-04, SCR-06 |
| Rules | BR-06, BR-17 |
| Messages | MSG-05, MSG-07, MSG-08 |
| Dependencies | — |

**Acceptance criteria**

**AC-1 [Happy] — FR-18**

```gherkin
Given the user is on the manage-categories screen (SCR-06)
When they create or edit a custom category (SCR-04) with a valid name, icon (chosen from the built-in set), type (chosen only when creating) and save
Then they return to SCR-06 and the category appears in that type's list with the new name and icon
And if no icon is chosen, the category uses the generic icon
```

**AC-2 [Happy] — FR-17, FR-18**

```gherkin
Given the user is recording a transaction and opens the choose-category screen (SCR-03)
When they choose "+ Tạo danh mục mới" (Create new category), enter a valid name and save
Then they return to the transaction form with the new category already chosen
```

**AC-3 [Error] — FR-18, MSG-07**

```gherkin
Given type Expense already has category "Cà phê" (Coffee)
When they save a category of type <type> named <name>
Then <result>
```

| type | name | result |
|---|---|---|
| Expense | (1 character) "A" | MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" (Category name must be 2–30 characters and not already exist) appears, not saved |
| Expense | "Cà phê" | MSG-07 appears, not saved |
| Expense | " cà phê " (different case, leading / trailing spaces) | MSG-07 appears, not saved |
| Expense | "Ca phe" (no accents) | Saved (accents are distinguished) |
| Income | "Cà phê" | Saved (different type) |

**AC-4 [Error] — FR-19, BR-17, MSG-08**

```gherkin
Given the account already has 50 custom categories
When the user creates another category
Then MSG-08 "Bạn đã đạt giới hạn 50 danh mục" (You have reached the limit of 50 categories) appears
And it cannot be created
```

**AC-5 [Error] — BR-06, MSG-05 (BA decided 2026-12-20)**

```gherkin
Given the device is offline
When the user saves a category
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears
And the category is not saved, the entered data is kept
```

**AC-6 [Happy] — FR-18 (BA decided 2026-12-20, FRD)**

```gherkin
Given custom category "Cà phê" (Coffee) of type Expense
When the user opens it for editing (SCR-04)
Then type Expense is shown but cannot be changed
```

**Open questions:** None

#### US-10 — Delete a custom category

**As a** user, **I want** to delete a category I no longer use without losing any transaction **so that** my category list stays tidy.

| Item | Content |
|---|---|
| Function | F1.08 — Custom categories |
| Requirements | FR-20 |
| Screens | SCR-06 |
| Rules | BR-06, BR-16 |
| Messages | MSG-05, MSG-24, MSG-28 |
| Dependencies | US-09 |

**Acceptance criteria**

**AC-1 [Happy] — FR-20, MSG-28**

```gherkin
Given a custom category not used by any transaction or recurring template
When the user chooses delete and then [Xoá] (Delete) in dialog MSG-28 "Xoá danh mục này?" (Delete this category?)
Then the category is removed from the list
```

**AC-2 [Happy] — FR-20, BR-16, MSG-24**

```gherkin
Given custom category "Cà phê" (Coffee) has 12 transactions and 1 recurring template
When the user chooses delete
Then MSG-24 "Danh mục có 12 giao dịch. Chuyển sang danh mục:" (Category has 12 transactions. Move to category:) appears with default choice "Khác" (Other)
And when the user confirms, all 12 transactions and the recurring template move to the chosen category and "Cà phê" is deleted
```

**AC-3 [Happy] — FR-20**

```gherkin
Given dialog MSG-28 or MSG-24 is shown
When the user chooses [Huỷ] (Cancel)
Then the category and its transactions are unchanged
```

**AC-4 [Error] — BR-06, MSG-05 (BA decided 2026-12-20)**

```gherkin
Given the device is offline
When the user confirms deleting the category
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears
And the category and its transactions do not change
```

**Open questions:** None

#### US-11 — Customise default categories

**As a** user, **I want** to rename, change the icon of, hide or show again default categories **so that** the pick list only has categories I really use.

| Item | Content |
|---|---|
| Function | F1.09 — Default categories |
| Requirements | FR-22 |
| Screens | SCR-06, SCR-04 |
| Rules | BR-06, BR-15 |
| Messages | MSG-05, MSG-07 |
| Dependencies | US-02 |

**Acceptance criteria**

**AC-1 [Happy] — FR-22**

```gherkin
Given the user opens default category "Di chuyển" (Transport) (SCR-04)
When they rename it to "Xăng xe" (Fuel), change the icon and save
Then the category shows the new name and icon in the list and in transactions using it
```

**AC-2 [Happy] — FR-22, BR-15**

```gherkin
Given default category "Giải trí" (Entertainment) is used by transactions and a recurring template
When the user hides "Giải trí"
Then "Giải trí" is not shown when choosing a category for a new transaction
And it is still shown on existing transactions and recurring templates
And when shown again, "Giải trí" reappears in the pick list
```

**AC-3 [Error] — BR-15**

```gherkin
Given the user opens a default category
When they look for a way to delete it
Then there is no delete option, only rename, change icon, hide / show
```

**AC-4 [Error] — FR-22, MSG-07 (BA decided 2026-12-20)**

```gherkin
Given the user renames a default category
When they enter a name under 2 characters, over 30 characters, or the same as a category of the same type and save
Then MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" (Category name must be 2–30 characters and not already exist) appears, not saved
```

**AC-5 [Error] — BR-06, MSG-05 (BA decided 2026-12-20)**

```gherkin
Given the device is offline
When the user saves changes or hides / shows a default category
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears
And the category does not change
```

**Open questions:** None

### Flow 5 — Recurring transactions

#### US-12 — Create a recurring transaction

**As a** user, **I want** to declare a repeating item (rent, salary, phone plan) once **so that** I don't have to enter it again every period.

| Item | Content |
|---|---|
| Function | F1.10 — Recurring transactions |
| Requirements | FR-23, FR-24, FR-28, FR-29 |
| Screens | SCR-07, SCR-08, SCR-03 |
| Rules | BR-06, BR-10, BR-17 |
| Messages | MSG-01, MSG-02, MSG-03, MSG-05, MSG-08, MSG-13 |
| Dependencies | US-02 |

**Acceptance criteria**

**AC-1 [Happy] — FR-23, BR-10**

```gherkin
Given the user opens the create-recurring form (SCR-08) from SCR-07
When they enter type, amount, category, start date, cycle (every 1 day / week / month / year), keep the default mode "Confirm reminder" and save (the form has no photo and no end date)
Then the template is saved and MSG-13 "Đã tạo giao dịch định kỳ" (Recurring transaction created) appears
And the template appears in the recurring transaction list (SCR-07)
```

**AC-2 [Error] — FR-23 (BA decided 2026-12-20)**

```gherkin
Given the create-recurring form is open
When <action> and save
Then <result>
```

| action | result |
|---|---|
| Leave the amount empty | MSG-01 appears, not saved |
| Amount outside 1,000 – 10,000,000,000 VND | MSG-02 appears, not saved |
| No category chosen | MSG-03 appears, not saved |
| Start date in the future | Saved (MSG-04 does not apply) |
| Start date in the past | Saved; the first occurrence is the next period after today (a period falling exactly on today does not count), past periods are not back-filled |

**AC-3 [Error] — FR-24, BR-17, MSG-08**

```gherkin
Given the account already has 20 recurring transactions
When the user creates another template
Then MSG-08 "Bạn đã đạt giới hạn 20 giao dịch định kỳ" (You have reached the limit of 20 recurring transactions) appears
And it cannot be created
```

**AC-4 [Error] — BR-06, MSG-05 (BA decided 2026-12-20)**

```gherkin
Given the device is offline
When the user saves the recurring template
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears
And the template is not saved, the form data is kept
```

**AC-5 [Happy] — FR-23, BR-10 (BA decided 2026-12-20, FRD)**

```gherkin
Given a template with start date Wednesday 16/12/2026
When the user chooses cycle <cycle> and saves
Then the next due occurrence is <next>
```

| cycle | next |
|---|---|
| Every 1 week | Wednesday 23/12/2026 (same weekday) |
| Every 1 month | 16/01/2027 (same day of month) |

**AC-6 [Happy] — FR-23, FR-28, FR-29 (BA decided 2026-12-21, Q-22)**

```gherkin
Given today is 21/12/2026, after 8:00
When the user creates template "Tiền nhà" (Rent) with start date 21/12/2026, mode <mode>, and saves
Then <result> as soon as it is saved
And no push notification is sent for today's occurrence
```

| mode | result |
|---|---|
| Automatic | Transaction "Tiền nhà" (Rent) dated 21/12/2026 is recorded and appears in the transaction list |
| Confirm reminder | Occurrence 21/12/2026 goes into the "Awaiting confirmation" list (SCR-09) and the pending bar on SCR-01 |

**Open questions:** None

#### US-13 — Edit a recurring transaction

**As a** user, **I want** to edit a recurring item for just the next occurrence or for all later ones **so that** I can update it when the amount changes without breaking items already recorded.

| Item | Content |
|---|---|
| Function | F1.10 — Recurring transactions |
| Requirements | FR-26 |
| Screens | SCR-07, SCR-08 |
| Rules | BR-06, BR-10, BR-13 |
| Messages | MSG-05 |
| Dependencies | US-12 |

"This occurrence" = the nearest due occurrence not yet recorded; if there is an occurrence "Awaiting confirmation", it is that one (BA decided 2026-12-20).

**Acceptance criteria**

**AC-1 [Happy] — FR-26, BR-13**

```gherkin
Given template "Tiền nhà" (Rent) 5.000.000 đ, on the 5th of every month; the nearest unrecorded occurrence is 05/01/2027
When the user changes the amount to 5.500.000 đ, saves, then chooses "Chỉ lần này" (This occurrence only)
Then only the 05/01/2027 occurrence uses 5.500.000 đ
And occurrences from 05/02/2027 stay at 5.000.000 đ
```

**AC-2 [Happy] — FR-26, BR-13**

```gherkin
Given the same template as AC-1
When the user changes the amount to 5.500.000 đ, saves, then chooses "Lần này và các lần sau" (This and following occurrences)
Then the 05/01/2027 occurrence and all later ones use 5.500.000 đ
```

**AC-3 [Happy] — FR-26, BR-13**

```gherkin
Given the template has already recorded transactions on 05/11/2026 and 05/12/2026
When the user edits the template with either choice
Then the 2 recorded transactions stay the same
```

**AC-4 [Error] — BR-06, MSG-05 (BA decided 2026-12-20)**

```gherkin
Given the device is offline
When the user saves changes to the recurring template
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears
And the template does not change
```

**AC-5 [Happy] — FR-26, BR-13 (BA decided 2026-12-21, Q-20)**

```gherkin
Given template "Tiền nhà" (Rent) 5.000.000 đ, cycle every 1 month, start date Thursday 05/11/2026, occurrence 05/12/2026 already recorded; today is 21/12/2026
When the user changes the cycle to every 1 week and saves
Then the app does not ask "Chỉ lần này / Lần này và các lần sau" (Only this one / This and following)
And the next due occurrence is Thursday 24/12/2026
And the 05/12/2026 transaction stays unchanged
```

**AC-6 [Happy] — FR-26, BR-13 (BA decided 2026-12-21, Q-20)**

```gherkin
Given template "Tiền điện" (Electricity) in Confirm reminder mode, with occurrence 05/12/2026 "Awaiting confirmation"
When the user changes the mode to Automatic and saves
Then occurrence 05/12/2026 stays in the "Awaiting confirmation" list (SCR-09) and is not recorded automatically
And from the next due occurrence on, transactions are recorded automatically
```

**Open questions:** None

#### US-14 — Delete a recurring template

**As a** user, **I want** to stop a recurring item while keeping the items already recorded **so that** my spending history is not lost.

| Item | Content |
|---|---|
| Function | F1.10 — Recurring transactions |
| Requirements | FR-27 |
| Screens | SCR-08 |
| Rules | BR-06, BR-18 |
| Messages | MSG-05, MSG-26 |
| Dependencies | US-12 |

**Acceptance criteria**

**AC-1 [Happy] — FR-27, BR-18**

```gherkin
Given a recurring template has recorded 3 transactions and has 1 occurrence "Awaiting confirmation"
When the user taps "Xoá mẫu" (Delete template) and chooses [Xoá] (Delete) in dialog MSG-26 "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" (Delete this recurring transaction? Recorded items are kept)
Then the template is removed from SCR-07
And the 3 recorded transactions remain in the transaction list
And the occurrence "Awaiting confirmation" moves to "Cancelled" and is no longer in SCR-09
```

**AC-2 [Happy] — FR-27**

```gherkin
Given dialog MSG-26 is shown
When the user chooses [Huỷ] (Cancel)
Then the template is unchanged
```

**AC-3 [Error] — BR-06, MSG-05 (BA decided 2026-12-20)**

```gherkin
Given the device is offline
When the user confirms deleting the template
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears
And the template is not deleted
```

**Open questions:** None

### Flow 6 — Handle a due recurring occurrence

#### US-15 — Have recurring items recorded automatically

**As a** user, **I want** recurring items in Automatic mode recorded on the right day and to be notified **so that** my figures are complete without me doing anything.

| Item | Content |
|---|---|
| Function | F1.11 — Record / remind recurring transactions |
| Requirements | FR-25, FR-28 |
| Screens | SCR-01 |
| Rules | BR-11, BR-12, BR-17 |
| Messages | MSG-23 |
| Constraints | NFR-05 — recorded between 8:00 and 8:15, even if the phone is off or offline |
| Dependencies | US-12 |

**Acceptance criteria**

**AC-1 [Happy] — FR-28, BR-11**

```gherkin
Given template "Gói cước" (Phone plan) 200.000 đ, Automatic mode, due today
When it is 8:00 a.m. (even if the user does not open the app)
Then between 8:00 and 8:15 the transaction is recorded with date = today
And the user receives push notification MSG-23 "Đã tự ghi Gói cước 200.000 đ" (Automatically recorded Phone plan 200,000 VND)
```

**AC-2 [Happy] — FR-28**

```gherkin
Given the user receives notification MSG-23
When they tap the notification
Then the transaction list (SCR-01) opens showing the newly recorded transaction
```

**AC-3 [Happy] — FR-25, BR-12**

```gherkin
Given a monthly template with due day <day>
When month <month> comes
Then that month's due date is <actual date>
```

| day | month | actual date |
|---|---|---|
| 31 | 02/2027 | 28/02/2027 |
| 31 | 02/2028 | 29/02/2028 |
| 30 | 04/2027 | 30/04/2027 |
| 31 | 04/2027 | 30/04/2027 |

**AC-4 [Error] — FR-28 (SRS section 3.1 error rows 12, 13)**

```gherkin
Given an Automatic template is due today
When at 8:00 the user's phone is off, offline, or the push notification service fails
Then the transaction is still recorded on the due date
And the user sees it when opening the app
```

**AC-5 [Error] — FR-28, BR-17 (error row 20)**

```gherkin
Given the user has already created 200 transactions today
When an Automatic template is due
Then the transaction is still recorded (transactions recorded by recurring templates do not count toward the limit)
```

**AC-6 [Error] — FR-22, FR-28 (error row 21)**

```gherkin
Given an Automatic template uses a default category that has been hidden
When the template is due
Then the transaction is still recorded with that category and MSG-23 is sent
```

**Open questions:** None

#### US-16 — Get reminded and confirm recurring items

**As a** user, **I want** to be reminded when a recurring item is due and then choose Record or Skip **so that** only items that really happened are recorded.

| Item | Content |
|---|---|
| Function | F1.11 — Record / remind recurring transactions |
| Requirements | FR-25, FR-29, FR-30, FR-31, FR-44 |
| Screens | SCR-09, SCR-01, SCR-02 |
| Rules | BR-06, BR-11, BR-12, BR-14, BR-17 |
| Messages | MSG-01, MSG-05, MSG-22 |
| Constraints | NFR-05 — reminder sent between 8:00 and 8:15, even if the phone is off or offline |
| Dependencies | US-12 |

**Acceptance criteria**

**AC-1 [Happy] — FR-29, BR-11**

```gherkin
Given template "Tiền điện" (Electricity) 800.000 đ, Confirm reminder mode, due today
When it is 8:00 a.m.
Then the user receives push notification MSG-22 "Hôm nay có khoản Tiền điện 800.000 đ. Xác nhận ghi?" (Today you have Electricity 800,000 VND. Confirm recording?) [Bỏ qua] (Skip) [Ghi nhận] (Record)
And that occurrence goes into the "Awaiting confirmation" list (SCR-09) and shows in the pending bar on SCR-01
```

**AC-2 [Happy] — FR-30, BR-14**

```gherkin
Given the "Tiền điện" (Electricity) occurrence due 05/12/2026 is pending
When the user chooses [Ghi nhận] (Record) on 08/12/2026 (on the notification or in SCR-09)
Then a transaction is created with date = 05/12/2026
And the occurrence leaves the "Awaiting confirmation" list
```

**AC-3 [Happy] — FR-30**

```gherkin
Given an occurrence is pending
When the user chooses [Bỏ qua] (Skip)
Then no transaction is created
And the occurrence leaves the "Awaiting confirmation" list
```

**AC-4 [Happy] — FR-31, BR-14**

```gherkin
Given an occurrence is pending
When the user does not handle it for several days, even after the next due date arrives
Then it stays in the "Awaiting confirmation" list and is not cancelled automatically
```

**AC-5 [Happy] — FR-25, BR-12**

```gherkin
Given a monthly Confirm reminder template with due day 31
When month 02/2027 comes
Then the reminder is sent on 28/02/2027 (last day of the month)
```

**AC-6 [Error] — FR-29, FR-31 (error rows 12, 13)**

```gherkin
Given a Confirm reminder template is due today
When at 8:00 the user's phone is off, offline, or the push notification service fails
Then the occurrence still goes into the "Awaiting confirmation" list
And the user sees it when opening the app
```

**AC-7 [Error] — FR-30, BR-17 (error row 20)**

```gherkin
Given the user has already created 200 transactions today
When they choose [Ghi nhận] (Record) for a pending occurrence
Then the transaction is still created (transactions recorded by recurring templates do not count toward the limit)
```

**AC-8 [Error] — FR-22, FR-29 (error row 21)**

```gherkin
Given a Confirm reminder template uses a default category that has been hidden
When the template is due and the user chooses [Ghi nhận] (Record)
Then MSG-22 is still sent and the transaction is created with that category
```

**AC-9 [Error] — BR-06, MSG-05 (BA decided 2026-12-20)**

```gherkin
Given the device is offline
When the user chooses [Ghi nhận] (Record) in SCR-09
Then MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) appears
And the occurrence stays in the "Awaiting confirmation" list, no transaction is created
```

**AC-10 [Happy] — FR-44, BR-14 (BA decided 2026-12-20, FRD)**

```gherkin
Given the occurrence "Tiền điện" (Electricity) 800.000 đ due 05/12/2026 is awaiting
When in SCR-09 the user chooses "Sửa rồi ghi" (Edit then record), changes the amount to 850.000 đ and saves (SCR-02)
Then a transaction of 850.000 đ dated 05/12/2026 is created (the date field cannot be changed)
And the user returns to SCR-09 and the occurrence leaves the "Awaiting confirmation" list
```

**AC-11 [Error] — FR-44, FR-03, BR-06, MSG-01, MSG-05**

```gherkin
Given the user is on the "Sửa rồi ghi" (Edit then record) form of an awaiting occurrence
When they <action> and save
Then <message> appears, no transaction is created, the form data is kept
And the occurrence stays in the "Awaiting confirmation" list
```

| action | message |
|---|---|
| Clear the amount | MSG-01 "Vui lòng nhập số tiền" (Please enter an amount) |
| Save while the device is offline | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No network connection. Please try again) |

Other form checks as in US-01 AC-3 and US-02 AC-3.

**Open questions:** None

---

## 3. FR → US matrix

| FR | Short content | US | Notes |
|---|---|---|---|
| FR-01 | Tap "+" opens form, type Expense, date today | US-01 | |
| FR-02 | Required / optional form fields | US-01 | |
| FR-03 | Empty / out-of-range amount → MSG-01, MSG-02 | US-01, US-07 | |
| FR-04 | Future date → MSG-04 | US-01, US-07 | |
| FR-05 | Valid save → MSG-10 | US-01 | |
| FR-06 | Offline on save → MSG-05 | US-01, US-07 | |
| FR-07 | Repeated Save taps → 1 transaction | US-01 | |
| FR-08 | 200 transactions / day → MSG-08 | US-01 | |
| FR-09 | List by day, month totals | US-04 | |
| FR-10 | Filter by month / type / category | US-05 | |
| FR-11 | Search by note | US-06 | |
| FR-12 | Edit transaction → MSG-11 | US-07, US-04 | |
| FR-13 | Delete transaction → MSG-20, MSG-12 | US-08 | |
| FR-14 | Attach 1 photo → MSG-06 | US-03 | |
| FR-15 | No category chosen → MSG-03 | US-02, US-07 | |
| FR-16 | Income ↔ Expense switch clears category | US-02, US-07 | |
| FR-17 | 3 ways to choose a category | US-02, US-09 | |
| FR-18 | Create / edit custom category → MSG-07 | US-09 | |
| FR-19 | 50 custom categories → MSG-08 | US-09 | |
| FR-20 | Delete custom category → MSG-28, MSG-24 | US-10 | |
| FR-21 | Default set 10 Expense / 5 Income | US-02 | |
| FR-22 | Rename / icon / hide default categories | US-11, US-15, US-16 | |
| FR-23 | Create recurring template → MSG-13 | US-12 | |
| FR-24 | 20 recurring templates → MSG-08 | US-12 | |
| FR-25 | Day 29–31 missing → last day of month | US-15, US-16 | |
| FR-26 | Edit recurring: this occurrence / following | US-13 | |
| FR-27 | Delete recurring template → MSG-26 | US-14 | |
| FR-28 | Automatic: record at 8:00, send MSG-23 | US-15, US-12 | US-12 AC-6: created after 8:00 |
| FR-29 | Confirm reminder: send MSG-22 at 8:00 | US-16, US-12 | US-12 AC-6: created after 8:00 |
| FR-30 | Record / Skip | US-16 | |
| FR-31 | Pending occurrences never auto-cancelled | US-16 | |
| FR-32 | Suggest recurring from repeated items | — | `[detail later]` — awaits Q-16, no story yet |
| FR-33 | AI category suggestion in ≤ 3 seconds | US-17 | F2.01 |
| FR-34 | AI over 3 seconds / error / invalid suggestion → MSG-21 | US-17 | F2.01 |
| FR-35 | Use category source to improve suggestions | — | F2.02 `[detail later]` — no story yet |
| FR-44 | Edit then record an awaiting occurrence | US-16 | AC-10, AC-11 |

SRS section 3.1 error rows without an AC: row 14 (MSG-25, logged out because of sign-in on another device) — awaits Q-01.

## 4. Open questions

| Code | Question | Blocked story | Who answers |
|---|---|---|---|
| Q-01 | Which module owns sign-in / sign-up / the 1-device rule? | No story blocked (error row 14 has no AC yet) | BA / PO |
| Q-16 | What counts as a "repeated expense" for suggesting a recurring transaction? | No story yet for FR-32 | BA / PO |
| Q-24 | Change the viewed month only in the Filter, or add ‹ › buttons on SCR-01? (from wireframe Flow 2) | Does not block (US-04) | BA |
| Q-25 | Filter by one or several categories? Does the category list follow the Income / Expense type? (from wireframe Flow 2) | US-05 | BA / PO |
| Q-26 | Does the "Lọc" (Filter) button show "Lọc (n)"? (from wireframe Flow 2) | Does not block (US-05) | BA |
| Q-27 | Does the filter have a "Xoá lọc" (Clear filter) button? (from wireframe Flow 2) | US-05 | BA / PO |
| Q-28 | Does a transaction created by a recurring template show a sub-line when opened for editing? (from wireframe Flow 3) | Does not block (US-07) | BA |

**Applied to the SRS** (decided by the BA while writing user stories, added to `pfa-srs.md` on 2026-12-20):

| # | Content | Place in SRS | Story |
|---|---|---|---|
| 1 | Offline → MSG-05 (BR-06) also applies to categories, recurring templates and [Ghi nhận] (Record) | Error row 5, BR-06, MSG-05, matrix F1.08 → F1.11 | US-09, US-10, US-11, US-12, US-13, US-14, US-16 |
| 2 | MSG-29 "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên" (No transactions yet. Tap + to record your first one) | FR-09, section 7, matrix F1.02 | US-04 |
| 3 | Edit recurring: "this occurrence" = nearest unrecorded due occurrence (or the one "Awaiting confirmation") | FR-26 | US-13 |
| 4 | Recurring start date: may be in the future; if in the past, start from the next period, no back-fill | FR-23 | US-12 |
| 5 | Receipt photo: a new photo replaces the old one, with a remove-photo button | FR-14 | US-03 |
| 6 | Renaming a default category follows the FR-18 name rule (MSG-07) | FR-22, error row 7, MSG-07 | US-11 |
| 7 | Q-20: changing the cycle, mode or start date does not ask and applies to occurrences not yet due; the pending occurrence stays; the next one is recalculated (BA decided 2026-12-21) | FR-26, BR-13 | US-13 |
| 8 | Q-21: empty viewed month → empty list, 0 đ, no message. Q-22: template starting today, created after 8:00 → today's occurrence handled as soon as it is saved, no push notification (BA decided 2026-12-21) | FR-09, FR-23, FR-28, FR-29 | US-04, US-12 |
