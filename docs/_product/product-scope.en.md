---
type: product-scope
feature: _product
status: draft
updated: 2026-12-13
sources:
  - docs/_shared/project-profile.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
lang: en
source: product-scope.md
---

# Product Scope — Personal Finance Assistant

## 1. Summary

A mobile app that helps individual users record daily income and expenses, have them categorized by AI, view financial reports, and ask a chatbot about their own finances. VND only, online only, login required.

## 2. Modules

| Module | Purpose | Dependencies |
|---|---|---|
| Expense Tracking | Add, edit, delete income/expense transactions; recurring transactions; category management | Data foundation for the other 3 modules |
| AI Categorization | Suggest a category for a transaction when the category field is empty | Called by Expense Tracking during transaction entry |
| Finance Analytics | Income/expense reports by period and by category; data export | Reads transaction and category data |
| AI Chatbot | Answer users' questions about their own finances | Reads transaction data and report results |

## 3. End-to-end flow

```
┌──────────────┐
│ Login        │  (Q-01: which module owns it?)
└──────┬───────┘
       ▼
┌────────────────────────── EXPENSE TRACKING ──────────────────────────┐
│ Tap "+" → enter amount, income/expense, date, note, photo            │
│ Category empty? ──Yes──► call AI CATEGORIZATION (wait ≤3 seconds)    │
│        │                     │                                       │
│        No                    ▼                                       │
│        │            Show 1 suggestion → User: keep / pick / create   │
│        ▼                     │                                       │
│   Save transaction ◄─────────┘   (record category source: AI / user) │
│   + Recurring transactions (Automatic / Confirm reminder, push 8:00) │
└──────┬───────────────────────────────────────────────────────────────┘
       │ Transaction data
       ├──────────────────────────────┬────────────────────────────────┐
       ▼                              ▼                                ▼
┌─────────────────────┐  ┌──────────────────────────┐  ┌──────────────────────────┐
│ AI CATEGORIZATION   │  │ FINANCE ANALYTICS        │  │ AI CHATBOT               │
│ Learns from user    │  │ Income/expense reports   │  │ User asks in plain words │
│ corrections         │  │ by period and category;  │  │ → answers from           │
│ [assumption]        │  │ data export (DEC-08)     │  │ transactions + reports   │
│                     │  │ Budgets? (Q-05)          │  │ Add transactions by chat?│
│                     │  │                          │  │ (Q-06)                   │
└─────────────────────┘  └──────────────────────────┘  └──────────────────────────┘
```

## 4. Assumptions

- AI Categorization learns from cases where the user does not keep the suggestion and picks another category (**assumption**, not yet confirmed by the BA).

## 5. Open questions

Full list of project questions (Q-01 → Q-07, open and closed): [project-profile.en.md](../_shared/project-profile.en.md), section 9.

- [ ] Q-01: Which module owns login / sign-up / the one-device rule? (raised in the Expense Tracking Discovery Note)
- [ ] Q-05: Does Finance Analytics include budgets per category / per month?
- [ ] Q-06: Can the AI Chatbot add transactions via chat, or is it Q&A only?
