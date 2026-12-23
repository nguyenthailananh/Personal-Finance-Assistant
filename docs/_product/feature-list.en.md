---
type: feature-list
feature: _product
status: draft
updated: 2026-12-23
sources:
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
lang: en
source: feature-list.md
---

# Feature List — Personal Finance Assistant

## 1. Summary

| Module | Functions | Must | Should | Could | Won't |
|---|---|---|---|---|---|
| F1 Expense Tracking | 15 | 5 | 5 | 2 | 3 |
| F2 AI Categorization | 2 | 1 | 1 | 0 | 0 |
| F3 Finance Analytics | 4 | 2 | 1 | 1 | 0 |
| F4 AI Chatbot | 3 | 0 | 2 | 0 | 1 |
| **Total** | **24** | **8** | **9** | **3** | **4** |

Login / Account has no function code yet — waiting for Q-01 to decide which module owns it.

## 2. Function tree

```
Personal Finance Assistant
├── F1 Expense Tracking
│   ├── Transactions
│   │   ├── F1.01 Add an income/expense transaction
│   │   ├── F1.02 View the transaction list
│   │   ├── F1.03 Filter / search transactions
│   │   ├── F1.04 Edit a transaction
│   │   ├── F1.05 Delete a transaction
│   │   └── F1.06 Attach a receipt photo
│   ├── Categories
│   │   ├── F1.07 Choose a category for a transaction
│   │   ├── F1.08 Manage custom categories
│   │   └── F1.09 Customize default categories
│   ├── Recurring transactions
│   │   ├── F1.10 Create / edit a recurring transaction
│   │   ├── F1.11 Confirm / skip a due recurring occurrence
│   │   └── F1.12 Suggest a recurring transaction from repeating expenses
│   └── Out of scope this time
│       ├── F1.13 Use multiple currencies
│       ├── F1.14 Use without a network connection
│       └── F1.15 Use on multiple devices at once
├── F2 AI Categorization
│   ├── F2.01 Suggest a category during entry
│   └── F2.02 Learn from user choices                       [assumption]
├── F3 Finance Analytics                                    [assumption]
│   ├── F3.01 Income/expense report by period
│   ├── F3.02 Report by category
│   ├── F3.03 Export data                                   (DEC-08)
│   └── F3.04 Set budgets per category                      (Q-05)
└── F4 AI Chatbot                                           [assumption]
    ├── F4.01 Q&A about transactions, spending
    ├── F4.02 Q&A about reports, trends
    └── F4.03 Add transactions via chat                     (Q-06)
```

## 3. Function table

| Code | Function | Short description | Group | Priority | Depends on | Basis | Status |
|---|---|---|---|---|---|---|---|
| F1.01 | Add an income/expense transaction | Record an income or expense: type, amount, date, note | Transactions | Must | — | Discovery section 4, 5.1 | Active |
| F1.02 | View the transaction list | Newest first, grouped by day, with the month's total income / expense | Transactions | Must | F1.01 | Discovery section 4, 5.2 | Active |
| F1.03 | Filter / search transactions | Filter by month, Income/Expense, category; search by note | Transactions | Should | F1.02 | Discovery section 4, 5.2 | Active |
| F1.04 | Edit a transaction | Edit a saved transaction | Transactions | Must | F1.01 | Discovery section 4; BR-08 | Active |
| F1.05 | Delete a transaction | Permanently delete a transaction after confirmation | Transactions | Must | F1.01 | BR-09, DEC-04 | Active |
| F1.06 | Attach a receipt photo | Attach 1 receipt photo to a transaction | Transactions | Could | F1.01 | Discovery section 4, 8 | Active |
| F1.07 | Choose a category for a transaction | Mandatory category: keep AI suggestion / pick existing / create new | Categories | Must | F1.01 | BR-02, DEC-02 | Active |
| F1.08 | Manage custom categories | Create, edit, delete one's own categories | Categories | Should | — | BR-16, BR-17 | Active |
| F1.09 | Customize default categories | Rename, re-icon, hide default categories | Categories | Should | — | BR-15, DEC-07 | Active |
| F1.10 | Create / edit a recurring transaction | Create a template on a cycle, Automatic or Confirm reminder | Recurring transactions | Should | F1.07 | BR-10 → BR-13, DEC-05, DEC-06 | Active |
| F1.11 | Confirm / skip a due recurring occurrence | Record or skip an occurrence awaiting confirmation | Recurring transactions | Should | F1.10 | BR-14, DEC-11 | Active |
| F1.12 | Suggest a recurring transaction from repeating expenses | The app detects repeating items and suggests a recurring transaction | Recurring transactions | Could | F1.10 | Discovery section 4 | Active |
| F1.13 | Use multiple currencies | Record transactions in currencies other than VND | Out of scope | Won't | — | Discovery section 4 | Active |
| F1.14 | Use without a network connection | Enter and save transactions offline | Out of scope | Won't | — | DEC-08 | Active |
| F1.15 | Use on multiple devices at once | One account logged in on several devices | Out of scope | Won't | — | DEC-08, BR-01 | Active |
| F2.01 | Suggest a category during entry | AI suggests 1 category when the category field is empty | Suggestion | Must | F1.01 | BR-03, DEC-03 | Active |
| F2.02 | Learn from user choices | AI uses whether the user kept / changed a suggestion to improve | Suggestion | Should | F2.01 | BR-04; `[assumption]` | Active |
| F3.01 | Income/expense report by period | Total income, expense, difference by month / period | Reports | Must | F1.01 | `[assumption]` | Active |
| F3.02 | Report by category | Spending broken down by category | Reports | Must | F1.07 | `[assumption]` | Active |
| F3.03 | Export data | Export transactions to a file | Data | Should | F1.01 | DEC-08; priority `[assumption]` | Active |
| F3.04 | Set budgets per category | Set spending limits per category / month | Budgets | Could | F1.07 | `[assumption]`, pending Q-05 | Active |
| F4.01 | Q&A about transactions, spending | Ask in plain words about recorded items | Q&A | Should | F1.01 | `[assumption]` | Active |
| F4.02 | Q&A about reports, trends | Ask in plain words about report figures and spending trends | Q&A | Should | F3.01 | `[assumption]` | Active |
| F4.03 | Add transactions via chat | Record a transaction with a chat sentence | Q&A | Won't | F1.01 | `[assumption]`, pending Q-06 | Active |

