---
type: diagram-context
feature: _product
status: draft
updated: 2026-12-17
lang: en
source: docs/_product/diagrams/pfa-context.md
sources:
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/_product/srs/pfa-srs.md
---

# Personal Finance Assistant — Context

> View as diagram: [pfa-context.en.html](pfa-context.en.html)

## 1. Context

- **Type:** context — which users and external services the product sits between, and what they exchange (diagram-selection.md section 1, row 1)
- **Scope:** the product is 1 block; internal modules are not drawn
- **Related:** DEC-08, BR-01, BR-03, BR-11, MSG-22, MSG-23, Q-01, Q-10; SRS sections 2.1, 2.2, 6

```mermaid
flowchart LR
    U["User"]
    P["Personal Finance Assistant<br/>mobile app, online only"]
    AI["AI service"]
    PUSH["Push notification service"]

    U -->|"Log in<br/>1 device (Q-01)"| P
    U -->|"Add, edit, delete<br/>transactions"| P
    U -->|"Ask the chatbot"| P
    P -->|"Category suggestion, reports<br/>answers, exported file"| U
    P -->|"Transaction details<br/>(Q-10)"| AI
    AI -->|"1 suggested category<br/>within 3 seconds"| P
    P -->|"Question and data<br/>needed to answer [assumption]"| AI
    AI -->|"Answer"| P
    P -->|"Recurring reminder / notice<br/>at 8:00"| PUSH
    PUSH -->|"MSG-22, MSG-23"| U
```

| # | Component / arrow | Description | Related codes |
|---|---|---|---|
| 1 | User | Individual user, employed, spends daily; no administrator role | Project Profile section 3 |
| 2 | Personal Finance Assistant | Mobile app, VND only, Vietnamese UI, online only, 1 account 1 device | DEC-08, BR-01 |
| 3 | AI service | External service: suggests categories and answers questions — sharing 1 service for both is an `[assumption]` | Project Profile section 7 |
| 4 | Push notification service | External service delivering recurring reminders / notices to the phone | BR-11 |
| 5 | User → App: Log in | Login required; logging in on a new device logs the old one out (MSG-25); owning module not decided | BR-01, Q-01 |
| 6 | User → App: Add, edit, delete transactions | Includes recurring transactions and categories | F1 |
| 7 | User → App: Ask the chatbot | Asks in Vietnamese about their own finances | F4 |
| 8 | App → User | Category suggestion (F2), reports and exported file (F3), answers (F4) | F2, F3, F4 |
| 9 | App → AI service: Transaction details | Sent when the category field is empty; no receipt photos; scope of information sent pending Q-10 | BR-03, NFR-07, Q-10 |
| 10 | AI service → App: 1 suggestion | Wait at most 3 seconds; on timeout or error skip it and show MSG-21 | BR-03, MSG-21 |
| 11 | App → AI service: Question and data | Data needed to answer chatbot questions — `[assumption]`, detail later | FR-40, FR-41, Q-10 |
| 12 | AI service → App: Answer | Handling when the service fails: detail later | FR-40, FR-41 |
| 13 | App → Push notification service | At 8:00 on the due date, even if the user does not open the app | BR-11 |
| 14 | Push notification service → User | MSG-22 (confirm reminder), MSG-23 (recorded automatically) | MSG-22, MSG-23 |

## 2. Module flow

- **Type:** module flow — opens the product block into modules, which module reads / calls which (diagram-selection.md section 1, row 1)
- **Scope:** 4 modules + Login / Account (not yet in any module); matches the ASCII in product-scope section 3
- **Related:** BR-03, BR-04, DEC-08, Q-01, Q-05, Q-06

```mermaid
flowchart LR
    DN["Login / Account<br/>(Q-01)"]
    M1["F1 Expense Tracking"]
    M2["F2 AI Categorization"]
    M3["F3 Finance Analytics<br/>Budget? (Q-05)"]
    M4["F4 AI Chatbot"]

    DN -->|"User logged in"| M1
    M1 -->|"Transaction when the<br/>category field is empty"| M2
    M2 -->|"1 suggestion within 3 seconds<br/>skipped on timeout"| M1
    M1 -->|"Transactions and category source<br/>for learning [assumption]"| M2
    M1 -->|"Transactions and categories"| M3
    M3 -->|"Report results"| M4
    M1 -->|"Transactions"| M4
    M4 -.->|"Add transactions via chat?<br/>(Q-06)"| M1
```

| # | Component / arrow | Description | Related codes |
|---|---|---|---|
| 1 | Login / Account | Common entry point of the app; not yet in any module | Q-01, BR-01 |
| 2 | F1 Expense Tracking | Record, view, filter, edit, delete transactions; recurring transactions; category management | F1.01 → F1.12 |
| 3 | F2 AI Categorization | Suggests 1 category; learns from the category source `[assumption]` | F2.01, F2.02 |
| 4 | F3 Finance Analytics | Reports by period and category; data export; budgeting pending Q-05 | F3.01 → F3.04, DEC-08, Q-05 |
| 5 | F4 AI Chatbot | Answers questions based on transactions and reports `[assumption]` | F4.01, F4.02 |
| 6 | Login → F1 | Login required before using the modules | BR-01 |
| 7 | F1 → F2: Transaction when the category field is empty | Sends transaction details to ask for a suggestion | BR-03, FR-33 |
| 8 | F2 → F1: 1 suggestion | Within 3 seconds; on timeout or error skipped, MSG-21 shown | BR-03, FR-34 |
| 9 | F1 → F2: Transactions and category source | To improve suggestions — `[assumption]` | BR-04, FR-35 |
| 10 | F1 → F3: Transactions and categories | F3 only reads, never creates / edits transactions `[assumption]` | FR-36 → FR-39 |
| 11 | F3 → F4: Report results | To answer questions about reports and trends `[assumption]` | FR-41 |
| 12 | F1 → F4: Transactions | To answer questions about transactions and spending `[assumption]` | FR-40 |
| 13 | F4 → F1: Add transactions via chat (dashed) | Not in this release (F4.03, Won't); whether to build it pending Q-06 | F4.03, Q-06 |

## Open questions

- [ ] Q-01: Which module owns login / sign-up / the 1-device rule?
- [ ] Q-05: Does Finance Analytics include budgeting by category / month?
- [ ] Q-06: Can the AI Chatbot add transactions via chat, or only answer questions?
- [ ] Q-10: What information is sent to the AI service?
