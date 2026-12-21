---
type: diagram-states
feature: expense-tracking
status: approved
updated: 2026-12-21
lang: en
source: docs/expense-tracking/diagrams/expense-tracking-states.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_product/srs/pfa-srs.md
  - docs/_product/diagrams/pfa-erd.md
---

# Expense Tracking — States

> View as diagram: [expense-tracking-states.en.html](expense-tracking-states.en.html)

## 1. Recurring occurrence

- **Type:** state — the object has 5 states and forbidden transitions worth stating (diagram-selection.md section 2)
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
    ChuaDenHan --> DaGhi : 8:00 or on saving template, Automatic (FR-28)
    ChuaDenHan --> ChoXacNhan : 8:00 or on saving template, Confirm reminder (FR-29)
    ChuaDenHan --> [*] : Template deleted (BR-18)
    ChoXacNhan --> DaGhi : Record or edit then record (FR-30)
    ChoXacNhan --> BoQua : Skip (FR-30)
    ChoXacNhan --> DaHuy : Template deleted (BR-18)
    DaGhi --> [*]
    BoQua --> [*]
    DaHuy --> [*]
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | → Not yet due | The System (scheduler) calculates the due date from the cycle when the template is created and after each due date; days 29–31 that don't exist → last day of the month | FRD 3.10 A6, 3.11 A3 / B2; FR-25, BR-12 |
| 2 | Not yet due → Recorded | System (scheduler), 8:00 on the due date, Automatic template: creates a transaction dated the due date. Template starting today but created after 8:00: recorded as soon as the template is saved, MSG-23 not sent | FRD 3.11 A, A1b; FR-28 (BA decided 2026-12-21, Q-22) |
| 3 | Not yet due → Awaiting confirmation | System (scheduler), 8:00 on the due date, Confirm reminder template; sends MSG-22. Template starting today but created after 8:00: moved as soon as the template is saved, MSG-22 not sent | FRD 3.11 B, B1b; FR-29 (BA decided 2026-12-21, Q-22) |
| 4 | Not yet due → end | The user deletes the template: no further occurrences | FRD 3.10 C4; FR-27, BR-18 |
| 5 | Awaiting confirmation → Recorded | The user taps [Record] or edits then records, with network; transaction dated the due date | FRD 3.11 C, C2b; FR-30, BR-14 |
| 6 | Awaiting confirmation → Skipped | The user taps [Skip]; no transaction created | FRD 3.11 C2a; FR-30 |
| 7 | Awaiting confirmation → Cancelled | The user deletes the template while this occurrence is pending; it disappears from SCR-09 | FRD 3.10 C4; BR-18 (BA decided 2026-12-20) |
| 8 | No state change | Editing the template with "This occurrence only" → own details stored on the nearest unrecorded occurrence (Not yet due or Awaiting confirmation). No network on Record → stays Awaiting confirmation. Editing / deleting the recorded transaction → occurrence stays Recorded | FRD 3.10 B6a, 3.11 C3a, 3.4 6a, 3.5 4b; FR-26, BR-19 |

**Forbidden transitions**

| # | Not allowed | Reason | Related codes |
|---|---|---|---|
| 1 | Awaiting confirmation → auto-cancel / auto-change when overdue or when the next occurrence arrives | A pending occurrence stays until the user handles it | BR-14, FR-31 |
| 2 | Recorded → any state | Recorded occurrences are never changed by template edits | BR-13 |
| 3 | Cancelled → any state | The template is deleted | BR-18 |
| 4 | Skipped → Recorded | `[assumption]` The FRD has no undo-skip function; the user can add a transaction manually (F1.01) | — |

## Open questions
- None. Q-22 decided 2026-12-21 (rows 2, 3).
