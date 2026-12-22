---
type: diagram-state
feature: expense-tracking
status: draft
updated: 2026-12-22
lang: en
source: docs/expense-tracking/diagrams/expense-tracking-state.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_product/srs/pfa-srs.md
  - docs/_product/diagrams/pfa-erd.md
---

# Expense Tracking — State

> View as diagram: [expense-tracking-state.en.html](expense-tracking-state.en.html)

Notation (UML 2.5): ● start · ◉ end · rounded box = state · arrow label = event [guard] / action.

## 1. Recurring occurrence

- **Type:** state — the object has 5 states and forbidden transitions worth stating (diagram-selection.md section 1, row 4)
- **Scope:** from when a recurring occurrence is calculated … until "Recorded", "Skipped" or "Cancelled"
- **Related:** F1.10, F1.11, FRD section 4.4; FR-25 → FR-31; BR-13, BR-14, BR-18, BR-19

```mermaid
stateDiagram-v2
    state "Not yet due" as ChuaDenHan
    state "Awaiting confirmation" as ChoXacNhan
    state "Recorded" as DaGhi
    state "Skipped" as BoQua
    state "Cancelled" as DaHuy
    [*] --> ChuaDenHan : Next occurrence calculated (FR-25)
    ChuaDenHan --> DaGhi : Due [Automatic] / create transaction (FR-28)
    ChuaDenHan --> ChoXacNhan : Due [Confirm reminder] / send MSG-22 (FR-29)
    ChuaDenHan --> [*] : Delete template (BR-18)
    ChoXacNhan --> DaGhi : Tap Record [online] / create transaction (FR-30)
    ChoXacNhan --> BoQua : Tap Skip (FR-30)
    ChoXacNhan --> DaHuy : Delete template / hide from SCR-09 (BR-18)
    DaGhi --> [*]
    BoQua --> [*]
    DaHuy --> [*]
```

| # | Transition | Event | Guard | Action | Triggered by | Related codes |
|---|---|---|---|---|---|---|
| 1 | ● → Not yet due | Next occurrence calculated: when the template is created and after each due date | — | Due date from the cycle; days 29–31 that don't exist → last day of the month | System (scheduler) | FRD 3.10 A6, 3.11 A3 / B2; FR-25, BR-12 |
| 2 | Not yet due → Recorded | Due: 8:00 on the due date, or on saving a template starting today but created after 8:00 | Automatic template | Create a transaction dated the due date; send MSG-23 (except when moved on saving the template) | System (scheduler) | FRD 3.11 A, A1b; FR-28 (BA decided 2026-12-21, Q-22) |
| 3 | Not yet due → Awaiting confirmation | Due: as row 2 | Confirm reminder template | Send MSG-22 (except when moved on saving the template) | System (scheduler) | FRD 3.11 B, B1b; FR-29 (BA decided 2026-12-21, Q-22) |
| 4 | Not yet due → ◉ | Delete template | — | No further occurrences | User | FRD 3.10 C4; FR-27, BR-18 |
| 5 | Awaiting confirmation → Recorded | Tap [Record] or edit then record | Online | Create a transaction dated the due date | User | FRD 3.11 C, C2b; FR-30, BR-14 |
| 6 | Awaiting confirmation → Skipped | Tap [Skip] | — | No transaction created | User | FRD 3.11 C2a; FR-30 |
| 7 | Awaiting confirmation → Cancelled | Delete the template while this occurrence is pending | — | The occurrence disappears from SCR-09 | User | FRD 3.10 C4; BR-18 (BA decided 2026-12-20) |
| 8 | Recorded / Skipped / Cancelled → ◉ | — | — | Final state | — | |

No state change: editing the template with "This occurrence only" → own details stored on the nearest unrecorded occurrence (Not yet due or Awaiting confirmation); no network on Record → stays Awaiting confirmation; editing / deleting the recorded transaction → occurrence stays Recorded (FRD 3.10 B6a, 3.11 C3a, 3.4 6a, 3.5 4b; FR-26, BR-19).

**Forbidden transitions**

| # | Not allowed | Reason | Related codes |
|---|---|---|---|
| 1 | Awaiting confirmation → auto-cancel / auto-change when overdue or when the next occurrence arrives | A pending occurrence stays until the user handles it | BR-14, FR-31 |
| 2 | Recorded → any state | Recorded occurrences are never changed by template edits | BR-13 |
| 3 | Cancelled → any state | The template is deleted | BR-18 |
| 4 | Skipped → Recorded | `[assumption]` The FRD has no undo-skip function; the user can add a transaction manually (F1.01) | — |

## Open questions

- None. Q-22 decided 2026-12-21 (rows 2, 3).
