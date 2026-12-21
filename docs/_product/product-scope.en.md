---
type: product-scope
feature: _product
status: draft
updated: 2026-12-13
sources:
  - docs/_product/project-profile.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
lang: en
source: product-scope.md
---

# Product Scope — Personal Finance Assistant

## 1. Summary

Personal Finance Assistant is a mobile app that helps individual users record daily income and expenses, get AI category suggestions during entry, view financial reports and ask a Vietnamese-language chatbot about their own finances. VND only, login required, one device per account, online only (DEC-08).

## 2. Modules

| Module | Purpose | Dependencies | Basis |
|---|---|---|---|
| Expense Tracking | Add, view, filter, edit, delete income/expense transactions; recurring transactions; category management | Calls AI Categorization when the category field is empty | Expense Tracking Discovery Note |
| AI Categorization | Suggest 1 category for a transaction within 3 seconds; learn from the category source (user kept or changed the suggestion) | Reads transaction details and category source from Expense Tracking | BR-03, BR-04; the "learning" part is `[assumption]` |
| Finance Analytics | Income/expense reports by period and category; data export; budgets? (Q-05) | Reads transactions and categories from Expense Tracking | DEC-08 (data export); the rest `[assumption]` |
| AI Chatbot | Answer users' questions about their own finances; add transactions via chat? (Q-06) | Reads transactions (Expense Tracking) and report results (Finance Analytics) | `[assumption]` |

Login / Account does not yet belong to any module (Q-01) — it is the app's common entry point.

## 3. End-to-end flow

```
┌──────────────────────┐
│ Login / Account      │  (Q-01: which module?)
│ 1 device / account   │  DEC-08
└──────────┬───────────┘
           ▼
┌──────────────────────────── EXPENSE TRACKING ────────────────────────────┐
│ Tap "+" → enter type, amount, date, note, photo                          │
│ Category empty? ──Yes──► [send transaction details] ──► AI CATEGORIZATION │
│                     ◄── [1 suggestion, ≤3 s; timeout → skip] ────────────┘│
│ User: keep suggestion / pick existing / create → Save + category source   │
│ Recurring: auto-record / confirm reminder at 8:00 (push notification)     │
└──────────┬──────────────────────────────┬────────────────────────────────┘
           │ [transactions + category      │ [transactions + categories]
           │  source]                      │
           ▼                               ▼
┌──────────────────────┐        ┌───────────────────────────┐
│ AI CATEGORIZATION    │        │ FINANCE ANALYTICS         │
│ Learns from user     │        │ Reports by period,        │
│ changes [assumption] │        │ category; export (DEC-08) │
└──────────────────────┘        │ Budgets? (Q-05)           │
                                └─────────────┬─────────────┘
                                              │ [report results]
           ┌──────────────────────────────────┘
           ▼
┌──────────────────────────────────────────────┐
│ AI CHATBOT                                   │
│ User asks in plain words → answers from      │◄── [transactions] ── Expense Tracking
│ transactions + reports [assumption]          │
│ Add transactions via chat? (Q-06)            │
└──────────────────────────────────────────────┘
```

> View as diagram: [pfa-context.en.html](diagrams/pfa-context.en.html) — section 2 (Module flow)

## 4. Assumptions

- AI Categorization learns from cases where the user does not keep the suggestion and picks another category (**assumption**).
- Finance Analytics and AI Chatbot only **read** data written by Expense Tracking and do not create / edit transactions — unless Q-06 is answered yes (**assumption**).
- AI Categorization and AI Chatbot share one external AI service (**assumption**).
- AI Categorization, Finance Analytics, AI Chatbot have no Discovery Note yet — described at main-function level (**assumption**).

## 5. Open questions

Full list of project questions (open and closed): [project-profile.en.md](project-profile.en.md), section 9.

- [ ] Q-01: Which module owns login / sign-up / the one-device rule? (raised in the Expense Tracking Discovery Note)
- [ ] Q-05: Does Finance Analytics include budgets per category / per month?
- [ ] Q-06: Can the AI Chatbot add transactions via chat, or is it Q&A only?
