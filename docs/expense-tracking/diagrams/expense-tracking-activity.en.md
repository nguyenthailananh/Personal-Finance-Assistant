---
type: diagram-activity
feature: expense-tracking
status: draft
updated: 2026-12-22
lang: en
source: docs/expense-tracking/diagrams/expense-tracking-activity.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_product/srs/pfa-srs.md
---

# Expense Tracking — Activity

> View as diagram: [expense-tracking-activity.en.html](expense-tracking-activity.en.html)

Notation (UML 2.5): ● start · ◉ end · rounded box = action · diamond with a question = decision · empty diamond = merge · [ ] = guard. Who performs each step is in the "Who" column of the table.

## 1. F1.01 Add a transaction

- **Type:** activity — flow of 1 function, 5 decision points, loops back after errors (diagram-selection.md section 1, row 6)
- **Scope:** starts when "+" is tapped on SCR-01 … ends back on SCR-01 or when blocked by the 200-transaction limit
- **Related:** F1.01, FRD section 3.1; FR-01 → FR-08; BR-02, BR-04, BR-05, BR-06, BR-07, BR-17; MSG-01 → MSG-05, MSG-08, MSG-10

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    S("1. Tap + on SCR-01")
    M1{" "}
    A("2. Open SCR-02<br/>type Expense, date today")
    M2{" "}
    B("3. Enter type, amount,<br/>date, note, photo")
    M3{" "}
    C("4. Choose category<br/>(F1.07, F2.01)")
    M4{" "}
    D("5. Tap Save (BR-07)")
    V1{"6. Amount, date<br/>valid?"}
    E1("6a–6c. Show MSG-01,<br/>MSG-02 or MSG-04")
    V2{"6. Category chosen?"}
    E2("6d. Show MSG-03")
    V3{"7. Under 200 transactions<br/>today? (BR-17)"}
    E3("7a. Show MSG-08, not saved")
    V4{"7. Network? (BR-06)"}
    E4("7b. Show MSG-05, keep form")
    F("8. Save transaction<br/>and category source")
    G("9. Show MSG-10")
    V5{"9. User chooses?"}
    H("10. Back to SCR-01<br/>monthly totals updated")
    KT1@{ shape: fr-circ }
    KT2@{ shape: fr-circ }

    BD --> S
    S --> M1
    M1 --> A
    A --> M2
    M2 --> B
    B --> M3
    M3 --> C
    C --> M4
    M4 --> D
    D --> V1
    V1 -->|"[No]"| E1
    E1 --> M2
    V1 -->|"[Yes]"| V2
    V2 -->|"[Not yet]"| E2
    E2 --> M3
    V2 -->|"[Chosen]"| V3
    V3 -->|"[200 reached]"| E3
    E3 --> KT2
    V3 -->|"[Under 200]"| V4
    V4 -->|"[No]"| E4
    E4 --> M4
    V4 -->|"[Yes]"| F
    F --> G
    G --> V5
    V5 -->|"[Add another]"| M1
    V5 -->|"[Back to list]"| H
    H --> KT1
```

| # | Step | Who | Description | Related codes |
|---|---|---|---|---|
| 1–2 | Tap + → Open SCR-02 | User → App | Add form: type Expense, date today, other fields empty | FRD 3.1 steps 1–2; FR-01, FR-02 |
| 3 | Enter data | User | Type, amount, date, note (optional), photo (optional — F1.06). Switching Income ↔ Expense after a category is chosen → the category is cleared (step 3a, not drawn to keep the diagram light) | FRD 3.1 step 3, 3a; FR-16, BR-08 |
| 4 | Choose category | User | SCR-03, with an AI suggestion when the field is empty (see [expense-tracking-sequence.en.html](expense-tracking-sequence.en.html) — section 1) | FRD 3.1 step 4; F1.07, F2.01 |
| 5 | Tap Save | User | Multiple taps — only the first is handled (step 5a) | FR-07, BR-07 |
| 6, 6a–6c | Amount, date valid? | App | Empty → MSG-01; outside 1,000 – 10,000,000,000 VND → MSG-02; future date → MSG-04. Not saved, data kept, back to entry | FRD 3.1 steps 6a–6c; FR-03, FR-04, BR-05 |
| 6d | Category chosen? | App | No → MSG-03, back to choosing a category | FRD 3.1 step 6d; FR-15, BR-02 |
| 7, 7a | Under 200 transactions today? | App | 200 reached (recurring auto-records not counted) → MSG-08, end, form kept | FRD 3.1 step 7a; FR-08, BR-17 |
| 7b | Network? | App | No network → MSG-05, form kept, the user taps Save again | FRD 3.1 step 7b; FR-06, BR-06 |
| 8–9 | Save → MSG-10 | App | Saved with category source and creation time; MSG-10 dialog with 2 buttons | FRD 3.1 steps 8–9; FR-05, BR-04 |
| 9a, 10 | User chooses? | User | [Add another] → empty form (back to step 2); [Back to list] → SCR-01 | FRD 3.1 steps 9a, 10 |

Not drawn: leaving the app midway (step \*a — no draft kept, next time an empty form opens) because it can happen at any of steps 2–5.

## 2. F1.11 Record / remind recurring transactions at 8:00

- **Type:** activity — scheduled flow, 2 branches by template mode (diagram-selection.md section 1, row 6); who does what is in the "Who" column
- **Scope:** starts at 8:00 on the due date … ends when the occurrence is "Recorded" (MSG-23 sent) or "Awaiting confirmation" (MSG-22 sent)
- **Related:** F1.11, FRD section 3.11 (A, B); FR-25, FR-28, FR-29, FR-31; BR-11, BR-12, BR-17; MSG-22, MSG-23; NFR-05; Q-22

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    A("1. Pick occurrences due<br/>at 8:00")
    V1{"2. Template mode?"}
    B("3. Create transaction<br/>date = due date")
    C("4. Occurrence to Recorded,<br/>send MSG-23")
    D("2a. Occurrence to<br/>Awaiting confirmation")
    E("2a1. Send MSG-22,<br/>show awaiting bar")
    KT1@{ shape: fr-circ }
    KT2@{ shape: fr-circ }

    BD --> A
    A --> V1
    V1 -->|"[Automatic]"| B
    B --> C
    C --> KT1
    V1 -->|"[Confirm reminder]"| D
    D --> E
    E --> KT2
```

