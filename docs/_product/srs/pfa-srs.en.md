---
type: srs
feature: _product
status: draft
updated: 2026-12-17
lang: en
source: docs/_product/srs/pfa-srs.md
sources:
  - docs/_product/project-profile.md
  - docs/_product/product-scope.md
  - docs/_product/feature-list.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_shared/glossary.md
---

# Personal Finance Assistant — Software Requirements Specification

## 1. Introduction

### 1.1 Purpose

Specifies the requirements of the Personal Finance Assistant app for the development team, testers and stakeholders: what the system must do (functional requirements), how well (non-functional requirements), under which rules, and how errors are handled. Each requirement has a code, is testable, and traces back to an `F` function in the Feature List and to its source. This document does not describe technical solutions.

### 1.2 Product scope

A mobile app that helps individuals record daily income and expenses in VND, get an AI-suggested category while entering, view reports, and ask a Vietnamese-language chatbot about their own finances. The app works only when online; each account is used on 1 device (DEC-08).

Out of scope this time: multiple currencies (F1.13), offline use (F1.14), simultaneous use on several devices (F1.15), adding transactions via chat (F4.03). Scope details: [product-scope.en.md](../product-scope.en.md).

### 1.3 Level of detail per module

| Module | Code | Level | Main source |
|---|---|---|---|
| Expense Tracking | F1 | Detailed | Expense Tracking Discovery Note |
| AI Categorization | F2 | Overview — F2.01 detailed (BR-03, DEC-03 already in F1 Discovery) | Expense Tracking Discovery Note, Feature List |
| Finance Analytics | F3 | Overview `[detail later]` | Feature List |
| AI Chatbot | F4 | Overview `[detail later]` | Feature List |

### 1.4 Terminology

See [glossary.en.md](../../_shared/glossary.en.md). Terms specific to this document:

- **Recurring template:** a template transaction with a cycle, used to create repeating transactions.
- **Recurring occurrence:** one due instance of a recurring template; states: Not yet due → Awaiting confirmation / Recorded / Skipped.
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

The diagrams below are ASCII summaries. The full versions live in the source diagram files and open as HTML.

**Context and module flow** (source: [pfa-context.en.md](../diagrams/pfa-context.en.md))

```
                         ┌──────────────┐
            ┌───────────▶│     User     │◀───────────────┐
            │            └──────┬───────┘                │ MSG-22, MSG-23
  Reports, suggestions,         │ Log in,                │
  answers                       │ transactions, ask ┌────┴───────────────┐
            │            ┌──────▼───────┐ Remind  │ Push               │
            └────────────┤     PFA      ├────────▶│ notification svc   │
                         └──────┬───────┘  8:00   └────────────────────┘
          Transactions,         │  ▲  Suggestions,
          questions (Q-10)      ▼  │  answers
                         ┌─────────┴────┐
                         │  AI service  │
                         └──────────────┘

Module flow:
  Log in (Q-01) ──Logged in──▶ F1 Expense Tracking ◀──▶ F2 AI Categorization
                                 │        │   transaction ↔ 1 suggestion within 3 seconds
              Transactions,      │        │ Transactions
              categories         ▼        ▼
                   F3 Finance Analytics ──Report results──▶ F4 AI Chatbot
```

> See details: [pfa-context.en.html](../diagrams/pfa-context.en.html)

**Overall business processes** (source: [pfa-process.en.md](../diagrams/pfa-process.en.md))

