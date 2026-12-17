---
type: diagram-process
feature: _product
status: draft
updated: 2026-12-17
lang: en
source: docs/_product/diagrams/pfa-process.md
sources:
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_product/srs/pfa-srs.md
---

# Personal Finance Assistant — Overall business processes

> View as diagrams: [pfa-process.en.html](pfa-process.en.html) — the HTML page has a button to download the `.bpmn` file (open in Camunda Modeler / Bizagi / bpmn.io).

Product-level overview diagrams, referenced from SRS section 2.1. Not drawn here, with reasons:

- **Edit / delete transactions, manage categories:** detailed flows of single functions — already in [expense-tracking-flows.en.md](../../expense-tracking/diagrams/expense-tracking-flows.en.md) (source for the FRD).
- **Export data (F3.03):** 1 step, no branching.
- **Input errors (MSG-01…09), the 200 transactions / day limit:** belong to the FRD; only error branches that change the course of the process are drawn here.

## 1. Record a transaction with AI suggestion

- **Type:** BPMN — overall process across 3 roles (diagram-selection.md section 1, row 2b)
- **Scope:** from the user having an income / expense until the transaction is saved and the AI service updates how it suggests
- **Related:** F1.01, F1.07, F2.01, F2.02; BR-03, BR-04; DEC-03, DEC-11; MSG-10, MSG-21; Q-01, Q-10

```bpmn
pool "Personal Finance Assistant"
lane U "User"
lane A "App"
lane AI "AI service"

U: start S "Has an income / expense"
U: user T1 "Log in (Q-01)"
U: user T2 "Enter transaction (F1.01)"
A: xor G1 "Category field empty?"
A: service T3 "Send transaction details (Q-10)"
AI: service T4 "Suggest 1 category (F2.01)"
A: xor G2 "Reply within 3 seconds?"
A: service T5 "Show suggestion at top of list"
A: service T6 "Show list with MSG-21"
A: xor G3
U: user T7 "Choose category, tap Save"
A: service T8 "Save transaction and category source"
A: and P1
A: end E1 "Saved (MSG-10)"
AI: service T9 "Learn from category source [assumption]"
AI: end E2 "Suggestions updated"

S -> T1
T1 -> T2
T2 -> G1
G1 -> T3 "Yes"
G1 -> G3 "No"
T3 -> T4
T4 -> G2
G2 -> T5 "Yes"
G2 -> T6 "No"
T5 -> G3
T6 -> G3
G3 -> T7
T7 -> T8
T8 -> P1
P1 -> E1
P1 -> T9
T9 -> E2
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | Log in | Login required, 1 device / account; which module owns it awaits Q-01 | DEC-08, BR-01, Q-01 |
| 2 | Enter transaction | Type, amount, date, note, photo; input errors handled in the FRD | F1.01 |
| 3 | Category field empty? | The AI service is asked only when the category field is empty; a filled field goes straight to choosing | BR-03, DEC-03 |
| 4 | Send transaction details | What is sent to the AI service awaits Q-10 (proposal: type, amount, note) | Q-10, NFR-07 |
| 5 | Suggest 1 category | The AI service returns 1 category | F2.01, FR-33 |
| 6 | Reply within 3 seconds? | Yes → suggestion at the top of the list. Over 3 seconds / error → list only with MSG-21, saving works as usual | FR-34, DEC-11, MSG-21 |
| 7 | Merge gateway G3 | Joins the 3 branches before choosing a category | |
| 8 | Choose category, tap Save | Keep the suggestion / pick an existing one / create a new one | F1.07, FR-17 |
| 9 | Save transaction and category source | Stores the category source so the AI service can learn | BR-04, FR-05 |
| 10 | Parallel gateway P1 | Tells the user it is saved, and at the same time sends the category source to the AI service | |
| 11 | Learn from category source | The AI service uses kept / changed suggestions to improve suggestions `[assumption]` | F2.02, FR-35 |

## 2. Recurring transactions at 8:00

- **Type:** BPMN — scheduled process across 4 roles (diagram-selection.md section 1, row 2b)
- **Scope:** from 8:00 on the due date until the transaction is recorded, skipped or still awaiting confirmation
- **Related:** F1.10, F1.11; BR-10 → BR-14; DEC-05, DEC-11; MSG-22, MSG-23

```bpmn
pool "Personal Finance Assistant"
lane SYS "System (scheduler)"
lane A "App"
lane PUSH "Push notification service"
lane U "User"

