---
type: project-profile
feature: _shared
status: draft
updated: 2026-12-22
sources:
  - docs/_product/product-scope.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
lang: en
source: project-profile.md
---

# Project Profile — Personal Finance Assistant

## 1. Product overview

| | |
|---|---|
| **Name** | Personal Finance Assistant |
| **Type** | AI-assisted personal finance management app |
| **Platform** | Mobile app |
| **Market** | Vietnam |
| **Currency** | VND only |
| **UI language** | Vietnamese |

## 2. Market problem

- Individual users cannot keep track of their spending; by the end of the month they do not know where the money went.
- Manual tracking (notebook, Excel) is effortful and easy to forget, so it is usually abandoned after a few days — not enough data to see spending habits.
- Categorizing each expense by hand is the most off-putting step of data entry.

## 3. Target users

| User group | Called in documents | Characteristics | Main need |
|---|---|---|---|
| Individual user | "người dùng" / "user" | Employed, monthly income, small daily spending; not a household business or company | Record income/expenses quickly, know where the money goes, get hints to spend more sensibly |

- **Expected scale:** about 1,000 users (assumption).
- No admin role in the current scope.

## 4. Differentiators

- **AI suggests a category during entry** — removes the most off-putting step; the user only keeps or changes the suggestion.
- **Finance Q&A chatbot in Vietnamese** — ask in plain words instead of reading reports.
- **Fast entry:** target ≤ 15 seconds per transaction; recurring transactions recorded automatically.

## 5. Modules

| Module | Description |
|---|---|
| Expense Tracking | Add, view, edit, delete income/expense transactions; recurring transactions; category management |
| AI Categorization | Suggest a category when the category field is empty |
| Finance Analytics | Income/expense reports by period and by category; data export |
| AI Chatbot | Answer users' questions about their own finances |

End-to-end flow between modules: [product-scope.en.md](product-scope.en.md).

## 6. General constraints

| Constraint | Source |
|---|---|
| Login required; each account used on 1 device only | DEC-08, BR-01 (Expense Tracking) |
| Online only, no offline mode | DEC-08 |
| VND only, no multiple currencies | Expense Tracking Discovery |
| Mobile app only | Expense Tracking Discovery |

## 7. External services

| Service | Purpose |
|---|---|
| AI service | Suggest transaction categories (AI Categorization); answer questions (AI Chatbot) |
| Push notification service | Recurring transaction reminders / notices at 8:00 |

## 8. Competitors

Reference prices as of the research date (2026-12-13); they may vary by region and promotion.

