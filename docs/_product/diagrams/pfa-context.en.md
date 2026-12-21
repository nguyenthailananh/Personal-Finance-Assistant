---
type: diagram-context
feature: _product
status: draft
updated: 2026-12-20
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
- **Scope:** the product is 1 block (including the 8:00 scheduler); internal modules are not drawn. One arrow per pair of nodes — each exchange is detailed in the table below
- **Related:** DEC-08, BR-01, BR-03, BR-11, MSG-09, MSG-21, MSG-22, MSG-23, NFR-07, Q-01; SRS sections 2.1, 2.2, 6

```mermaid
flowchart LR
    U["User"]
    P["Personal Finance Assistant<br/>mobile app, online only"]
    AI["AI service"]
    PUSH["Push notification service"]

    U <-->|"Login, transactions, ask<br/>Reports, suggestion, answer"| P
    P <-->|"Transaction, question<br/>Suggestion, answer"| AI
    P -->|"Recurring reminder 8:00"| PUSH
    PUSH -->|"MSG-22, MSG-23"| U
```

| # | Component / arrow | Description | Related codes |
|---|---|---|---|
| 1 | User | Individual user, employed, spends daily; no administrator role | Project Profile section 3; SRS section 2.2 |
| 2 | Personal Finance Assistant | Mobile app (iOS, Android), VND only, Vietnamese UI, online only, 1 account 1 device. Includes a scheduler running at 8:00 to record / remind recurring transactions | DEC-08, BR-01, BR-11, NFR-11 |
| 3 | AI service | External service: suggests categories and answers questions — sharing 1 service for both is an `[assumption]` | Project Profile section 7; SRS sections 2.4, 6 |
| 4 | Push notification service | External service delivering recurring reminders / notices to the phone | BR-11 |
| 5 | User ↔ App | **User sends:** login (required, 1 device; logging in on a new device logs the old one out — MSG-25; owning module pending Q-01); add, edit, delete transactions, recurring transactions, categories (F1); questions to the chatbot in Vietnamese (F4). **App returns:** category suggestion (F2); reports and exported file (F3); answers (F4) | BR-01, Q-01, F1 → F4 |
| 6 | App ↔ AI service | **App sends:** type, amount, note of the transaction when the category field is empty; chatbot questions and the figures needed to answer. Never sends receipt photos, name, email, phone number. **AI service returns:** 1 suggested category, wait at most 3 seconds, on timeout or error skip it and show MSG-21; chatbot answers, on error show MSG-09 and keep the question for resending | BR-03, NFR-07, MSG-21, MSG-09, FR-33, FR-34, FR-40 → FR-42 |
| 7 | App → Push notification service | At 8:00 on a recurring transaction's due date, even if the user does not open the app; sends item name, amount. Service failure → Automatic still records, Remind stays "Awaiting confirmation" | BR-11, FR-28, FR-29, NFR-05 |
| 8 | Push notification service → User | MSG-22 (confirm reminder), MSG-23 (recorded automatically) | MSG-22, MSG-23 |

## 2. Module flow

- **Type:** module flow — opens the product block into modules, which module reads / calls which (diagram-selection.md section 1, row 1)
- **Scope:** 4 modules + Login / Account (not yet in any module); matches the ASCII in product-scope section 3. Open points of a module are written inside its node
- **Related:** BR-01, BR-03, BR-04, DEC-08, Q-01, Q-05, Q-06

```mermaid
flowchart LR
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    DN["Login / Account<br/>(Q-01)"]
    M1["F1 Expense Tracking"]
    M2["F2 AI Categorization<br/>Learns from choices [assumption]"]
    M3["F3 Finance Analytics<br/>Budget? (Q-05)"]
    M4["F4 AI Chatbot<br/>Add via chat? (Q-06)"]

    BD --> DN
    DN -->|"Logged in"| M1
    M1 <-->|"Transaction, category source<br/>1 suggestion within 3 s"| M2
    M1 -->|"Transactions, categories"| M3
    M1 -->|"Transactions"| M4
    M3 -->|"Report results"| M4
```

| # | Component / arrow | Description | Related codes |
|---|---|---|---|
| 1 | Login / Account | Common entry point of the app (black dot ● = start point); not yet in any module. No common end point — the modules are used independently | Q-01, BR-01 |
| 2 | F1 Expense Tracking | Record, view, filter, edit, delete transactions; recurring transactions; category management | F1.01 → F1.12; FR-01 → FR-32 |
| 3 | F2 AI Categorization | Suggests 1 category; learns from category source `[assumption]` | F2.01, F2.02; FR-33 → FR-35 |
| 4 | F3 Finance Analytics | Reports by period, by category; data export; budget feature pending Q-05 | F3.01 → F3.04; FR-36 → FR-39; DEC-08, Q-05 |
| 5 | F4 AI Chatbot | Answers questions from transactions and reports; keeps Q&A history; adding transactions via chat is not in this release (F4.03, Won't), pending Q-06 | F4.01 → F4.03; FR-40 → FR-43; Q-06 |
| 6 | Login → F1 | Must be logged in to use any module | BR-01 |
| 7 | F1 ↔ F2 | **F1 sends:** transaction details when the category field is empty; transactions and category source for learning `[assumption]`. **F2 returns:** 1 suggestion within 3 seconds; on timeout or error skip it, show MSG-21 | BR-03, BR-04, FR-33, FR-34, FR-35 |
| 8 | F1 → F3 | Transactions and categories; F3 only reads, never creates / edits transactions `[assumption]` | FR-36 → FR-39 |
| 9 | F1 → F4 | Transactions, to answer questions about transactions, spending; F4 only reads `[assumption]` | FR-40 |
| 10 | F3 → F4 | Report results, to answer questions about reports, trends | FR-41 |

## Open questions

- [ ] Q-01: Which module owns login / sign-up / the 1-device rule?
- [ ] Q-05: Does Finance Analytics include setting budgets by category / by month?
- [ ] Q-06: Can the AI Chatbot add transactions via chat, or only answer questions?