SYS: start-timer S "8:00 on the due date"
SYS: service T1 "Get due templates (BR-12)"
SYS: xor G1 "Automatic mode?"
A: service T2 "Record transaction"
PUSH: send T3 "Send MSG-23"
PUSH: end E1 "Recorded and notified"
A: service T4 "Add to Awaiting confirmation"
PUSH: send T5 "Send MSG-22"
U: user T6 "Open Awaiting confirmation list"
U: xor G2 "User's choice?"
A: service T7 "Create transaction on due date"
A: end E2 "Recorded"
U: end E3 "Not created"
U: end E4 "Kept awaiting (BR-14)"

S -> T1
T1 -> G1
G1 -> T2 "Yes"
G1 -> T4 "No"
T2 -> T3
T3 -> E1
T4 -> T5
T5 -> T6
T6 -> G2
G2 -> T7 "Record"
G2 -> E3 "Skip"
G2 -> E4 "No action"
T7 -> E2
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | 8:00 on the due date | Runs even when the user does not open the app | BR-11 |
| 2 | Get due templates | Due day 29–31 missing in the month → last day of the month | BR-12, DEC-05 |
| 3 | Automatic mode? | Mode chosen when creating the template; default is Remind to confirm | BR-10 |
| 4 | Record transaction → Send MSG-23 | Automatic: record, then let the user know | MSG-23, DEC-11 |
| 5 | Add to Awaiting confirmation → Send MSG-22 | Remind to confirm: add to the list, send a push notification | MSG-22 |
| 6 | User's choice? | [Ghi nhận] (Record) → create the transaction on the due date; [Bỏ qua] (Skip) → not created; no action → stays in the list, never auto-cancelled | BR-14, DEC-11 |

Not drawn: editing a recurring template "Chỉ lần này / Lần này và các lần sau" (This time only / This and future times) (BR-13) — detailed flow, belongs to the FRD. Related open questions: Q-13 (counts toward the 200 / day limit?), Q-14 (hidden category).

## 3. View reports and ask the chatbot

- **Type:** BPMN — overall process across 3 roles (diagram-selection.md section 1, row 2b)
- **Scope:** from the user wanting to see their finances until they have seen the report or received an answer
- **Related:** F3.01, F3.02, F4.01, F4.02; FR-36, FR-37, FR-40, FR-41; Q-05, Q-06, Q-10, Q-18

```bpmn
pool "Personal Finance Assistant"
lane U "User"
lane A "App"
lane AI "AI service"

U: start S "Wants to see their finances"
U: user T1 "Open report (F3.01, F3.02)"
A: service T2 "Build report; budget? (Q-05)"
U: xor G1 "Wants to ask more?"
U: end E1 "Report viewed"
U: user T3 "Ask chatbot (F4.01, F4.02)"
A: service T4 "Send question and data (Q-10)"
AI: service T5 "Answer the question"
A: xor G2 "Answer received?"
A: service T6 "Show the answer"
U: end E2 "Answer received"
A: service T7 "Ask to retry, keep question (Q-18)"

S -> T1
T1 -> T2
T2 -> G1
G1 -> E1 "No"
G1 -> T3 "Yes"
T3 -> T4
T4 -> T5
T5 -> G2
G2 -> T6 "Yes"
G2 -> T7 "No"
T6 -> E2
T7 -> T3
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | Open report → Build report | Total income, total expense, difference per period; spending by category. Whether budgets exist awaits Q-05 | F3.01, F3.02, FR-36, FR-37, Q-05 |
| 2 | Wants to ask more? | The user can stop at the report or ask the chatbot | |
| 3 | Ask chatbot | Ask in Vietnamese about their own transactions and reports. Whether transactions can be added via chat awaits Q-06 | F4.01, F4.02, FR-40, FR-41, Q-06 |
| 4 | Send question and data | What is sent to the AI service awaits Q-10; only the user's own data | Q-10, NFR-07 |
| 5 | Answer received? | No answer → show "chưa trả lời được, vui lòng thử lại" (cannot answer yet, please try again), keep the question so the user can resend | Q-18 |

## Open questions

- [ ] Q-01: Which module owns login / sign-up / the 1-device rule? (section 1)
- [ ] Q-05: Does Finance Analytics have a budgeting feature? (section 3)
- [ ] Q-06: Can the AI Chatbot add transactions via chat? (section 3)
- [ ] Q-10: What information is sent to the AI service? (sections 1, 3)
- [ ] Q-13: Do transactions recorded by a recurring rule count toward the 200 transactions / day limit? (section 2)
- [ ] Q-14: A recurring template uses a hidden default category — is it still recorded when due? (section 2)
- [x] Q-18: What happens when the chatbot gets no answer from the AI service? → Resolved: show "chưa trả lời được, vui lòng thử lại" (cannot answer yet, please try again), keep the question (section 3).