| Product | Market | Strengths | Monetization | Source |
|---|---|---|---|---|
| Sổ Thu Chi MISA (MISA MoneyKeeper) | Vietnam | Local app, Vietnamese UI, bank balance sync | Free + Premium: 25,000 VND/month, 149,000 VND/year, 699,000 VND lifetime | [App Store VN](https://apps.apple.com/vn/app/s%E1%BB%95-thu-chi-misa-qu%E1%BA%A3n-l%C3%BD-ti%E1%BB%81n/id865818973?l=vi), [moneykeeper.misa.vn](https://moneykeeper.misa.vn/) |
| Money Lover | Vietnam + international | Recurring transactions recorded automatically; create a category during entry; delete with confirmation | Free + Premium (lifetime USD 19.99 on the US App Store; 14-day trial) | [App Store](https://apps.apple.com/us/app/id486312413?l=en-us), [Help Center](https://moneylover.zendesk.com/hc/en-us/articles/35836986998809-Premium-Main-features-and-purchase-instructions) |
| Wallet by BudgetBakers | International | Recurring Automatic / Manual; detects repeating entries | Free (limited) + Premium monthly / yearly / lifetime; prices vary by region — current price not verified | [Support](https://support.budgetbakers.com/hc/en-us/articles/7151349344018), [TechRadar](https://www.techradar.com/reviews/wallet-finance-management) |
| YNAB | International (mainly US) | Budgeting method; recurring edits affect future occurrences only | Subscription: USD 14.99/month or USD 109/year; 34-day trial | [Penny Hoarder](https://www.thepennyhoarder.com/budgeting/ynab-review/), [Costbench](https://costbench.com/software/personal-finance/ynab/) |
| Quicken | International (mainly US) | Edit recurring "this occurrence only / this and future" | Subscription: Classic USD 47.88–131.88/year by tier (2024 price list); Simplifi USD 71.88/year list price | [Quicken 2024 Price Change](https://quicken.com/support/2024-quicken-price-change), [Capterra](https://capterra.com/p/151854/Quicken/pricing/) |
| Copilot Money | US (iOS) | AI categorization that learns from user corrections | Subscription; sources conflict (USD 95/year on the App Store, USD 109/year in some 2026 articles) — not verified | [App Store](https://apps.apple.com/us/app/id1447330651), [Penny Hoarder](https://www.thepennyhoarder.com/budgeting/budgeting-copilot-money-review/) |
| Monarch Money | US | AI reads receipts / orders to assign categories; one plan shared by 2 people | Subscription: USD 14.99/month or USD 99.99/year | [monarch.com/pricing](https://monarch.com/pricing), [Costbench](https://costbench.com/compare/monarch-money-vs-copilot-money/) |

**Observations:**
- Vietnamese apps (MISA, Money Lover) use a **free + Premium** model at low prices (MISA 149,000 VND/year). US apps are mostly **subscription-only**, around USD 95–110/year.
- AI transaction categorization is currently mainly found in US apps (Copilot, Monarch); the two Vietnamese apps in the table do not appear to emphasize it (not fully verified).

## 9. Project-level open questions

Tracker of every open question in the project (numbered continuously). Details live in the document named in the "Raised in" column.

| Code | Question | Status | Raised in | Outcome |
|---|---|---|---|---|
| Q-01 | Which module owns login / sign-up / the one-device rule? | Open | [Expense Tracking Discovery](../expense-tracking/discovery/expense-tracking-discovery.en.md) | |
| Q-02 | What is the default category set? | Closed | [Expense Tracking Discovery](../expense-tracking/discovery/expense-tracking-discovery.en.md) | DEC-09 |
| Q-03 | What AI suggestion keep-rate counts as good? | Closed | [Expense Tracking Discovery](../expense-tracking/discovery/expense-tracking-discovery.en.md) | ≥ 70% (success metric) |
| Q-04 | Is there a daily transaction limit? | Closed | [Expense Tracking Discovery](../expense-tracking/discovery/expense-tracking-discovery.en.md) | DEC-10, BR-17 |
| Q-05 | Does Finance Analytics include budgets per category / per month? | Open | [Product Scope](product-scope.en.md) | |
| Q-06 | Can the AI Chatbot add transactions via chat, or is it Q&A only? | Open | [Product Scope](product-scope.en.md) | |
| Q-07 | Which monetization model does the app use (fully free / free + Premium / subscription)? | Open | Project Profile | |
| Q-08 | Performance figures (list / filter / search ≤ 2 seconds, save result ≤ 2 seconds, recurring processed within 8:00–8:15) — agreed? | Closed | [SRS](srs/pfa-srs.en.md) | All 3 figures agreed — NFR-02, NFR-03, NFR-05 (BA decided 2026-12-17) |
| Q-09 | Must the app be usable 24/7; how much notice for maintenance? | Closed | [SRS](srs/pfa-srs.en.md) | 24/7, maintenance announced ≥ 24 hours ahead — NFR-04 (BA decided 2026-12-17) |
| Q-10 | What information is sent to the AI service (proposed: type, amount, note; no photos and no personal information)? | Closed | [SRS](srs/pfa-srs.en.md) | Type, amount, note; chat question + figures needed to answer; no photos or personal information — NFR-07 (BA decided 2026-12-17) |
| Q-11 | How long is data kept, how soon is data removed after account deletion; which Vietnamese personal data protection rules apply? | Open | [SRS](srs/pfa-srs.en.md) | Partly decided: deleting the account removes all data within ≤ 30 days (NFR-09); the applicable legal rules remain open |
| Q-12 | Which platforms (iOS / Android) and from which OS versions? | Closed | [SRS](srs/pfa-srs.en.md) | iOS and Android, the 3 latest OS versions — NFR-11 (BA decided 2026-12-17) |
| Q-13 | Do transactions recorded by recurring count toward the 200 transactions / day limit (BR-17)? | Closed | [SRS](srs/pfa-srs.en.md) | Not counted — BR-17, FR-08 (BA decided 2026-12-17) |
| Q-14 | For a recurring template using a hidden default category — is it still recorded with that category when due? | Closed | [SRS](srs/pfa-srs.en.md) | Still recorded with that category — FR-22 (BA decided 2026-12-17) |
| Q-15 | Which message when a filter returns nothing — reuse MSG-27? | Closed | [SRS](srs/pfa-srs.en.md) | Reuse MSG-27 — FR-10 (BA decided 2026-12-17) |
| Q-16 | What counts as a "repeated expense" for suggesting a recurring transaction? | Open | [SRS](srs/pfa-srs.en.md) | |
| Q-17 | Does deleting a custom category with no transactions / recurring templates ask for confirmation? (proposed: yes, like MSG-20) | Closed | [Expense Tracking user flow](../expense-tracking/diagrams/expense-tracking-userflow.en.md) | Yes, confirm with MSG-28 — FR-20 (BA decided 2026-12-17) |
| Q-18 | What does the app do when the chatbot gets no answer from the AI service? | Closed | [SRS](srs/pfa-srs.en.md) (FR-42, MSG-09) | Show "chưa trả lời được, vui lòng thử lại" (cannot answer yet, please try again), keep the question to resend (BA decided 2026-12-17) |
| Q-19 | Does the chatbot store Q&A history? | Closed | [SRS](srs/pfa-srs.en.md) (FR-43) | Yes, stored per account for review; retention per Q-11 (BA decided 2026-12-17) |
| Q-20 | When editing a recurring template changes the cycle, mode or start date, is "This occurrence only / This and following occurrences" asked? (proposed: don't ask, apply from the next occurrence) | Closed | [Expense Tracking FRD](../expense-tracking/frd/expense-tracking-frd.en.md) (F1.10) | Don't ask; applies to occurrences not yet due, the pending occurrence stays, the next one is recalculated with the new cycle — FR-26, BR-13 (BA decided 2026-12-21) |
| Q-21 | The month being viewed has no transactions but the account has transactions in other months — what does the list show? (proposed: empty list, totals 0 đ, no message) | Closed | [Expense Tracking FRD](../expense-tracking/frd/expense-tracking-frd.en.md) (F1.02) | Empty list, income / expense totals 0 đ, no message — FR-09 (BA decided 2026-12-21) |
| Q-22 | A recurring template whose start date is today but created after 8:00 — is the first occurrence today or the next period? | Closed | [Expense Tracking FRD](../expense-tracking/frd/expense-tracking-frd.en.md) (F1.10, F1.11) | The first occurrence is today, handled as soon as the template is saved (Automatic: recorded; Confirm reminder: "Awaiting confirmation"), no push notification — FR-23, FR-28, FR-29 (BA decided 2026-12-21) |
| Q-24 | Where is the month being viewed changed — only in the Filter (SCR-05), or also via ‹ › month buttons directly on SCR-01? (proposed: Filter only) | Open | [Expense Tracking wireframe](../expense-tracking/wireframes/expense-tracking-flow-2.en.md) (SCR-01) | |
| Q-25 | Does the category filter allow one or several categories? Does the category list change with the Income / Expense type selected? (proposed: several; show only categories of that type, "All" shows both groups) | Open | [Expense Tracking wireframe](../expense-tracking/wireframes/expense-tracking-flow-2.en.md) (SCR-05) | |
| Q-26 | Should the "Lọc" (Filter) button show the number of active conditions, e.g. "Lọc (2)"? (proposed: yes) | Open | [Expense Tracking wireframe](../expense-tracking/wireframes/expense-tracking-flow-2.en.md) (SCR-01) | |
| Q-27 | Does the filter have a "Xoá lọc" (Clear filter) button to reset to default? (proposed: yes, not applied until "Áp dụng" is tapped) | Open | [Expense Tracking wireframe](../expense-tracking/wireframes/expense-tracking-flow-2.en.md) (SCR-05) | |
