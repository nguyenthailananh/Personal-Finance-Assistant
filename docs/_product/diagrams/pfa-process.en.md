---
type: diagram-process
feature: _product
status: draft
updated: 2026-12-20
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
- **Input errors (MSG-01 → MSG-04, MSG-06 → MSG-08), the 200 transactions / day limit:** belong to the FRD; only error branches that change the course of the process are drawn here.

## 1. Record a transaction with AI suggestion

- **Type:** BPMN — overall process across 3 roles (diagram-selection.md section 1, row 2b)
- **Scope:** from the user having an income / expense until the transaction is saved (and the AI service updates how it suggests), or cannot be saved because the network is lost
- **Related:** F1.01, F1.07, F2.01, F2.02; FR-05, FR-06, FR-17, FR-33 → FR-35; BR-03, BR-04, BR-06; DEC-03, DEC-11; MSG-05, MSG-10, MSG-21; NFR-07; Q-01

```bpmn
pool "Personal Finance Assistant"
lane U "User"
lane A "App"
lane AI "AI service"

U: start S "Has an income / expense"
U: user T1 "Log in (Q-01)"
U: user T2 "Enter transaction (F1.01)"
A: xor G1 "Category field empty?"
A: service T3 "Send type, amount, note"
AI: service T4 "Suggest 1 category (F2.01)"
A: xor G2 "Answer within 3 seconds?"
A: service T5 "Show suggestion at top"
A: service T6 "Show list with MSG-21"
A: xor G3
U: user T7 "Pick category, tap Save"
A: xor G4 "Online?"
A: end E3 "Not saved, show MSG-05"
A: service T8 "Save transaction and source"
A: and P1
A: end E1 "Saved (MSG-10)"
AI: service T9 "Learn from source [assumption]"
AI: end E2 "Suggestion model updated"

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
T7 -> G4
G4 -> T8 "Yes"
G4 -> E3 "No"
T8 -> P1
P1 -> E1
P1 -> T9
T9 -> E2
```

| # | Step / component | Description | Related codes |
|---|---|---|---|
| 1 | Log in | Login required, 1 device / account; owning module pending Q-01 | DEC-08, BR-01, Q-01 |
| 2 | Enter transaction | Type, amount, date, note, photo; input errors handled in the FRD | F1.01, FR-01 → FR-04 |
| 3 | Category field empty? | Ask the AI service only when the category field is empty; field already filled → go straight to picking | BR-03, DEC-03 |
| 4 | Send type, amount, note | Only type, amount, note are sent; never receipt photos, name, email, phone number | NFR-07 |
| 5 | Suggest 1 category | The AI service returns 1 category | F2.01, FR-33 |
| 6 | Answer within 3 seconds? | Yes → suggestion at the top of the list. Over 3 seconds / error → show the list with MSG-21 only, saving still works | FR-34, DEC-11, MSG-21 |
| 7 | Merge gateway G3 | Merges 3 branches before picking the category | |
| 8 | Pick category, tap Save | Keep suggestion / pick existing / create new | F1.07, FR-17 |
| 9 | Online? | Network lost → not saved, form data kept, show MSG-05 | BR-06, FR-06, MSG-05 |
| 10 | Save transaction and source | Saved with the category source so the AI service can learn | BR-04, FR-05 |
| 11 | Parallel gateway P1 | Confirms the save to the user while sending the category source to the AI service | |
| 12 | Learn from source | The AI service uses kept / changed suggestions to improve suggestions `[assumption]` | F2.02, FR-35 |

## 2. Recurring transactions at 8:00

- **Type:** BPMN — scheduled process across 4 roles (diagram-selection.md section 1, row 2b)
- **Scope:** from 8:00 on the due date until the transaction is recorded, skipped or still awaiting confirmation
- **Related:** F1.10, F1.11; FR-25, FR-28 → FR-31; BR-10 → BR-14, BR-17; DEC-05, DEC-11; MSG-22, MSG-23; NFR-05

