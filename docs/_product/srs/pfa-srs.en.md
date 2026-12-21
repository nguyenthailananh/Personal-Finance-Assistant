---
type: srs
feature: _product
status: in-review
updated: 2026-12-21
lang: en
source: docs/_product/srs/pfa-srs.md
sources:
  - docs/_product/project-profile.md
  - docs/_product/product-scope.md
  - docs/_product/feature-list.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_shared/glossary.md
  - docs/_product/diagrams/pfa-context.md
  - docs/_product/diagrams/pfa-process.md
  - docs/_product/diagrams/pfa-usecase.md
  - docs/_product/diagrams/pfa-erd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
  - docs/expense-tracking/frd/expense-tracking-frd.md
---

# Personal Finance Assistant — Software Requirements Specification

## 1. Introduction

### 1.1 Purpose

Specifies the requirements of the Personal Finance Assistant app for the development team, testers and stakeholders: what the system must do (functional requirements), how well (non-functional requirements), under which rules, and how errors are handled. Each requirement has a code, is testable, and traces back to an `F` function in the Feature List and to its source. This document does not describe technical solutions.

### 1.2 Product scope

A mobile app that helps individuals record daily income and expenses in VND within seconds, with an AI-suggested category while entering. Transaction data feeds income / expense reports and a Vietnamese-language Q&A chatbot. The app works only when online; each account is used on 1 device (DEC-08); there is no administrator role.

Out of scope this time: multiple currencies (F1.13), offline use (F1.14), simultaneous use on several devices (F1.15), adding transactions via chat (F4.03). Scope details: [product-scope.en.md](../product-scope.en.md).

### 1.3 Level of detail per module

| Module | Code | Level | Main source |
|---|---|---|---|
| Expense Tracking | F1 | Detailed | Expense Tracking Discovery Note |
| AI Categorization | F2 | Overview — F2.01 detailed (BR-03, DEC-03 already in F1 Discovery) | Expense Tracking Discovery Note, Feature List |
| Finance Analytics | F3 | Overview `[detail later]` | Feature List |
| AI Chatbot | F4 | Overview `[detail later]` | Feature List, Project Profile section 9 (Q-18, Q-19) |

### 1.4 Terminology

See [glossary.en.md](../../_shared/glossary.en.md). Terms specific to this document:

- **Recurring template:** a template transaction with a cycle, used to create repeating transactions.
- **Recurring occurrence:** one due instance of a recurring template; states: Not yet due → Awaiting confirmation / Recorded / Skipped; a pending occurrence moves to Cancelled when the template is deleted.
- **Category source:** how a transaction's category was chosen — kept AI suggestion / picked manually / newly created (BR-04).

### 1.5 References

| Document | Path | Used for |
|---|---|---|
| Project Profile | [project-profile.en.md](../project-profile.en.md) | Users, general constraints, external services, question list |
| Product Scope | [product-scope.en.md](../product-scope.en.md) | Scope, modules, overall flow |
| Feature List | [feature-list.en.md](../feature-list.en.md) | `F` functions, MoSCoW priority |
| Expense Tracking Discovery Note | [expense-tracking-discovery.en.md](../../expense-tracking/discovery/expense-tracking-discovery.en.md) | Flows, BR, MSG, exceptions, success metrics |
| Glossary | [glossary.en.md](../../_shared/glossary.en.md) | Terms, code table |

## 2. Overall description

### 2.1 Product context

The user enters transactions in the app (Expense Tracking). When the category field is empty, the app asks the AI service to suggest a category (AI Categorization). Transaction data feeds reports (Finance Analytics) and the chatbot (AI Chatbot). Recurring transactions are recorded automatically or reminded via the push notification service at 8:00. Overall flow: [product-scope.en.md](../product-scope.en.md) section 3.

**Context and module flow** (source: [pfa-context.en.md](../diagrams/pfa-context.en.md))

```
                                    ┌──────────────────────┐
                                    │    AI service        │
                                    └──────────────────────┘
                                          ▲          │
                    Transaction, question │          │ Suggestion, answer
                                          │          ▼
┌──────────────┐ Login, ask,    ┌──────────────────────────────┐              ┌──────────────────┐
│ User         │ ─────────────► │ Personal Finance Assistant   │ Recurring    │ Push notification│
│              │ transactions   │ mobile app, online only      │ ────────────►│ service          │
│              │ ◄───────────── │                              │ reminder 8:00│                  │
└──────────────┘ Reports,       └──────────────────────────────┘              └──────────────────┘
       ▲         suggestion, answer                                                    │
       └──────────────────────────────── MSG-22, MSG-23 ───────────────────────────────┘

Module flow:
  Login / Account (Q-01) ──Logged in──► F1 Expense Tracking
  F1 ◄──► F2 AI Categorization — learns from choices [assumption]
         (F1 sends transactions, category source · F2 returns 1 suggestion within 3 s)
  F1 ──Transactions, categories──► F3 Finance Analytics — budget? (Q-05)
  F1 ──Transactions──► F4 AI Chatbot — add via chat? (Q-06)
  F3 ──Report results──► F4
```

> View details: [pfa-context.en.html](../diagrams/pfa-context.en.html)

**Overall business processes** (source: [pfa-process.en.md](../diagrams/pfa-process.en.md))