## 4. Documentation progress

| Code | Discovery | SRS | Wireframe | User Story | FRD | Test case |
|---|---|---|---|---|---|---|
| F1.01 | ✅ | ✅ | | ✅ | ✅ | ◐ |
| F1.02 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.03 | ✅ | ✅ | | ◐ | ✅ | ◐ |
| F1.04 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.05 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.06 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.07 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.08 | ✅ | ✅ | | ✅ | ✅ | ◐ |
| F1.09 | ✅ | ✅ | | ✅ | ✅ | ◐ |
| F1.10 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.11 | ✅ | ✅ | | ✅ | ✅ | ✅ |
| F1.12 | ✅ | ◐ | | ◐ | ◐ | |
| F1.13 | ✅ | | | | | |
| F1.14 | ✅ | | | | | |
| F1.15 | ✅ | | | | | |
| F2.01 | ✅ | ✅ | | ✅ | ✅ | ◐ |
| F2.02 | | ◐ | | | | |
| F3.01 | | ◐ | | | | |
| F3.02 | | ◐ | | | | |
| F3.03 | | ◐ | | | | |
| F3.04 | | ◐ | | | | |
| F4.01 | | ◐ | | | | |
| F4.02 | | ◐ | | | | |
| F4.03 | | | | | | |

User Story: [expense-tracking-userstories.en.md](../expense-tracking/userstories/expense-tracking-userstories.en.md) (includes F2.01). F1.12 ◐ because FR-32 has no story yet (awaits Q-16).

FRD: [expense-tracking-frd.en.md](../expense-tracking/frd/expense-tracking-frd.en.md) (includes F2.01). F1.12 ◐ because it is not specified (FR-32 awaits Q-16).

Test case: [expense-tracking-testcases.en.md](../expense-tracking/test/testcases/expense-tracking-testcases.en.md) — F1.01 → F1.11, F2.01 (TC-001 → TC-149). ◐ = some TCs not ready yet (see the To supply table).

## 5. User journey

| Step | What the user does | Functions |
|---|---|---|
| 1 | Log in to the app | — (pending Q-01) |
| 2 | Record an expense / income right away, choose a category (with AI suggestion), optionally snap the receipt | F1.01, F1.07, F2.01, F2.02, F1.06 |
| 3 | Set up fixed items (rent, salary…), confirm them when due | F1.10, F1.11 |
| 4 | Review the list, filter by month / category, edit or delete mistakes | F1.02, F1.03, F1.04, F1.05 |
| 5 | Arrange categories to fit one's habits | F1.08, F1.09 |
| 6 | At month end, view income/expense reports, export data when needed | F3.01, F3.02, F3.03 |
| 7 | Ask the chatbot, e.g. "how much did I spend on food this month?" | F4.01, F4.02 |

Not in the journey: F1.12, F3.04 (Could) and the Won't functions.

## 6. Assumptions & open questions

**Assumptions:**
- The functions of F3 Finance Analytics, F4 AI Chatbot and F2.02 are **assumptions** — these modules have no Discovery Note yet.
- The priorities of F3 and F4 are proposals, not yet decided through a Discovery Note (**assumption**).

Full list of project questions: [project-profile.en.md](project-profile.en.md), section 9.

- [ ] Q-01: Which module owns login / sign-up / the one-device rule? — no function code for Account yet
- [ ] Q-05: Does Finance Analytics include budgets? — affects F3.04
- [ ] Q-06: Can the AI Chatbot add transactions via chat? — affects F4.03