```bpmn
pool "Personal Finance Assistant"
lane SYS "System (scheduler)"
lane A "App"
lane PUSH "Push notification service"
lane U "User"

SYS: start-timer S "8:00 on due date"
SYS: service T1 "Get due templates (BR-12)"
SYS: xor G1 "Automatic mode?"
A: service T2 "Record transaction"
PUSH: send T3 "Send MSG-23"
PUSH: end E1 "Recorded and notified"
A: service T4 "Add to Awaiting confirmation"
PUSH: send T5 "Send MSG-22"
U: user T6 "Open Awaiting confirmation list"
U: xor G2 "User chooses?"
A: service T7 "Create transaction on due date"
A: end E2 "Recorded"
U: end E3 "Not created"
U: end E4 "Stays awaiting (BR-14)"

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
G2 -> E4 "Not handled"
T7 -> E2
```

| # | Step / component | Description | Related codes |
|---|---|---|---|
| 1 | 8:00 on due date | Runs even if the user does not open the app, the phone is off or offline; done within 8:00–8:15 | BR-11, NFR-05 |
| 2 | Get due templates | Day 29–31 missing in the month → last day of the month | BR-12, FR-25, DEC-05 |
| 3 | Automatic mode? | Mode chosen when creating the template; default is Remind to confirm | BR-10 |
| 4 | Record transaction → Send MSG-23 | Automatic: record, then notify the user. A hidden default category still works; does not count toward the 200 transactions / day limit. Push service failure → still recorded, the user sees it on opening the app | FR-28, MSG-23, BR-17, FR-22 |
| 5 | Add to Awaiting confirmation → Send MSG-22 | Remind to confirm: add to the list, send a push notification. Push service failure → stays "Awaiting confirmation" | FR-29, MSG-22 |
| 6 | User chooses? | [Ghi nhận] (Record) → create the transaction dated on the due date; [Bỏ qua] (Skip) → nothing created; not handled → stays in the list, never auto-cancelled | FR-30, FR-31, BR-14, DEC-11 |

Not drawn: editing a recurring template "This one only / This and following" (BR-13), deleting a recurring template (BR-18) — detailed flows, belong to the FRD.

## 3. View reports and ask the chatbot

- **Type:** BPMN — overall process across 3 roles (diagram-selection.md section 1, row 2b)
- **Scope:** from the user wanting to see their finances until they finish viewing the report or receive an answer
- **Related:** F3.01, F3.02, F4.01, F4.02; FR-36, FR-37, FR-40 → FR-43; MSG-09; NFR-07; Q-05, Q-06

```bpmn
pool "Personal Finance Assistant"
lane U "User"
lane A "App"
lane AI "AI service"

U: start S "Wants to see finances"
U: user T1 "Open report (F3.01, F3.02)"
A: service T2 "Compute report; budget? (Q-05)"
U: xor G1 "Wants to ask more?"
U: end E1 "Report viewed"
U: user T3 "Ask chatbot (F4.01, F4.02)"
A: service T4 "Send question and figures"
AI: service T5 "Answer question"
A: xor G2 "Answer received?"
A: service T6 "Show and save answer"
U: end E2 "Answer received"
A: service T7 "Show MSG-09, keep question"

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

| # | Step / component | Description | Related codes |
|---|---|---|---|
| 1 | Open report → Compute report | Total income, total expense, difference by period; spending by category. Budget feature pending Q-05 | F3.01, F3.02, FR-36, FR-37, Q-05 |
| 2 | Wants to ask more? | The user can stop at the report or ask the chatbot | |
| 3 | Ask chatbot | Ask in Vietnamese about their own transactions, reports. Adding transactions via chat pending Q-06 | F4.01, F4.02, FR-40, FR-41, Q-06 |
| 4 | Send question and figures | Only the question and the user's own figures needed to answer; no photos, personal information | NFR-07 |
| 5 | Answer received? | Yes → show and save to the account's Q&A history. No → show MSG-09, keep the question for resending | FR-42, FR-43, MSG-09 |

## Open questions

- [ ] Q-01: Which module owns login / sign-up / the 1-device rule? (section 1)
- [ ] Q-05: Does Finance Analytics include budgets? (section 3)
- [ ] Q-06: Can the AI Chatbot add transactions via chat? (section 3)