```
■ = end · ∥ = in parallel

1. Record a transaction with AI suggestion (F1.01, F1.07, F2.01, F2.02)
   User       : Has an income / expense → Log in (Q-01) → Enter transaction
   App        : Category field empty?
                ├ Yes → send type, amount, note → AI service: suggest 1 category
                │       → Answer within 3 seconds? ├ Yes → show suggestion at top
                │                                  └ No  → show list with MSG-21
                └ No  → go straight to picking
   User       : Pick category, tap Save
   App        : Online?
                ├ No  → not saved, show MSG-05 ■
                └ Yes → save transaction and category source → Saved (MSG-10) ■
                        ∥ AI service: learn from category source [assumption] ■

2. Recurring transactions at 8:00 (F1.10, F1.11)
   System (scheduler) : [8:00 on due date] → get due templates (BR-12) → Automatic mode?
     ├ Yes → App: record transaction → Push notification service: send MSG-23 ■
     └ No  → App: add to Awaiting confirmation → Push notification service: send MSG-22
             → User: open Awaiting confirmation list → User chooses?
               ├ Record      → App: create transaction on due date ■
               ├ Skip        → not created ■
               └ Not handled → stays Awaiting confirmation (BR-14) ■

3. View reports and ask the chatbot (F3.01, F3.02, F4.01, F4.02)
   User       : Open report → App: compute report; budget? (Q-05) → Wants to ask more?
     ├ No  → report viewed ■
     └ Yes → User: ask chatbot → App: send question and figures
             → AI service: answer → App: Answer received?
               ├ Yes → show and save answer ■
               └ No  → show MSG-09, keep question → back to asking the chatbot
```

> View details: [pfa-process.en.html](../diagrams/pfa-process.en.html)

### 2.2 Actors

| Actor | Kind | Goal | In scope? |
|---|---|---|---|
| User | person | Record, view and manage income and expenses; view reports; ask the chatbot | Yes |
| System (scheduler) | system | At 8:00 on the due date: record or remind recurring transactions | Yes |
| AI service | external service | Suggest categories; answer questions | Yes |
| Push notification service | external service | Deliver MSG-22, MSG-23 to the phone | Yes |

No administrator role in the current scope.

### 2.3 Constraints

| Constraint | Source |
|---|---|
| Login required; each account is logged in on 1 device only, logging in on a new device logs the old one out (MSG-25). No FR yet — pending Q-01 on which module owns it | BR-01, DEC-08 |
| Online only, no offline mode | DEC-08, BR-06 |
| VND only | Expense Tracking Discovery section 4 |
| Mobile app only, running on iOS and Android | Expense Tracking Discovery section 2; NFR-11 |
| Vietnamese UI | Project Profile section 1 |

### 2.4 Assumptions & dependencies

| Kind | Content | Affected if wrong |
|---|---|---|
| Assumption | About 1,000 users (**assumption**) | NFR-12 |
| Assumption | AI Categorization and AI Chatbot share one AI service (**assumption**) | Section 6, FR-33, FR-40 |
| Assumption | F3, F4 and F2.02 functions have no Discovery Note yet (**assumption**) | FR-35 → FR-43 |
| Assumption | Finance Analytics and AI Chatbot only read transaction data, never create / edit it (**assumption**) | FR-36 → FR-43 |
| Dependency | Login / Account (Q-01) | All functions |
| Dependency | AI service | F2.01, F2.02, F4.01, F4.02 |
| Dependency | Push notification service | Recurring reminders / notices in F1.11 |

## 3. Functional requirements

**Who can do what (whole product)** (source: [pfa-usecase.en.md](../diagrams/pfa-usecase.en.md))

```
              ┌────────────── Personal Finance Assistant ──────────────┐
              │ [1. Transactions]                                      │
User ─────────┤ F1.01 Add transaction ──include──► F1.07 Pick category │
              │ F1.06 Attach receipt photo ──extend──► F1.01           │
User ─────────┤ F1.02 View list ◄──extend── F1.03 Filter / search      │
User ─────────┤ F1.04 Edit transaction · F1.05 Delete transaction      │
              │                                                        │
              │ [2. Categories and AI suggestion]                      │
User ─────────┤ F1.07 Pick category                                    │
User ─────────┤ F1.09 Customise default categories                     │
User ─────────┤ F1.08 Manage custom categories ──extend──► F1.07       │
              │ F2.01 Suggest category ──extend──► F1.07               ├── AI service
              │ F1.07 ──include──► F2.02 Learn from choices            │
              │                    [assumption]                        │
              │                                                        │
              │ [3. Recurring transactions]                            │
User ─────────┤ F1.10 Create / edit recurring ──include──► F1.07       │
              │ F1.12 Suggest recurring (Q-16) ──extend──► F1.10       │
User ─────────┤ F1.11 Confirm / skip an occurrence                     │
Scheduler ────┤ F1.11 Record / remind at 8:00                          ├── Push notification service
              │                                                        │
              │ [4. Reports and Chatbot]                               │
User ─────────┤ F3.01 Report by period · F3.02 by category             │
User ─────────┤ F3.03 Export data · F3.04 Set budget (Q-05)            │
User ─────────┤ F4.01 Ask about transactions, spending                 ├── AI service
User ─────────┤ F4.02 Ask about reports, trends                        ├── AI service
              └────────────────────────────────────────────────────────┘
```

> View details: [pfa-usecase.en.html](../diagrams/pfa-usecase.en.html)

Detailed flows, states and external-service calls of each function belong to the FRD, not the SRS.

### 3.1 F1 Expense Tracking — Detailed

#### Requirements