```
1. Record a transaction with AI suggestion
   User       : Has an income/expense → Log in (Q-01) → Enter transaction (F1.01)
   App        : Category field empty?
                 ├ Yes → ask AI service (Q-10) → AI suggests 1 category (F2.01)
                 │        → reply within 3 seconds? Yes: show suggestion at top of list
                 │                                  No: show list + MSG-21
                 └ No ─┐
   User       : Choose category, tap Save
   App        : Save transaction + category source → Saved (MSG-10)
   AI service : (in parallel) Learn from category source [assumption]

2. Recurring transactions at 8:00
   Scheduler  : 8:00 on the due date → Get due templates (BR-12) → Automatic mode?
                 ├ Yes → App records transaction → Send MSG-23 → Recorded and notified
                 └ No  → App adds to Awaiting confirmation → Send MSG-22
   User       : Open Awaiting confirmation list → Record      → App creates transaction
                                                 → Skip        → Not created
                                                 → Not handled → Kept awaiting (BR-14)

3. View reports and ask the chatbot
   User       : Open report (F3.01, F3.02) ← App builds report; budget? (Q-05)
                Wants to ask more? No  → End
                                   Yes → Ask chatbot (F4.01, F4.02)
   App → AI   : Send question + data (Q-10) → AI answers
   App        : Answer received? Yes → Show the answer
                                 No  → Ask to retry, keep question (Q-18) → ask again
```

> See details (BPMN, drag and drop, download .bpmn file): [pfa-process.en.html](../diagrams/pfa-process.en.html)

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
| Mobile app only | Expense Tracking Discovery section 2 |
| Vietnamese UI | Project Profile section 1 |

### 2.4 Assumptions & dependencies

| Kind | Content | Affected if wrong |
|---|---|---|
| Assumption | About 1,000 users (**assumption**) | NFR-12 |
| Assumption | AI Categorization and AI Chatbot share one AI service (**assumption**) | Section 6, FR-33, FR-40 |
| Assumption | F3, F4 and F2.02 functions have no Discovery Note yet (**assumption**) | FR-35 → FR-41 |
| Assumption | Finance Analytics and AI Chatbot only read transaction data, never create / edit it (**assumption**) | FR-36 → FR-41 |
| Dependency | Login / Account (Q-01) | All functions |
| Dependency | AI service | F2.01, F2.02, F4.01, F4.02 |
| Dependency | Push notification service | Recurring reminders / notices in F1.11 |

## 3. Functional requirements

**Who can do what (whole product)** (source: [pfa-usecase.en.md](../diagrams/pfa-usecase.en.md))

```
             ┌─────────────────── Personal Finance Assistant ───────────────────┐
             │ Transactions  F1.01 Add ─include─▶ F1.07 Choose a category       │
             │               F1.02 View list  ◀─extend─ F1.03 Filter / search   │
 User ───────┤               F1.04 Edit · F1.05 Delete                          │
             │               F1.01 Add ◀─extend─ F1.06 Attach receipt photo     │
             │ Categories,   F1.08 Custom categories · F1.09 Customize defaults │
             │ AI            F1.07 ◀─extend─ F2.01 Suggest a category ──────────┼─ AI service
             │               F1.07 ─include─▶ F2.02 Learn from choices [assum.] │
             │ Recurring     F1.10 Create / edit · F1.11 Confirm / skip         │
 Scheduler ──┤               F1.11 Record / remind at 8:00 ─────────────────────┼─ Push
             │               F1.12 Suggest recurring (Q-16) ─extend─▶ F1.10     │  notification
             │ Reports       F3.01 By period · F3.02 By category · F3.03 Export │  service
             │               F3.04 Set a budget (Q-05)                          │
             │ Chatbot       F4.01 Ask transactions · F4.02 Ask reports ────────┼─ AI service
             └──────────────────────────────────────────────────────────────────┘
```