| # | Step | Who | Description | Related codes |
|---|---|---|---|---|
| 1 | Pick occurrences due at 8:00 | System (scheduler) | Due dates follow the cycle; days 29–31 that don't exist → last day of the month. Runs even if the user's phone is off / offline at 8:00. Template starting today but created after 8:00: today's occurrence is handled as soon as the template is saved (recorded / "Awaiting confirmation"), MSG-23 / MSG-22 not sent | FRD 3.11 A1, B1, A1a, A1b, B1b; FR-25, BR-12; SRS error row 12; FR-28, FR-29 (BA decided 2026-12-21, Q-22) |
| 2 | Template mode? | System (scheduler) | Mode chosen when creating the template | BR-10 |
| 3 | Automatic: create transaction | System (scheduler) | From the occurrence's own details (if any) or the template's; not counted toward the 200 / day limit; still records with a hidden category | FRD 3.11 A2, A2a, A2b; FR-28, BR-17; error rows 20, 21 |
| 4 | Occurrence to Recorded, send MSG-23 | System (scheduler), via the Push notification service | Sent between 8:00 – 8:15; `{tên}` ({name}) = note, else category name. Service failure → no notification, the user sees it when opening the app. Tapping the notification → SCR-01 opens with the recorded transaction | FRD 3.11 A3–A5, A4a; BR-11, NFR-05; error row 13 |
| 2a | Confirm reminder: occurrence to Awaiting confirmation | System (scheduler) | | FRD 3.11 B2; FR-29 |
| 2a1 | Send MSG-22, show awaiting bar | System (scheduler), via the Push notification service; App | MSG-22 with 2 buttons Skip / Record; bar "Có n khoản chờ xác nhận" on SCR-01. The user continues in section 3 | FRD 3.11 B3–B4; FR-31, MSG-22 |

## 3. F1.11 Handle an awaiting occurrence

- **Type:** activity — 3 user choices, network check before recording (diagram-selection.md section 1, row 6)
- **Scope:** starts when the user taps the MSG-22 notification or the "Có n khoản chờ xác nhận" bar … ends when the occurrence is "Skipped", "Recorded" or still "Awaiting confirmation" due to no network
- **Related:** F1.11, FRD section 3.11 (C); FR-30, FR-31; BR-06, BR-14; MSG-01 → MSG-03, MSG-05

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    A("1. Open SCR-09<br/>awaiting list")
    V1{"2. User chooses?"}
    B("2a. Occurrence to Skipped,<br/>no transaction")
    C("2b. Open SCR-02 prefilled,<br/>due date locked")
    D("2b1. Edit, tap Save,<br/>checked as F1.01")
    M1{" "}
    V2{"3. Network? (BR-06)"}
    F("4. Create transaction on due date,<br/>occurrence to Recorded")
    H("3a. Show MSG-05,<br/>still awaiting")
    KT1@{ shape: fr-circ }
    KT2@{ shape: fr-circ }
    KT3@{ shape: fr-circ }

    BD --> A
    A --> V1
    V1 -->|"[Skip]"| B
    B --> KT1
    V1 -->|"[Edit before recording]"| C
    C --> D
    D --> M1
    V1 -->|"[Record]"| M1
    M1 --> V2
    V2 -->|"[Yes]"| F
    F --> KT2
    V2 -->|"[No]"| H
    H --> KT3
```

| # | Step | Who | Description | Related codes |
|---|---|---|---|---|
| 1–2 | Open SCR-09 → User chooses? | User → App | From the MSG-22 notification or the "Có n khoản chờ xác nhận" bar on SCR-01 | FRD 3.11 B4–B5, C1; FR-31 |
| 2a | Skip | User → App | Occurrence to "Skipped", no transaction created | FRD 3.11 C2a; FR-30 |
| 2b, 2b1 | Edit before recording | User → App | Opens SCR-02 prefilled, date not editable; input errors show MSG-01 → MSG-03 as in F1.01 (section 1, step 6) | FRD 3.11 C2b (BA decided 2026-12-20) |
| 3, 4, 3a | Network? → Record | App | Transaction dated the due date even when recorded late, bar count goes down; no network → MSG-05, occurrence stays pending | FRD 3.11 C2–C4, C3a; FR-30, BR-06, BR-14 |

Not drawn: the user does not handle it — the occurrence stays "Awaiting confirmation" indefinitely, never auto-cancelled (FRD 3.11 C2c, BR-14); template deleted while an occurrence is pending — see [expense-tracking-state.en.html](expense-tracking-state.en.html) — section 1.

## Open questions

- None. Q-22 decided 2026-12-21 (section 2, row 1).