| Code | Requirement | Function | Priority | Verification | Source |
|---|---|---|---|---|---|
| FR-01 | When the user taps "+" on the home screen, the system shall open the add-transaction form with type = Expense and date = today. | F1.01 | Must | Test | Discovery 5.1 |
| FR-02 | The system shall require type, amount, date and category; note (max 200 characters) and photo are optional. | F1.01 | Must | Test | Discovery section 8 |
| FR-03 | If the amount is empty or outside 1,000 – 10,000,000,000 VND (whole number), then the system shall show MSG-01 / MSG-02 at the amount field and keep the form. | F1.01 | Must | Test | Discovery sections 8, 9 |
| FR-04 | If the transaction date is in the future, then the system shall show MSG-04 and not save. | F1.01 | Must | Test | BR-05 |
| FR-05 | When the user taps "Save" with valid data while online, the system shall save the transaction with its category source and show MSG-10 with 2 buttons [Về danh sách] [Thêm khoản khác]. | F1.01 | Must | Test | BR-04, Discovery 5.1 |
| FR-06 | If the connection is lost when the user taps "Save", then the system shall not save, keep the data on the form and show MSG-05. | F1.01 | Must | Test | BR-06 |
| FR-07 | When the user taps "Save" several times in a row, the system shall create only 1 transaction. | F1.01 | Must | Test | BR-07 |
| FR-08 | If, on tapping Save, the account has already created 200 transactions that day (counted by creation date, excluding transactions recorded by recurring), then the system shall not save and shall show MSG-08. | F1.01 | Must | Test | BR-17, DEC-10, DEC-12; Q-13 |
| FR-09 | When the user opens the Transactions tab, the system shall show the newest transactions first, grouped by day, with total income and total expense for the month being viewed. If there are no transactions yet, it shall show MSG-29. If the month being viewed is empty but the account has transactions in other months, it shall show an empty list with total income and total expense = 0 đ and no message. | F1.02 | Must | Test | Discovery 5.2; MSG-29: BA decided while writing user stories (2026-12-20); empty month: BA decided 2026-12-21 (Q-21) |
| FR-10 | The system shall allow filtering transactions by month, by Income / Expense type and by category; if nothing is found, show MSG-27. | F1.03 | Should | Test | Discovery 5.2; Q-15 |
| FR-11 | When the user searches by note, the system shall return transactions in all months whose note partially matches, case-insensitive and accent-insensitive, keeping the active type / category filter; if nothing is found, show MSG-27. | F1.03 | Should | Test | Discovery 5.2; all months, keep filter: BA decided while writing the FRD (2026-12-20) |
| FR-12 | When the user edits and saves a transaction, the system shall validate it as when adding (FR-03, FR-04, FR-06, FR-15, FR-16) and show MSG-11. For a transaction created by recurring: edit only that transaction, never the recurring template. | F1.04 | Must | Test | Discovery 5.2, BR-08, BR-19 |
| FR-13 | When the user chooses "Delete" on a transaction, the system shall ask for confirmation with MSG-20; if the user chooses [Xoá], delete it permanently (no trash) and show MSG-12. For a transaction created by recurring: delete only that transaction, never the recurring template. | F1.05 | Must | Test | BR-09, DEC-04, BR-19 |
| FR-14 | The system shall allow attaching at most 1 JPG / PNG receipt photo ≤ 5MB to a transaction; wrong format or too large shows MSG-06. The photo is only stored, never sent to the AI service. Picking a new photo replaces the old one; the user can remove the photo. | F1.06 | Could | Test | Discovery sections 3, 8; replace / remove photo: BA decided while writing user stories (2026-12-20) |
| FR-15 | If the user taps "Save" without choosing a category, then the system shall show MSG-03 and not save. The category must match the transaction type. | F1.07 | Must | Test | BR-02, DEC-02 |
| FR-16 | When the user switches Income ↔ Expense after choosing a category, the system shall clear the category so the user picks again. | F1.07 | Must | Test | BR-08 |
| FR-17 | When the user opens the category field, the system shall offer 3 ways: keep the AI suggestion (if any), pick an existing category of the same type, or "+ Tạo danh mục mới" (create new category) right in the form. | F1.07 | Must | Test | Discovery 5.1 |
| FR-18 | The system shall allow creating and editing custom categories on the category management screen or right in the form; name 2–30 characters, unique within the same type (compared case-insensitive, ignoring leading / trailing spaces, accent-sensitive), otherwise show MSG-07. The Income / Expense type is chosen only at creation and cannot be changed later. The icon is picked from the built-in set; if none is picked, the generic icon is used. | F1.08 | Should | Test | Discovery 5.4, section 8; name comparison, type, icon: BA decided while writing the FRD (2026-12-20) |
| FR-19 | If the account already has 50 custom categories, then the system shall block creating more and show MSG-08. | F1.08 | Should | Test | BR-17 |
| FR-20 | When the user deletes a custom category, the system shall ask before deleting: if no transaction / recurring template uses it → confirm with MSG-28; if it is in use → show MSG-24 to choose a replacement category (default "Khác" / Other) and move both transactions and recurring templates to it. | F1.08 | Should | Test | BR-16; Q-17 |
| FR-21 | The system shall provide a default category set of 10 Expense categories and 5 Income categories. | F1.09 | Must (needed by F1.07) | Inspection | DEC-09, Discovery section 8 |
| FR-22 | The system shall allow renaming, changing the icon, hiding / unhiding default categories, and shall not allow deleting them. Hidden categories do not appear when choosing for new transactions but still show on existing transactions and recurring templates. New names follow the rule of FR-18. | F1.09 | Should | Test | BR-15, DEC-07; name rule: BA decided while writing user stories (2026-12-20) |
| FR-23 | When the user creates a recurring transaction (same details as a normal transaction, without a photo + cycle every 1 day / week / month / year, no end date + mode Automatic / Confirm reminder, default Confirm reminder), the system shall save the template and show MSG-13. A weekly cycle repeats on the weekday, a monthly cycle on the day of the month of the start date. The start date may be in the future; if it is in the past, the first occurrence is the next period after today (a period falling exactly on today does not count), with no back-fill of past periods. If the start date is today but the template is created after 8:00, the first occurrence is still today and is handled as soon as the template is saved (FR-28, FR-29). | F1.10 | Should | Test | BR-10, DEC-05; start date: BA decided while writing user stories (2026-12-20); cycle, photo: BA decided while writing the FRD (2026-12-20); created after 8:00: BA decided 2026-12-21 (Q-22) |
| FR-24 | If the account already has 20 recurring transactions, then the system shall block creating more and show MSG-08. | F1.10 | Should | Test | BR-17 |
| FR-25 | When the due day is 29, 30 or 31 and that month has no such day, the system shall use the last day of the month as the due date. | F1.10 | Should | Test | BR-12 |
| FR-26 | When the user edits a recurring transaction, the system shall ask "This occurrence only / This and following occurrences" and not change occurrences already recorded. "This occurrence" is the nearest due occurrence not yet recorded; if an occurrence is "Awaiting confirmation", it is that one. If the change includes the cycle, mode or start date, the system shall not ask and shall apply all changes to occurrences not yet due; an occurrence "Awaiting confirmation" stays unchanged; the next due occurrence is recalculated from the start date with the new cycle: the start date if in the future, otherwise the next period after today, never on the same date as a recorded / pending occurrence, no back-fill. | F1.10 | Should | Test | BR-13, DEC-06; "this occurrence": BA decided while writing user stories (2026-12-20); changing cycle / mode / start date: BA decided 2026-12-21 (Q-20) |
| FR-27 | When the user deletes a recurring template, the system shall ask for confirmation with MSG-26; on confirmation, delete the template, keep transactions already recorded and move any occurrence "Awaiting confirmation" to "Cancelled". | F1.10 | Should | Test | BR-18; "Cancelled" state: BA decided while writing the FRD (2026-12-20) |
| FR-28 | While in Automatic mode, at 8:00 a.m. on the due date the system shall record the transaction and send push notification MSG-23, even if the user does not open the app. For a template whose start date is today but created after 8:00, today's occurrence is recorded as soon as the template is saved, without sending MSG-23. | F1.11 | Should | Test | BR-11, Discovery 5.3; created after 8:00: BA decided 2026-12-21 (Q-22) |
| FR-29 | While in Confirm reminder mode, at 8:00 a.m. on the due date the system shall send push notification MSG-22 and put that occurrence into the "Awaiting confirmation" list. For a template whose start date is today but created after 8:00, today's occurrence goes into "Awaiting confirmation" as soon as the template is saved, without sending MSG-22. | F1.11 | Should | Test | BR-11, Discovery 5.3; created after 8:00: BA decided 2026-12-21 (Q-22) |
| FR-30 | When the user chooses [Ghi nhận] (Record) on a pending occurrence, the system shall create a transaction with date = due date; choosing [Bỏ qua] (Skip) creates no transaction. | F1.11 | Should | Test | BR-14, Discovery 5.3 |
| FR-31 | The system shall keep a recurring occurrence "Awaiting confirmation" until the user handles it, never cancelling it automatically. | F1.11 | Should | Test | BR-14, DEC-11 |
| FR-44 | When the user chooses to edit an occurrence "Awaiting confirmation" before recording, the system shall open the form prefilled with that occurrence's details, date = due date and not editable; a valid save records it like [Record] (FR-30). | F1.11 | Should | Test | BR-14; BA decided while writing the FRD (2026-12-20) |
| FR-32 | The system shall detect repeated expenses and suggest the user create a recurring transaction. How a "repeated expense" is detected: pending Q-16. `[detail later]` | F1.12 | Could | Demo | Discovery section 4 |