> See details (4 figures by group): [pfa-usecase.en.html](../diagrams/pfa-usecase.en.html)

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
| FR-08 | If, on tapping Save, the account has already created 200 transactions that day (counted by creation date), then the system shall not save and shall show MSG-08. | F1.01 | Must | Test | BR-17, DEC-10, DEC-12 |
| FR-09 | When the user opens the Transactions tab, the system shall show the newest transactions first, grouped by day, with total income and total expense for the month being viewed. | F1.02 | Must | Test | Discovery 5.2 |
| FR-10 | The system shall allow filtering transactions by month, by Income / Expense type and by category. Message when a filter returns nothing: pending Q-15. | F1.03 | Should | Test | Discovery 5.2 |
| FR-11 | When the user searches by note, the system shall return transactions whose note partially matches, case-insensitive and accent-insensitive; if nothing is found, show MSG-27. | F1.03 | Should | Test | Discovery 5.2; decided by BA while writing the SRS |
| FR-12 | When the user edits and saves a transaction, the system shall validate it as when adding (FR-03, FR-04, FR-06, FR-15, FR-16) and show MSG-11. For a transaction created by recurring: edit only that transaction, never the recurring template. | F1.04 | Must | Test | Discovery 5.2, BR-08, BR-19 |
| FR-13 | When the user chooses "Delete" on a transaction, the system shall ask for confirmation with MSG-20; if the user chooses [Xoá], delete it permanently (no trash) and show MSG-12. For a transaction created by recurring: delete only that transaction, never the recurring template. | F1.05 | Must | Test | BR-09, DEC-04, BR-19 |
| FR-14 | The system shall allow attaching at most 1 JPG / PNG receipt photo ≤ 5MB to a transaction; wrong format or too large shows MSG-06. The photo is only stored, never sent to the AI service. | F1.06 | Could | Test | Discovery sections 3, 8 |
| FR-15 | If the user taps "Save" without choosing a category, then the system shall show MSG-03 and not save. The category must match the transaction type. | F1.07 | Must | Test | BR-02, DEC-02 |
| FR-16 | When the user switches Income ↔ Expense after choosing a category, the system shall clear the category so the user picks again. | F1.07 | Must | Test | BR-08 |
| FR-17 | When the user opens the category field, the system shall offer 3 ways: keep the AI suggestion (if any), pick an existing category of the same type, or "+ Tạo danh mục mới" (create new category) right in the form. | F1.07 | Must | Test | Discovery 5.1 |
| FR-18 | The system shall allow creating and editing custom categories on the category management screen or right in the form; name 2–30 characters, unique within the same type, otherwise show MSG-07. | F1.08 | Should | Test | Discovery 5.4, section 8 |
| FR-19 | If the account already has 50 custom categories, then the system shall block creating more and show MSG-08. | F1.08 | Should | Test | BR-17 |
| FR-20 | When the user deletes a custom category that has transactions or recurring templates, the system shall show MSG-24 to choose a replacement category (default "Khác" / Other) and move both transactions and recurring templates to it. | F1.08 | Should | Test | BR-16 |
| FR-21 | The system shall provide a default category set of 10 Expense categories and 5 Income categories. | F1.09 | Must (needed by F1.07) | Inspection | DEC-09, Discovery section 8 |
| FR-22 | The system shall allow renaming, changing the icon, hiding / unhiding default categories, and shall not allow deleting them. Hidden categories do not appear when choosing for new transactions but still show on existing transactions. | F1.09 | Should | Test | BR-15, DEC-07; decided by BA while writing the SRS |
| FR-23 | When the user creates a recurring transaction (same details as a normal transaction + cycle day / week / month / year + mode Automatic / Confirm reminder, default Confirm reminder), the system shall save the template and show MSG-13. | F1.10 | Should | Test | BR-10, DEC-05 |
| FR-24 | If the account already has 20 recurring transactions, then the system shall block creating more and show MSG-08. | F1.10 | Should | Test | BR-17 |
| FR-25 | When the due day is 29, 30 or 31 and that month has no such day, the system shall use the last day of the month as the due date. | F1.10 | Should | Test | BR-12 |
| FR-26 | When the user edits a recurring transaction, the system shall ask "This occurrence only / This and following occurrences" and not change occurrences already recorded. | F1.10 | Should | Test | BR-13, DEC-06 |
| FR-27 | When the user deletes a recurring template, the system shall ask for confirmation with MSG-26; on confirmation, delete the template, keep transactions already recorded and cancel any occurrence "Awaiting confirmation". | F1.10 | Should | Test | BR-18 |
| FR-28 | While in Automatic mode, at 8:00 a.m. on the due date the system shall record the transaction and send push notification MSG-23, even if the user does not open the app. | F1.11 | Should | Test | BR-11, Discovery 5.3 |
| FR-29 | While in Confirm reminder mode, at 8:00 a.m. on the due date the system shall send push notification MSG-22 and put that occurrence into the "Awaiting confirmation" list. | F1.11 | Should | Test | BR-11, Discovery 5.3 |
| FR-30 | When the user chooses [Ghi nhận] (Record) on a pending occurrence, the system shall create a transaction with date = due date; choosing [Bỏ qua] (Skip) creates no transaction. | F1.11 | Should | Test | BR-14, Discovery 5.3 |
| FR-31 | The system shall keep a recurring occurrence "Awaiting confirmation" until the user handles it, never cancelling it automatically. | F1.11 | Should | Test | BR-14, DEC-11 |
| FR-32 | The system shall detect repeated expenses and suggest the user create a recurring transaction. How a "repeated expense" is detected: pending Q-16. | F1.12 | Could | Demo | Discovery section 4 |

