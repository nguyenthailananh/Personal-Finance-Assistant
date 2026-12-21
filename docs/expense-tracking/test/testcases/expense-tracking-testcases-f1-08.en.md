---
type: testcases
feature: expense-tracking
status: approved
updated: 2026-12-21
lang: en
source: expense-tracking-testcases-f1-08.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.08 — Custom categories — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.08](../../frd/expense-tracking-frd.en.md#38-f108--custom-categories).
> Creating a category right from SCR-03 is shared with TC-059 (F1.07).
> **Category "Cà phê" (Coffee)** is used in many TCs — a custom Expense category, created on SCR-06 via F1.08 flow A (source: FR-18).

## 1. Main flow

#### TC-068 — Create a custom category on the manage categories screen

| Item | Content |
|---|---|
| Purpose | Checks the flow for creating own categories so users can classify their own way |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | No Expense category named "Trà sữa" (Milk tea) exists |
| Trace | F1.08 step A1–A6 · US-09 AC-1 · FR-18 · SCR-06, SCR-04 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06, tap create new | — | SCR-04 opens in create mode, with a type field |
| 2 | Choose the type, enter the name, choose 1 icon from the built-in set | `Chi` (Expense) · `"Trà sữa"` · first icon of the set | The form shows type, name and icon |
| 3 | Tap "Lưu" (Save) | — | Back on SCR-06; "Trà sữa" appears in the Expense list with the chosen icon |

#### TC-069 — No icon chosen gives the category the generic icon

| Item | Content |
|---|---|
| Purpose | Checks the icon is optional and a quickly created category still shows an icon |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | No Expense category named "Gửi xe" (Parking) exists |
| Trace | F1.08 step A3 · US-09 AC-1 · FR-18 · SCR-06, SCR-04 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06, tap create new, choose the type, enter the name, choose no icon | `Chi` (Expense) · `"Gửi xe"` | The form has type and name, no icon |
| 2 | Tap "Lưu" (Save) | — | Back on SCR-06; "Gửi xe" appears in the Expense list with the generic icon |

#### TC-070 — A name differing only in diacritics, or the same name in another type, can be saved

| Item | Content |
|---|---|
| Purpose | Checks the app does not wrongly block valid names: the duplicate check respects diacritics and applies only within the same type |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Expense category "Cà phê" exists (see file header); no Expense "Ca phe" and no Income "Cà phê" exist |
| Trace | F1.08 step A5 · US-09 AC-3 · FR-18 · SCR-06, SCR-04 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06, tap create new, choose the type, enter the name, tap "Lưu" (Save) | `Chi` (Expense) · `"Ca phe"` | Back on SCR-06; "Ca phe" appears in the Expense list; MSG-07 does not appear |
| 2 | Tap create new, choose the type, enter the name, tap "Lưu" (Save) | `Thu` (Income) · `"Cà phê"` | Back on SCR-06; "Cà phê" appears in the Income list; MSG-07 does not appear |

#### TC-071 — Renaming a custom category shows the new name on transactions using it

| Item | Content |
|---|---|
| Purpose | Checks a category edit applies to every transaction using it, with no old name left behind |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Category "Cà phê" exists (see file header) and an Expense 30.000 đ with category "Cà phê" (create: add via F1.01; source: FR-05) |
| Trace | F1.08 step A1–A6 · US-09 AC-1 · FR-18 · SCR-06, SCR-04, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 tap "Cà phê" | — | SCR-04 opens in edit mode, name prefilled "Cà phê" |
| 2 | Change the name, tap "Lưu" (Save) | `"Cà phê sữa đá"` (Iced milk coffee) | Back on SCR-06; the category shows the name "Cà phê sữa đá" |
| 3 | Open SCR-01 | — | The 30.000 đ transaction shows category "Cà phê sữa đá" |

#### TC-072 — When editing a custom category, the type is shown but cannot be changed

| Item | Content |
|---|---|
| Purpose | Checks a type change after creation is blocked — it would leave transactions using it with the wrong type (BR-02) |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Category "Cà phê" exists (see file header) |
| Trace | F1.08 step A2 · US-09 AC-6 · FR-18 · SCR-06, SCR-04 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 tap "Cà phê" | — | SCR-04 in edit mode shows type Chi (Expense); the type field cannot be changed |

#### TC-073 — Delete an unused category after confirming

| Item | Content |
|---|---|
| Purpose | Checks the delete flow for a category no longer in use, with a confirmation first |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Custom Expense category "Trà sữa" (Milk tea) exists, used by no transaction or recurring template (create: via F1.08 flow A; source: FR-18) |
| Trace | F1.08 step B1–B5 · US-10 AC-1 · FR-20 · MSG-28 · SCR-06 · SRS error row 16 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 choose delete for "Trà sữa" | — | Dialog MSG-28 "Xoá danh mục này?" (Delete this category?) appears with [Huỷ] (Cancel) [Xoá] (Delete) |
| 2 | Choose [Xoá] (Delete) | — | SCR-06 no longer has "Trà sữa" |

#### TC-074 — Deleting a category in use shows the transaction count and defaults the move to "Khác"

| Item | Content |
|---|---|
| Purpose | Checks users are told how many transactions are affected before deleting (BR-16) |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Category "Cà phê" (see file header) is used by 12 transactions and 1 recurring template (create: add 12 transactions via F1.01 and 1 template via F1.10, all with "Cà phê"; source: FR-05, FR-23) |
| Trace | F1.08 step B3a · US-10 AC-2 · FR-20 · BR-16 · MSG-24 · SCR-06 · SRS error row 15 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 choose delete for "Cà phê" | — | Dialog MSG-24 "Danh mục có 12 giao dịch. Chuyển sang danh mục:" (This category has 12 transactions. Move them to:) appears; the picker defaults to "Khác" (Other) and lists only Expense categories |

#### TC-075 — Confirming the delete moves transactions and recurring templates to the replacement category

| Item | Content |
|---|---|
| Purpose | Checks deleting a category leaves no transaction without a category (BR-16) |
| Type | Happy |
| Priority | High |
| Run | Automatable |
| Preconditions | As TC-074: "Cà phê" is used by 12 transactions and 1 recurring template "Cà phê hằng ngày" (Daily coffee) |
| Trace | F1.08 step B3a2–B3a3 · US-10 AC-2 · FR-20 · BR-16 · MSG-24 · SCR-06, SCR-01, SCR-07 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 choose delete for "Cà phê" | — | Dialog MSG-24 "Danh mục có 12 giao dịch. Chuyển sang danh mục:" (This category has 12 transactions. Move them to:) appears |
| 2 | Keep the choice "Khác" (Other), confirm | `"Khác"` | SCR-06 no longer has "Cà phê" |
| 3 | Open SCR-01, look at the 12 transactions formerly in "Cà phê" | — | All 12 transactions show category "Khác" |
| 4 | Open SCR-07, tap the template "Cà phê hằng ngày" | — | SCR-08 shows category "Khác" |

#### TC-076 — Choosing [Huỷ] in the delete confirmation keeps the category

| Item | Content |
|---|---|
| Purpose | Checks an accidental delete can still be taken back |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Unused category "Trà sữa" exists (as TC-073) |
| Trace | F1.08 step B4a · US-10 AC-3 · FR-20 · MSG-28 · SCR-06 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 choose delete for "Trà sữa" | — | Dialog MSG-28 "Xoá danh mục này?" (Delete this category?) appears |
| 2 | Choose [Huỷ] (Cancel) | — | The dialog closes; "Trà sữa" is still on SCR-06 |

#### TC-077 — Choosing [Huỷ] in the move dialog neither deletes nor moves

| Item | Content |
|---|---|
| Purpose | Checks cancelling midway leaves no transaction half-moved |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | As TC-074: "Cà phê" is used by 12 transactions and 1 recurring template |
| Trace | F1.08 step B4a · US-10 AC-3 · FR-20 · MSG-24 · SCR-06, SCR-01 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 choose delete for "Cà phê" | — | Dialog MSG-24 "Danh mục có 12 giao dịch. Chuyển sang danh mục:" (This category has 12 transactions. Move them to:) appears |
| 2 | Choose [Huỷ] (Cancel) | — | The dialog closes; "Cà phê" is still on SCR-06 |
| 3 | Open SCR-01 | — | The 12 transactions still show category "Cà phê" |

#### TC-078 — Delete a category used only by a recurring template, with no transactions

| Item | Content |
|---|---|
| Purpose | Checks the move question when only a recurring template uses the category — the transaction count in MSG-24 is 0 |
| Type | Happy |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Custom Expense category "Gym" has no transactions and is used by 1 recurring template (create: create "Gym" via F1.08, create a template starting 05/01/2027 via F1.10; source: FR-18, FR-23) |
| Trace | F1.08 step B2, B3a · FR-20 · BR-16 · MSG-24 · SCR-06 |
| Ready | No — the message when only a recurring template uses the category is unclear |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 choose delete for "Gym" | — | Need BA input: show MSG-24 with transaction count = 0, or a different message saying a recurring template uses it (FRD B3a treats it as "in use", MSG-24 counts only transactions) |

## 2. Errors and exceptions

#### TC-079 — Error when the name duplicates a category of the same type

| Item | Content |
|---|---|
| Purpose | Checks no two categories in one type share a name, even with different case or extra spaces |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | Expense category "Cà phê" exists (see file header) |
| Trace | F1.08 step A5a · US-09 AC-3 · FR-18 · MSG-07 · SCR-04 · SRS error row 7 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06, tap create new, choose the type, enter the name, tap "Lưu" (Save) | `Chi` (Expense) · `"Cà phê"` | MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" (Category name must be 2–30 characters and not already exist) appears at the name field; still on SCR-04 |
| 2 | Change the name, tap "Lưu" (Save) | `" cà phê "` (lower case, leading and trailing spaces) | MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" (Category name must be 2–30 characters and not already exist) appears at the name field; still on SCR-04 |

#### TC-080 — Block creating the 51st category

| Item | Content |
|---|---|
| Purpose | Checks the limit of 50 custom categories per account (BR-17) |
| Type | Error |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The account already has 50 custom categories (create: create 50 categories via F1.08; source: FR-19, BR-17) |
| Trace | F1.08 step A5b · US-09 AC-4 · FR-19 · BR-17 · MSG-08 · SCR-06, SCR-04 · SRS error row 8 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06, tap create new, choose the type, enter the name | `Chi` (Expense) · `"Danh mục 51"` (Category 51) | The form has type and name |
| 2 | Tap "Lưu" (Save) | — | MSG-08 "Bạn đã đạt giới hạn 50 danh mục" (You have reached the limit of 50 categories) appears; SCR-06 has no "Danh mục 51" |

#### TC-081 — Category not saved when offline

| Item | Content |
|---|---|
| Purpose | Checks entered data is not lost on a flaky connection (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | No Expense category named "Trà sữa" exists |
| Trace | F1.08 step A5c · US-09 AC-5 · FR-18 · BR-06 · MSG-05 · SCR-04 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06, tap create new, choose the type, enter the name | `Chi` (Expense) · `"Trà sữa"` | The form has type and name |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Tap "Lưu" (Save) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; still on SCR-04, the name field keeps "Trà sữa" |

#### TC-082 — Category not deleted when offline

| Item | Content |
|---|---|
| Purpose | Checks the category stays intact when the delete fails (BR-06) |
| Type | Error |
| Priority | Medium |
| Run | Manual |
| Preconditions | Unused category "Trà sữa" exists (as TC-073) |
| Trace | F1.08 step B5a · US-10 AC-4 · FR-20 · BR-06 · MSG-05 · SCR-06 · SRS error row 5 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | On SCR-06 choose delete for "Trà sữa" | — | Dialog MSG-28 "Xoá danh mục này?" (Delete this category?) appears |
| 2 | Turn off the device network (airplane mode) | — | The device shows no connection |
| 3 | Choose [Xoá] (Delete) | — | MSG-05 "Không có kết nối mạng. Vui lòng thử lại" (No internet connection. Please try again) appears; "Trà sữa" is still on SCR-06 |

## 3. Boundary values

#### TC-083 — Names of exactly 2 and exactly 30 characters can be saved

| Item | Content |
|---|---|
| Purpose | Checks both ends of the name length are accepted |
| Type | Boundary |
| Priority | Low |
| Run | Automatable |
| Preconditions | No Expense category named "Xe" (Vehicle) exists |
| Trace | F1.08 step A5 · US-09 AC-3 · FR-18 · SCR-04, SCR-06 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06, tap create new, choose the type, enter the name, tap "Lưu" (Save) | `Chi` (Expense) · `"Xe"` (2 characters, FR-18) | Back on SCR-06; "Xe" appears in the Expense list |
| 2 | Tap create new, choose the type, enter the name, tap "Lưu" (Save) | `Chi` (Expense) · `"A" × 30` (30 characters, FR-18) | Back on SCR-06; the 30-character category appears in the Expense list |

#### TC-084 — Error for a 1-character or 31-character name

| Item | Content |
|---|---|
| Purpose | Checks values just outside both ends of the name length are blocked |
| Type | Boundary |
| Priority | Low |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.08 step A5a · US-09 AC-3 · FR-18 · MSG-07 · SCR-04 · SRS error row 7 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06, tap create new, choose the type, enter the name, tap "Lưu" (Save) | `Chi` (Expense) · `"A"` (1 character) | MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" (Category name must be 2–30 characters and not already exist) appears at the name field; still on SCR-04 |
| 2 | Change the name, tap "Lưu" (Save) | `"B" × 31` (31 characters, FR-18) | MSG-07 "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" (Category name must be 2–30 characters and not already exist) appears at the name field; still on SCR-04 |

#### TC-085 — The 50th custom category can be created

| Item | Content |
|---|---|
| Purpose | Checks the limit of 50 blocks exactly at the threshold, not one category early |
| Type | Boundary |
| Priority | Medium |
| Run | Automatable |
| Preconditions | The account already has 49 custom categories (create: create 49 categories via F1.08; source: FR-19, BR-17) |
| Trace | F1.08 step A5 · US-09 AC-4 · FR-19 · BR-17 · SCR-06, SCR-04 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Open SCR-06, tap create new, choose the type, enter the name | `Chi` (Expense) · `"Danh mục 50"` (Category 50) | The form has type and name |
| 2 | Tap "Lưu" (Save) | — | Back on SCR-06; "Danh mục 50" appears in the Expense list; MSG-08 does not appear |