No FR for F1.13, F1.14, F1.15 (Won't).

#### Applicable business rules

| Code | Rule (summary) | Applies to | Source |
|---|---|---|---|
| BR-01 | Login required; 1 account 1 device | Section 2.3 (pending Q-01) | Discovery section 6 |
| BR-02 | Category required, same type as the transaction | FR-15 | Discovery section 6 |
| BR-04 | Record the category source of every transaction | FR-05, FR-35 | Discovery section 6 |
| BR-05 | Transaction date not in the future | FR-04, FR-12 | Discovery section 6 |
| BR-06 | Must be online to save and view data | FR-06, FR-09, FR-10, FR-11, FR-12, FR-13, FR-18, FR-20, FR-22, FR-23, FR-26, FR-27, FR-30, FR-44 | Discovery section 6; extended to categories, recurring: BA decided while writing user stories (2026-12-20); viewing, filtering, searching: BA decided while writing the FRD (2026-12-20) |
| BR-07 | Tapping "Save" repeatedly creates only 1 transaction | FR-07 | Discovery section 6 |
| BR-08 | Switching Income ↔ Expense clears the category | FR-16, FR-12 | Discovery section 6 |
| BR-09 | Deleting a transaction is permanent, always confirmed | FR-13 | Discovery section 6 |
| BR-10 | Recurring: cycle every 1 day / week / month / year, no end date; mode Automatic / Confirm reminder | FR-23 | Discovery section 6; "every 1", no end date: BA decided while writing the FRD (2026-12-20) |
| BR-11 | Record or remind at 8:00 on the due date via push notification | FR-28, FR-29 | Discovery section 6 |
| BR-12 | Due day 29–31 missing → last day of the month | FR-25 | Discovery section 6 |
| BR-13 | Editing recurring: this only / this and following; never edit recorded occurrences; changing the cycle, mode or start date does not ask and applies to occurrences not yet due | FR-26 | Discovery section 6; Q-20: BA decided 2026-12-21 |
| BR-14 | "Awaiting confirmation" never auto-cancels; late recording still uses the due date | FR-30, FR-31, FR-44 | Discovery section 6 |
| BR-15 | Default categories can only be renamed / re-iconed / hidden, not deleted | FR-22 | Discovery section 6 |
| BR-16 | Deleting a custom category in use → move transactions and recurring templates to another category | FR-20 | Discovery section 6 |
| BR-17 | Limits: 50 custom categories, 20 recurring, 200 transactions / day (transactions recorded by recurring do not count — Q-13) | FR-08, FR-19, FR-24 | Discovery section 6; Q-13 |
| BR-18 | Deleting a recurring template: keep recorded transactions; occurrences "Awaiting confirmation" move to "Cancelled" | FR-27 | Decided by BA while writing the SRS; "Cancelled": BA decided while writing the FRD (2026-12-20) |
| BR-19 | Editing / deleting a transaction created by recurring affects only that transaction, never the recurring template | FR-12, FR-13 | Decided by BA while writing the SRS |

BR-03 applies in section 3.2.

#### Errors & exceptions

| # | Situation | System handling | Message | FR |
|---|---|---|---|---|
| 1 | Amount not entered | Keep form, show at the field | MSG-01 | FR-03 |
| 2 | Amount outside 1,000 – 10,000,000,000 VND | Keep form, show at the field | MSG-02 | FR-03 |
| 3 | No category chosen | Do not save | MSG-03 | FR-15 |
| 4 | Future date (add / edit) | Do not save | MSG-04 | FR-04, FR-12 |
| 5 | Connection lost when saving / editing / deleting a transaction, category or recurring template, or when recording a pending occurrence | Do nothing, keep the data on the form | MSG-05 | FR-06, FR-12, FR-13, FR-18, FR-20, FR-22, FR-23, FR-26, FR-27, FR-30, FR-44 |
| 6 | Photo wrong format or over 5MB | Do not attach | MSG-06 | FR-14 |
| 7 | Category name duplicate or wrong length | Do not create / save | MSG-07 | FR-18, FR-22 |
| 8 | Over 50 custom categories / 20 recurring / 200 transactions that day | Block creating more | MSG-08 | FR-08, FR-19, FR-24 |
| 9 | AI service over 3 seconds, errors, or suggests an invalid category (hidden, other type) | Skip the suggestion, saving still works | MSG-21 | FR-34 |
| 10 | "Save" tapped several times in a row | Create only 1 transaction | — | FR-07 |
| 11 | App closed while entering | No draft saved; reopening shows an empty form | — | FR-01 |
| 12 | Recurring due while the phone is off or offline | Automatic: still recorded on the right date · Reminder: stays "Awaiting confirmation" | MSG-23 / MSG-22 | FR-28, FR-29, FR-31 |
| 13 | Push notification service fails | As row 12; the user sees the result when opening the app | — | FR-28, FR-29 |
| 14 | Logged out because of login on another device | Data being entered is lost | MSG-25 | — (Q-01) |
| 15 | Deleting a custom category that has transactions / recurring templates | Move to the category the user picks | MSG-24 | FR-20 |
| 16 | Deleting a custom category not in use | Confirm before deleting | MSG-28 | FR-20 |
| 17 | Deleting a recurring template with an occurrence "Awaiting confirmation" | Move that occurrence to "Cancelled", keep recorded transactions | MSG-26 | FR-27 |
| 18 | Filter or note search returns nothing | Show empty state | MSG-27 | FR-10, FR-11 |
| 19 | Switching Income ↔ Expense after choosing a category | Clear the category | — | FR-16 |
| 20 | Recurring due when the user already has 200 transactions that day | Still recorded / can still be confirmed — transactions recorded by recurring do not count toward the limit | — | FR-28, FR-30 |
| 21 | Recurring template uses a hidden default category | Still recorded with that category | MSG-23 / MSG-22 | FR-22, FR-28, FR-29 |
| 22 | Connection lost when opening the transaction list, filtering or searching | Show no stale data, show a "Thử lại" (Retry) button | MSG-05 | FR-09, FR-10, FR-11 |

### 3.2 F2 AI Categorization — Overview (F2.01 detailed)

| Code | Requirement | Function | Priority | Verification | Source |
|---|---|---|---|---|---|
| FR-33 | When the user opens an empty category field (even with no note yet), the system shall send the transaction details to the AI service and show 1 suggested category at the top of the list if received within ≤ 3 seconds. The suggestion must be a visible category of the same type as the transaction. | F2.01 | Must | Test | BR-03, DEC-03; valid suggestion: BA decided while writing the FRD (2026-12-20) |
| FR-34 | If the AI service does not respond within 3 seconds, returns an error or suggests an invalid category, then the system shall skip the suggestion, show the category list with MSG-21 and still allow saving normally. | F2.01 | Must | Test | BR-03, DEC-11 |
| FR-35 | The system shall use each transaction's category source (kept suggestion / picked manually / newly created) to improve suggestions for that user. `[detail later]` | F2.02 | Should | Analysis | BR-04; Feature List (**assumption**) |

Rules: BR-03 (suggest when the category field is empty; 1 suggestion; wait at most 3 seconds) → FR-33, FR-34 · BR-04 → FR-35. Errors: row 9 in section 3.1.

### 3.3 F3 Finance Analytics — Overview `[detail later]`

| Code | Requirement (high level) | Function | Priority | Verification | Source |
|---|---|---|---|---|---|
| FR-36 | The system shall show total income, total expense and the difference by month / period chosen by the user. | F3.01 | Must | Test | Feature List (**assumption**) |
| FR-37 | The system shall show spending broken down by category in the period chosen by the user. | F3.02 | Must | Test | Feature List (**assumption**) |
| FR-38 | The system shall allow the user to export their transactions to a file. Format and export scope: detail later. | F3.03 | Should | Test | DEC-08 |
| FR-39 | If Q-05 confirms a budget function, the system shall allow setting a spending limit per category / month. | F3.04 | Could | Test | Feature List, pending Q-05 |

### 3.4 F4 AI Chatbot — Overview `[detail later]`

| Code | Requirement (high level) | Function | Priority | Verification | Source |
|---|---|---|---|---|---|
| FR-40 | When the user asks in Vietnamese about their transactions and spending, the system shall answer based on that user's own transactions. | F4.01 | Should | Demo | Feature List (**assumption**) |
| FR-41 | When the user asks about reports or spending trends, the system shall answer based on that user's report figures (FR-36, FR-37). | F4.02 | Should | Demo | Feature List (**assumption**) |
| FR-42 | If the AI service cannot answer the question, then the system shall show MSG-09 and keep the question so the user can resend it. | F4.01, F4.02 | Should | Test | Q-18 |
| FR-43 | The system shall keep the Q&A history per account so the user can review it; retention follows NFR-09. | F4.01, F4.02 | Should | Test | Q-19 |

No FR for F4.03 (Won't, pending Q-06).

## 4. Non-functional requirements

| Code | Group | Requirement (measurable outcome) | Verification | Priority | Source |
|---|---|---|---|---|---|
| NFR-01 | Performance | The user finishes adding 1 transaction (from tapping "+" to seeing MSG-10) in ≤ 15 seconds. | Measured with trial users | Must | Discovery section 11 |
| NFR-02 | Performance | Transaction list and filter / search results appear in ≤ 2 seconds. | Test | Should | Q-08 |
| NFR-03 | Performance | Save / edit / delete results (MSG-10, MSG-11, MSG-12) appear in ≤ 2 seconds after tapping, on a normal connection. | Test | Should | Q-08 |
| NFR-04 | Availability | The app is usable 24/7; planned maintenance is announced ≥ 24 hours ahead. | Operations monitoring | Should | Q-09 |
| NFR-05 | Availability | A due recurring occurrence is recorded / reminded between 8:00 and 8:15, even if the user's phone is off or offline. | Test | Should | BR-11, Q-08 |
| NFR-06 | Security & privacy | Transactions, categories, receipt photos and Q&A history are visible only to the account owner. | Test | Must | Proposed while writing the SRS |
| NFR-07 | Security & privacy | Information sent to the AI service includes only the transaction type, amount and note (category suggestion) and the question with the figures needed to answer (chatbot); no receipt photos, name, email or phone number. | Inspection | Must | Discovery section 3, Q-10 |
| NFR-08 | Data | After the app is force-closed or the phone restarts, every transaction that showed MSG-10 is still in the list. | Test | Must | Proposed while writing the SRS |
| NFR-09 | Data | Data is kept until the user deletes the account; deleting the account removes all data within ≤ 30 days. Applicable personal data protection rules: pending Q-11. | Inspection | Should | Q-11 |
| NFR-10 | Usability | Vietnamese UI; amounts shown as `1.000.000 đ`. | Inspection | Must | Project Profile section 1 |
| NFR-11 | Compatibility | Runs on iOS and Android, the 3 latest OS versions. | Test | Must | Q-12 |
| NFR-12 | Scale | Supports about 1,000 users, each with at most 200 transactions / day. | Analysis | Should | Discovery section 2 (**assumption**), BR-17 |

## 5. Data requirements

| Information group | Key information | Rules | Module |
|---|---|---|---|
| Transaction | Type, amount, date, category, category source, note, photo, recurring template it belongs to (if any), created and last edited time | BR-02, BR-04, BR-05, BR-17 | F1 |
| Category | Name, icon, type (Income / Expense), default or custom, hidden or shown | BR-15, BR-16, BR-17 | F1 |
| Recurring template | Template transaction details (no photo), cycle (every 1 day / week / month / year, no end date), mode, start date | BR-10, BR-12, BR-13, BR-18 | F1 |
| Recurring occurrence | Due date, state (Not yet due / Awaiting confirmation / Recorded / Skipped / Cancelled), own details when edited "This occurrence only" | BR-11, BR-14, BR-18 | F1 |
| Chat message | Question, answer, time, owning account | NFR-06, NFR-09 | F4 |

F2, F3, F4 read the groups above (**assumption**). Account (Q-01) and Budget (Q-05) are not listed in the table yet because their open questions are pending; the data diagram below still shows both groups, tagged with their question codes.

**Data diagram for the whole product** (source: [pfa-erd.en.md](../diagrams/pfa-erd.en.md))

```
TAI_KHOAN — Account (Q-01)
├─1:n─ GIAO_DICH — Transaction ("records")
├─1:n─ DANH_MUC — Category ("has its own set": defaults + custom, BR-15)
│      ├─1:n─ GIAO_DICH ("classifies": each transaction exactly 1 category, BR-02)
│      ├─1:n─ MAU_DINH_KY ("used by")
│      └─1:n─ NGAN_SACH ("limits", Q-05)
├─1:n─ MAU_DINH_KY — Recurring template ("creates")
│      └─1:n─ LAN_DINH_KY — Recurring occurrence ("generates")
│             └─0..1:0..1─ GIAO_DICH ("becomes": only "Recorded" occurrences)
├─1:n─ NGAN_SACH — Budget ("sets", Q-05)
└─1:n─ TIN_NHAN_CHAT — Chat message ("Q&A")
```

> View details: [pfa-erd.en.html](../diagrams/pfa-erd.en.html)

## 6. External services

| Service | Purpose | Information sent | When no response / error | FR |
|---|---|---|---|---|
| AI service | Suggest categories (F2) | Transaction type, amount, note; no photos or personal information (NFR-07) | Over 3 seconds or error → skip the suggestion, MSG-21 | FR-33, FR-34 |
| AI service | Answer questions (F4) | Question + figures needed to answer (NFR-07) | Show MSG-09, keep the question to resend | FR-40 → FR-42 |
| Push notification service | Remind / notify recurring transactions at 8:00 | Item name, amount | Automatic still records; Reminder stays "Awaiting confirmation" (section 3.1, row 13) | FR-28, FR-29 |

## 7. Messages

| Code | Displayed text (verbatim, Vietnamese) | English translation | When | FR |
|---|---|---|---|---|
| MSG-01 | "Vui lòng nhập số tiền" | "Please enter the amount" | Amount not entered | FR-03 |
| MSG-02 | "Số tiền phải từ 1.000 đến 10.000.000.000 đ" | "Amount must be between 1,000 and 10,000,000,000 VND" | Amount out of range | FR-03 |
| MSG-03 | "Vui lòng chọn danh mục" | "Please choose a category" | No category chosen | FR-15 |
| MSG-04 | "Không thể chọn ngày trong tương lai" | "You can't choose a future date" | Future date chosen | FR-04, FR-12 |
| MSG-05 | "Không có kết nối mạng. Vui lòng thử lại" | "No internet connection. Please try again" | Offline when saving / editing / deleting a transaction, category or recurring template, when recording, or when opening the list / filtering / searching | FR-06, FR-09, FR-10, FR-11, FR-12, FR-13, FR-18, FR-20, FR-22, FR-23, FR-26, FR-27, FR-30, FR-44 |
| MSG-06 | "Ảnh phải là JPG/PNG và không quá 5MB" | "Photo must be JPG/PNG and no larger than 5MB" | Photo wrong format or over 5MB | FR-14 |
| MSG-07 | "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" | "Category name must be 2–30 characters and not already exist" | Category name duplicate or wrong length | FR-18, FR-22 |
| MSG-08 | "Bạn đã đạt giới hạn {số} {loại}" | "You have reached the limit of {number} {type}" | Over the category / recurring / daily transaction limit | FR-08, FR-19, FR-24 |
| MSG-09 | "Chưa trả lời được, vui lòng thử lại" | "Couldn't answer yet, please try again" | Chatbot got no answer from the AI service | FR-42 |
| MSG-10 | "Đã lưu giao dịch thành công" + [Về danh sách] [Thêm khoản khác] | "Transaction saved" + [Back to list] [Add another] | Transaction saved | FR-05 |
| MSG-11 | "Đã cập nhật giao dịch" | "Transaction updated" | Transaction edited | FR-12 |
| MSG-12 | "Đã xoá giao dịch" | "Transaction deleted" | Transaction deleted | FR-13 |
| MSG-13 | "Đã tạo giao dịch định kỳ" | "Recurring transaction created" | Recurring transaction created | FR-23 |
| MSG-20 | "Xoá giao dịch này? Bạn không thể khôi phục lại" [Huỷ] [Xoá] | "Delete this transaction? You can't restore it" [Cancel] [Delete] | Confirm before deleting | FR-13 |
| MSG-21 | "Chưa có gợi ý, vui lòng chọn danh mục" | "No suggestion yet, please choose a category" | AI service over 3 seconds / error | FR-34 |
| MSG-22 | "Hôm nay có khoản {tên} {số tiền} đ. Xác nhận ghi?" [Bỏ qua] [Ghi nhận] | "Today you have {name} {amount} VND. Record it?" [Skip] [Record] | Recurring reminder (push at 8:00) | FR-29 |
| MSG-23 | "Đã tự ghi {tên} {số tiền} đ" | "Automatically recorded {name} {amount} VND" | Automatic recurring recorded (push at 8:00) | FR-28 |
| MSG-24 | "Danh mục có {n} giao dịch. Chuyển sang danh mục:" [chọn, mặc định "Khác"] | "This category has {n} transactions. Move them to:" [pick, default "Other"] | Deleting a category that has transactions | FR-20 |
| MSG-25 | "Tài khoản đã đăng nhập trên thiết bị khác" | "Your account was signed in on another device" | Logged out by login on another device | — (Q-01) |
| MSG-26 | "Xoá giao dịch định kỳ này? Các khoản đã ghi vẫn được giữ" [Huỷ] [Xoá] | "Delete this recurring transaction? Recorded entries will be kept" [Cancel] [Delete] | Confirm before deleting a recurring template | FR-27 |
| MSG-27 | "Không tìm thấy giao dịch phù hợp" | "No matching transactions found" | Filter or note search returns nothing | FR-10, FR-11 |
| MSG-28 | "Xoá danh mục này?" [Huỷ] [Xoá] | "Delete this category?" [Cancel] [Delete] | Confirm before deleting a custom category not in use | FR-20 |
| MSG-29 | "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên" | "No transactions yet. Tap + to record your first one" | Transaction list empty (no transactions yet) | FR-09 |

MSG-01 → MSG-08, MSG-10 → MSG-25 are taken verbatim from Expense Tracking Discovery section 9; MSG-09, MSG-26 → MSG-28 were decided by the BA while writing the SRS; MSG-29 was decided by the BA while writing user stories (2026-12-20).

`{tên}` ({name}) in MSG-22 / MSG-23 is the recurring template's note (or the occurrence's, if edited "This occurrence only"); if the note is empty, the category name (BA decided while writing the FRD 2026-12-20).

## 8. Success criteria

| # | Business outcome | Measured by | Target | Source |
|---|---|---|---|---|
| 1 | Users keep the recording habit | Share of new users still recording transactions in week 4 | ≥ 60% | Discovery section 11 |
| 2 | Fast entry | Time from tapping "+" to finishing saving 1 transaction | ≤ 15 seconds | Discovery section 11 |
| 3 | AI suggests correctly | Share of AI suggestions kept unchanged (by category source, BR-04) | ≥ 70% | Discovery section 11 |

F3, F4: none yet — pending Discovery Notes.

## 9. Traceability matrix

| Function | FR | BR | MSG |
|---|---|---|---|
| F1.01 | FR-01 → FR-08 | BR-04, BR-05, BR-06, BR-07, BR-17 | MSG-01, MSG-02, MSG-04, MSG-05, MSG-08, MSG-10 |
| F1.02 | FR-09 | BR-06 | MSG-05, MSG-29 |
| F1.03 | FR-10, FR-11 | BR-06 | MSG-05, MSG-27 |
| F1.04 | FR-12 | BR-05, BR-06, BR-08, BR-19 | MSG-04, MSG-05, MSG-11 |
| F1.05 | FR-13 | BR-06, BR-09, BR-19 | MSG-05, MSG-12, MSG-20 |
| F1.06 | FR-14 | — | MSG-06 |
| F1.07 | FR-15, FR-16, FR-17 | BR-02, BR-08 | MSG-03 |
| F1.08 | FR-18, FR-19, FR-20 | BR-06, BR-16, BR-17 | MSG-05, MSG-07, MSG-08, MSG-24, MSG-28 |
| F1.09 | FR-21, FR-22 | BR-06, BR-15 | MSG-05, MSG-07 |
| F1.10 | FR-23 → FR-27 | BR-06, BR-10, BR-12, BR-13, BR-17, BR-18 | MSG-05, MSG-08, MSG-13, MSG-26 |
| F1.11 | FR-28 → FR-31, FR-44 | BR-06, BR-11, BR-14 | MSG-05, MSG-22, MSG-23 |
| F1.12 | FR-32 | — | — |
| F1.13 | — (Won't) | — | — |
| F1.14 | — (Won't) | BR-06 | — |
| F1.15 | — (Won't) | BR-01 | MSG-25 |
| F2.01 | FR-33, FR-34 | BR-03 | MSG-21 |
| F2.02 | FR-35 | BR-04 | — |
| F3.01 | FR-36 | — | — |
| F3.02 | FR-37 | — | — |
| F3.03 | FR-38 | — | — |
| F3.04 | FR-39 | — | — |
| F4.01 | FR-40, FR-42, FR-43 | — | MSG-09 |
| F4.02 | FR-41, FR-42, FR-43 | — | MSG-09 |
| F4.03 | — (Won't) | — | — |

## 10. Open questions

Full project question list: [project-profile.en.md](../project-profile.en.md), section 9.

- [ ] Q-01: Which module owns login / sign-up / the 1-device rule? (affects: BR-01, MSG-25, all FRs)
- [ ] Q-05: Does Finance Analytics include budgeting? (affects: FR-39)
- [ ] Q-06: Can the AI Chatbot add transactions via chat? (affects: F4.03)
- [ ] Q-11: Which Vietnamese personal data protection rules apply? Decided: deleting the account removes all data within ≤ 30 days. (affects: NFR-09; related to Q-01)
- [ ] Q-16: What counts as a "repeated expense" for suggesting a recurring transaction? (affects: FR-32)

Closed while writing the SRS: Q-08, Q-09, Q-10, Q-12, Q-13, Q-14, Q-15, Q-17 — results in [project-profile.en.md](../project-profile.en.md) section 9. Closed later: Q-20 (FR-26, BR-13), Q-21 (FR-09), Q-22 (FR-23, FR-28, FR-29) — BA decided 2026-12-21.