No FR for F1.13, F1.14, F1.15 (Won't).

#### Applicable business rules

| Code | Rule (summary) | Applies to | Source |
|---|---|---|---|
| BR-01 | Login required; 1 account 1 device | Section 2.3 (pending Q-01) | Discovery section 6 |
| BR-02 | Category required, same type as the transaction | FR-15 | Discovery section 6 |
| BR-04 | Record the category source of every transaction | FR-05, FR-35 | Discovery section 6 |
| BR-05 | Transaction date not in the future | FR-04, FR-12 | Discovery section 6 |
| BR-06 | Must be online to save | FR-06, FR-12, FR-13 | Discovery section 6 |
| BR-07 | Tapping "Save" repeatedly creates only 1 transaction | FR-07 | Discovery section 6 |
| BR-08 | Switching Income ↔ Expense clears the category | FR-16, FR-12 | Discovery section 6 |
| BR-09 | Deleting a transaction is permanent, always confirmed | FR-13 | Discovery section 6 |
| BR-10 | Recurring: cycle day / week / month / year; mode Automatic / Confirm reminder | FR-23 | Discovery section 6 |
| BR-11 | Record or remind at 8:00 on the due date via push notification | FR-28, FR-29 | Discovery section 6 |
| BR-12 | Due day 29–31 missing → last day of the month | FR-25 | Discovery section 6 |
| BR-13 | Editing recurring: this only / this and following; never edit recorded occurrences | FR-26 | Discovery section 6 |
| BR-14 | "Awaiting confirmation" never auto-cancels; late recording still uses the due date | FR-30, FR-31 | Discovery section 6 |
| BR-15 | Default categories can only be renamed / re-iconed / hidden, not deleted | FR-22 | Discovery section 6 |
| BR-16 | Deleting a custom category in use → move transactions and recurring templates to another category | FR-20 | Discovery section 6 |
| BR-17 | Limits: 50 custom categories, 20 recurring, 200 transactions / day | FR-08, FR-19, FR-24 | Discovery section 6 |
| BR-18 | Deleting a recurring template: confirm; keep recorded transactions; cancel occurrences "Awaiting confirmation" | FR-27 | SRS — decided by BA while writing the SRS |
| BR-19 | Editing / deleting a transaction created by recurring affects only that transaction, never the recurring template | FR-12, FR-13 | SRS — decided by BA during SRS review |

BR-03 applies in section 3.2.

#### Errors & exceptions

| # | Situation | System handling | Message | FR |
|---|---|---|---|---|
| 1 | Amount not entered | Keep form, show at the field | MSG-01 | FR-03 |
| 2 | Amount outside 1,000 – 10,000,000,000 VND | Keep form, show at the field | MSG-02 | FR-03 |
| 3 | No category chosen | Do not save | MSG-03 | FR-15 |
| 4 | Future date (add / edit) | Do not save | MSG-04 | FR-04, FR-12 |
| 5 | Connection lost when saving / editing / deleting | Do nothing, keep the data on the form | MSG-05 | FR-06, FR-12, FR-13 |
| 6 | Photo wrong format or over 5MB | Do not attach | MSG-06 | FR-14 |
| 7 | Category name duplicate or wrong length | Do not create / save | MSG-07 | FR-18 |
| 8 | Over 50 custom categories / 20 recurring / 200 transactions that day | Block creating more | MSG-08 | FR-08, FR-19, FR-24 |
| 9 | AI service over 3 seconds or errors | Skip the suggestion, saving still works | MSG-21 | FR-34 |
| 10 | "Save" tapped several times in a row | Create only 1 transaction | — | FR-07 |
| 11 | App closed while entering | No draft saved; reopening shows an empty form | — | FR-01 |
| 12 | Recurring due while the phone is off or offline | Automatic: still recorded on the right date · Reminder: stays "Awaiting confirmation" | MSG-23 / MSG-22 | FR-28, FR-29, FR-31 |
| 13 | Push notification service fails | As row 12; the user sees the result when opening the app | — | FR-28, FR-29 |
| 14 | Logged out because of login on another device | Data being entered is lost | MSG-25 | — (Q-01) |
| 15 | Deleting a custom category that has transactions / recurring templates | Move to the category the user picks | MSG-24 | FR-20 |
| 16 | Deleting a recurring template with an occurrence "Awaiting confirmation" | Cancel that occurrence, keep recorded transactions | MSG-26 | FR-27 |
| 17 | Note search returns nothing | Show empty state | MSG-27 | FR-11 |
| 18 | Filter returns nothing | Show empty state; message pending Q-15 | — | FR-10 |
| 19 | Switching Income ↔ Expense after choosing a category | Clear the category | — | FR-16 |
| 20 | Recurring due when the user already has 200 transactions that day | Pending Q-13 | — | FR-28, FR-30 |
| 21 | Recurring template uses a hidden default category | Pending Q-14 | — | FR-28, FR-29 |

### 3.2 F2 AI Categorization — Overview (F2.01 detailed)

| Code | Requirement | Function | Priority | Verification | Source |
|---|---|---|---|---|---|
| FR-33 | When the user opens an empty category field (even with no note yet), the system shall send the transaction details to the AI service and show 1 suggested category at the top of the list if received within ≤ 3 seconds. | F2.01 | Must | Test | BR-03, DEC-03 |
| FR-34 | If the AI service does not respond within 3 seconds or returns an error, then the system shall skip the suggestion, show the category list with MSG-21 and still allow saving normally. | F2.01 | Must | Test | BR-03, DEC-11 |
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

No FR for F4.03 (Won't, pending Q-06).

## 4. Non-functional requirements

| Code | Group | Requirement (measurable outcome) | Verification | Priority | Source |
|---|---|---|---|---|---|
| NFR-01 | Performance | The user finishes adding 1 transaction (from tapping "+" to seeing MSG-10) in ≤ 15 seconds. | Measured with trial users | Must | Discovery section 11 |
| NFR-02 | Performance | Transaction list and filter / search results appear in ≤ 2 seconds (proposed, pending Q-08). | Test | Should | Q-08 |
| NFR-03 | Performance | Save / edit / delete results (MSG-10, MSG-11, MSG-12) appear in ≤ 2 seconds after tapping, on a normal connection (proposed, pending Q-08). | Test | Should | Q-08 |
| NFR-04 | Availability | The app is usable 24/7; planned maintenance is announced ≥ 24 hours ahead (proposed, pending Q-09). | Operations monitoring | Should | Q-09 |
| NFR-05 | Availability | A due recurring occurrence is recorded / reminded between 8:00 and 8:15, even if the user's phone is off or offline (15-minute window: proposed, pending Q-08). | Test | Should | BR-11, Q-08 |
| NFR-06 | Security & privacy | Transactions, categories and receipt photos are visible only to the account owner. | Test | Must | Proposed while writing the SRS |
| NFR-07 | Security & privacy | Information sent to the AI service includes only what is needed to suggest / answer; no receipt photos, no name / email / phone number (exact scope: pending Q-10). | Inspection | Must | Discovery section 3, Q-10 |
| NFR-08 | Data | After the app is force-closed or the phone restarts, every transaction that showed MSG-10 is still in the list. | Test | Must | Proposed while writing the SRS |
| NFR-09 | Data | Data is kept until the user deletes the account; deleting the account removes all data within ≤ 30 days (proposed, pending Q-11). | Inspection | Should | Q-11 |
| NFR-10 | Usability | Vietnamese UI; amounts shown as `1.000.000 đ`. | Inspection | Must | Project Profile section 1; format: proposed while writing the SRS |
| NFR-11 | Compatibility | Runs on iOS and Android, the 3 latest OS versions (proposed, pending Q-12). | Test | Must | Q-12 |
| NFR-12 | Scale | Supports about 1,000 users, each with at most 200 transactions / day. | Analysis | Should | Discovery section 2 (**assumption**), BR-17 |

## 5. Data requirements

| Information group | Key information | Rules | Module |
|---|---|---|---|
| Transaction | Type, amount, date, category, category source, note, photo, recurring template it belongs to (if any), created and last edited time | BR-02, BR-04, BR-05, BR-17 | F1 |
| Category | Name, icon, type (Income / Expense), default or custom, hidden or shown | BR-15, BR-16, BR-17 | F1 |
| Recurring template | Template transaction details, cycle, mode, start date | BR-10, BR-12, BR-13, BR-18 | F1 |
| Recurring occurrence | Due date, state (Not yet due / Awaiting confirmation / Recorded / Skipped) | BR-11, BR-14 | F1 |

F2, F3, F4 read the groups above (**assumption**).

**Data diagram for the whole product** (source: [pfa-erd.en.md](../diagrams/pfa-erd.en.md)) — adds 3 groups beyond the table above: Account, Budget (Q-05), Chat message (Q-19).

```
TAI_KHOAN (Account)
 ├─1:n─ GIAO_DICH ◀──1:n── DANH_MUC (classifies)
 ├─1:n─ DANH_MUC (own set per account)
 ├─1:n─ MAU_DINH_KY ◀─1:n─ DANH_MUC (used by)
 │        └─1:n─ LAN_DINH_KY ──0..1 : 0..1── GIAO_DICH (recorded as)
 ├─1:n─ NGAN_SACH (Q-05) ◀─1:n─ DANH_MUC (limits)
 └─1:n─ TIN_NHAN_CHAT (Q-19)
```

> See details (main information of each group): [pfa-erd.en.html](../diagrams/pfa-erd.en.html)

## 6. External services

| Service | Purpose | Information sent | When no response / error | FR |
|---|---|---|---|---|
| AI service | Suggest categories (F2) | Transaction details needed to suggest; no photos (scope: Q-10) | Over 3 seconds or error → skip the suggestion, MSG-21 | FR-33, FR-34 |
| AI service | Answer questions (F4) | Question + financial data needed to answer (Q-10) `[detail later]` | `[detail later]` | FR-40, FR-41 |
| Push notification service | Remind / notify recurring transactions at 8:00 | Item name, amount | Automatic still records; Reminder stays "Awaiting confirmation" (section 3.1, row 13) | FR-28, FR-29 |

## 7. Messages

| Code | Displayed text (verbatim, Vietnamese) | English translation | When | FR |
|---|---|---|---|---|
| MSG-01 | "Vui lòng nhập số tiền" | "Please enter the amount" | Amount not entered | FR-03 |
| MSG-02 | "Số tiền phải từ 1.000 đến 10.000.000.000 đ" | "Amount must be between 1,000 and 10,000,000,000 VND" | Amount out of range | FR-03 |
| MSG-03 | "Vui lòng chọn danh mục" | "Please choose a category" | No category chosen | FR-15 |
| MSG-04 | "Không thể chọn ngày trong tương lai" | "You can't choose a future date" | Future date chosen | FR-04, FR-12 |
| MSG-05 | "Không có kết nối mạng. Vui lòng thử lại" | "No internet connection. Please try again" | Offline when saving / editing / deleting | FR-06, FR-12, FR-13 |
| MSG-06 | "Ảnh phải là JPG/PNG và không quá 5MB" | "Photo must be JPG/PNG and no larger than 5MB" | Photo wrong format or over 5MB | FR-14 |
| MSG-07 | "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" | "Category name must be 2–30 characters and not already exist" | Category name duplicate or wrong length | FR-18 |
| MSG-08 | "Bạn đã đạt giới hạn {số} {loại}" | "You have reached the limit of {number} {type}" | Over the category / recurring / daily transaction limit | FR-08, FR-19, FR-24 |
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
| MSG-27 | "Không tìm thấy giao dịch phù hợp" | "No matching transactions found" | Note search returns nothing | FR-11 |

MSG-01 → MSG-25 are taken verbatim from Expense Tracking Discovery section 9; MSG-26, MSG-27 were decided by the BA while writing the SRS.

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
| F1.02 | FR-09 | — | — |
| F1.03 | FR-10, FR-11 | — | MSG-27 |
| F1.04 | FR-12 | BR-05, BR-06, BR-08, BR-19 | MSG-04, MSG-05, MSG-11 |
| F1.05 | FR-13 | BR-06, BR-09, BR-19 | MSG-05, MSG-12, MSG-20 |
| F1.06 | FR-14 | — | MSG-06 |
| F1.07 | FR-15, FR-16, FR-17 | BR-02, BR-08 | MSG-03 |
| F1.08 | FR-18, FR-19, FR-20 | BR-16, BR-17 | MSG-07, MSG-08, MSG-24 |
| F1.09 | FR-21, FR-22 | BR-15 | — |
| F1.10 | FR-23 → FR-27 | BR-10, BR-12, BR-13, BR-17, BR-18 | MSG-08, MSG-13, MSG-26 |
| F1.11 | FR-28 → FR-31 | BR-11, BR-14 | MSG-22, MSG-23 |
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
| F4.01 | FR-40 | — | — |
| F4.02 | FR-41 | — | — |
| F4.03 | — (Won't) | — | — |

## 10. Open questions

Full project question list: [project-profile.en.md](../project-profile.en.md), section 9.

- [ ] Q-01: Which module owns login / sign-up / the 1-device rule? (affects: BR-01, MSG-25, all FRs)
- [ ] Q-05: Does Finance Analytics include budgeting? (affects: FR-39)
- [ ] Q-06: Can the AI Chatbot add transactions via chat? (affects: F4.03)
- [ ] Q-08: Performance figures — list / filter / search ≤ 2 seconds, save result ≤ 2 seconds, recurring processed within 8:00–8:15 — agreed? (affects: NFR-02, NFR-03, NFR-05)
- [ ] Q-09: Must the app be usable 24/7; how much notice for maintenance? (affects: NFR-04)
- [ ] Q-10: What information is sent to the AI service? Proposed: type, amount, note; no photos and no personal information. (affects: NFR-07, FR-33, FR-40, FR-41)
- [ ] Q-11: How long is data kept, how soon is data removed after account deletion; which Vietnamese personal data protection rules apply? (affects: NFR-09; related to Q-01)
- [ ] Q-12: Which platforms (iOS / Android) and from which OS versions? (affects: NFR-11)
- [ ] Q-13: Do transactions recorded by recurring (automatic or confirmed) count toward the 200 transactions / day limit (BR-17)? (affects: FR-28, FR-30)
- [ ] Q-14: For a recurring template using a hidden default category — is it still recorded with that category when due? (affects: FR-28, FR-29)
- [ ] Q-15: Which message when a filter returns nothing — reuse MSG-27? (affects: FR-10)
- [ ] Q-16: What counts as a "repeated expense" for suggesting a recurring transaction? (affects: FR-32)
