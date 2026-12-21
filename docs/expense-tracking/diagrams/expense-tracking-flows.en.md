---
type: diagram-flows
feature: expense-tracking
status: in-review
change_request: CR-20261221-001
updated: 2026-12-21
lang: en
source: docs/expense-tracking/diagrams/expense-tracking-flows.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_product/srs/pfa-srs.md
---

# Expense Tracking — Flows

> View as diagram: [expense-tracking-flows.en.html](expense-tracking-flows.en.html)

## 1. F1.01 Add a transaction

- **Type:** activity — 2 roles (User, App), 5 decision points (diagram-selection.md section 2)
- **Scope:** starts when "+" is tapped on SCR-01 … ends back on SCR-01 or when blocked by the 200-transaction limit
- **Related:** F1.01, FRD section 3.1; FR-01 → FR-08; BR-02, BR-04, BR-05, BR-06, BR-07, BR-17; MSG-01 → MSG-05, MSG-08, MSG-10

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    S(["Tap + on SCR-01"])
    A["Open SCR-02<br/>type Expense, date today"]
    B["Enter type, amount,<br/>date, note, photo"]
    C["Choose category<br/>(F1.07, F2.01)"]
    D["Tap Save (BR-07)"]
    V1{"Amount, date<br/>valid?"}
    E1["Show MSG-01, MSG-02<br/>or MSG-04"]
    V2{"Category chosen?"}
    E2["Show MSG-03"]
    V3{"Under 200 transactions<br/>today? (BR-17)"}
    E3(["Show MSG-08, not saved"])
    V4{"Network? (BR-06)"}
    E4["Show MSG-05, keep form"]
    F["Save transaction<br/>and category source"]
    G["Show MSG-10"]
    V5{"User chooses?"}
    H(["Back to SCR-01<br/>monthly totals updated"])
    KT@{ shape: fr-circ }

    BD --> S
    S --> A
    A --> B
    B --> C
    C --> D
    D --> V1
    V1 -->|"No"| E1
    E1 --> B
    V1 -->|"Yes"| V2
    V2 -->|"No"| E2
    E2 --> C
    V2 -->|"Yes"| V3
    V3 -->|"No"| E3
    V3 -->|"Yes"| V4
    V4 -->|"No"| E4
    E4 --> D
    V4 -->|"Yes"| F
    F --> G
    G --> V5
    V5 -->|"Add another"| A
    V5 -->|"Back to list"| H
    H --> KT
    E3 --> KT
```

Legend: black dot ● = start; circle ◉ = end.

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | Tap + → Open SCR-02 | Add form: type Expense, date today, other fields empty | FRD 3.1 steps 1–2; FR-01, FR-02 |
| 2 | Enter data | Type, amount, date, note (optional), photo (optional — F1.06). Switching Income ↔ Expense after a category is chosen → the category is cleared (step 3a, not drawn to keep the diagram light) | FRD 3.1 step 3, 3a; FR-16, BR-08 |
| 3 | Choose category | SCR-03, with an AI suggestion when the field is empty (diagram section 2) | FRD 3.1 step 4; F1.07, F2.01 |
| 4 | Tap Save | Multiple taps — only the first is handled (step 5a) | FR-07, BR-07 |
| 5 | Amount, date valid? | Empty → MSG-01; outside 1,000 – 10,000,000,000 VND → MSG-02; future date → MSG-04. Not saved, data kept, back to entry | FRD 3.1 steps 6a–6c; FR-03, FR-04, BR-05 |
| 6 | Category chosen? | No → MSG-03, back to choosing a category | FRD 3.1 step 6d; FR-15, BR-02 |
| 7 | Under 200 transactions today? | 200 reached (recurring auto-records not counted) → MSG-08, end, form kept | FRD 3.1 step 7a; FR-08, BR-17 |
| 8 | Network? | No network → MSG-05, form kept, the user taps Save again | FRD 3.1 step 7b; FR-06, BR-06 |
| 9 | Save → MSG-10 | Saved with category source and creation time; MSG-10 dialog with 2 buttons | FRD 3.1 steps 8–9; FR-05, BR-04 |
| 10 | User chooses? | [Add another] → empty form; [Back to list] → SCR-01 | FRD 3.1 steps 9a, 10 |

Not drawn: leaving the app midway (step \*a — no draft kept, next time an empty form opens) because it can happen at any of steps 2–5.

## 2. F2.01 Category suggestion

- **Type:** sequence — calls the AI service, waits at most 3 seconds, has timeout and invalid-answer cases (diagram-selection.md section 2)
- **Scope:** starts when the user opens the category field on SCR-02 / SCR-08 … ends when a category is chosen and the category source recorded
- **Related:** F2.01, F1.07, FRD section 3.12; FR-33, FR-34; BR-03, BR-04; MSG-21; NFR-07

```mermaid
sequenceDiagram
    participant U as User
    participant A as App
    participant AI as AI service
    U->>A: Open the category field
    alt Field already has a category (BR-03)
        A-->>U: SCR-03 with the list only
    else Field is empty
        A->>AI: Send type, amount, note (NFR-07)
        A-->>U: Open SCR-03 with the list, wait for suggestion
        alt Answer within 3 seconds (BR-03)
            AI-->>A: 1 suggested category
            alt Visible and same type
                A-->>U: Show suggestion at the top
            else Invalid
                A-->>U: Show MSG-21
            end
        else Over 3 seconds or error (FR-34)
            A-->>U: Show MSG-21, ignore late answer
        end
    end
    alt Keep suggestion
        U->>A: Pick the suggested category
        A-->>U: Fill field, source "Kept suggestion"
    else Pick another existing category
        U->>A: Pick a category
        A-->>U: Fill field, source "Picked"
    else Create a new category (F1.08)
        U->>A: Create and save a new category
        A-->>U: Fill field, source "Newly created"
    end
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | Open the category field | On SCR-02 (transaction) or SCR-08 (recurring template); even with no note yet | FRD 3.12 step 1 |
| 2 | Field already has a category | The AI service is not asked | FRD 3.12 step 1a; BR-03 |
| 3 | Send to the AI service | Only type, amount, note — never the photo, name, email, phone number | FRD 3.12 step 2; FR-33, NFR-07 |
| 4 | Wait at most 3 seconds | The list shows at once; a suggestion arriving within 3 seconds is inserted at the top | FRD 3.12 steps 3–4; BR-03 |
| 5 | Check the suggestion | Must be a visible category, same type as the form, in the account's category set; invalid → treated as a timeout | FRD 3.12 step 5, 5a (BA decided 2026-12-20) |
| 6 | Over 3 seconds or error | Show MSG-21; a late answer is ignored; the user still picks and saves normally | FRD 3.12 step 4a; FR-34 |
| 7 | Category source | Kept suggestion / Picked / Newly created — recorded when the transaction is saved | FRD 3.12 steps 6, 6a, 6b; BR-04 |

## 3. F1.11 Record / remind recurring transactions

- **Type:** swimlane — 4 roles (System (scheduler), Push notification service, App, User), many hand-offs (diagram-selection.md section 2)
- **Scope:** starts at 8:00 on the due date … ends when the occurrence is "Recorded", "Skipped" or still "Awaiting confirmation"
- **Related:** F1.11, FRD section 3.11; FR-25, FR-28 → FR-31; BR-06, BR-11, BR-14, BR-17; MSG-05, MSG-22, MSG-23; NFR-05

```plantuml
@startuml
skinparam shadowing false
skinparam ArrowColor #555555
|System (scheduler)|
start
:8:00 on the due date, pick occurrences due today;
note right
  Template starting today, created after 8:00:
  handled as soon as it is saved,
  no push notification (Q-22)
end note
if (Template mode?) then (Automatic)
  :Create transaction, date = due date (FR-28);
  note right
    Still records when the category is hidden
    or 200 transactions were already created today
  end note
  :Occurrence to "Recorded";
  |Push notification service|
  :Send MSG-23 between 8:00 - 8:15;
  |User|
  :Tap the notification;
  |App|
  :Open SCR-01, show the recorded transaction;
  stop
else (Confirm reminder)
  :Occurrence to "Awaiting confirmation" (FR-29);
  |Push notification service|
  :Send MSG-22 with Skip / Record;
  |App|
  :Show bar "Có n khoản chờ xác nhận" (FR-31);
  |User|
  :Tap the notification or the bar;
  |App|
  :Open SCR-09;
  |User|
  if (Tap Skip?) then (Yes)
    |App|
    :Occurrence to "Skipped", no transaction;
    stop
  else (No)
    if (Edit before recording?) then (Yes)
      |App|
      :Open SCR-02 prefilled, date locked = due date;
      |User|
      :Edit, then tap Save;
      |App|
      :Check as F1.01 step 6;
    else (No, tap Record)
    endif
    |App|
    if (Network? (BR-06)) then (Yes)
      :Create transaction, date = due date (BR-14);
      :Occurrence to "Recorded", bar count down;
      stop
    else (No)
      :Show MSG-05, still "Awaiting confirmation";
      stop
    endif
  endif
endif
@enduml
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | 8:00 pick occurrences due | Due dates follow the cycle; days 29–31 that don't exist → last day of the month. Runs even if the user's phone is off / offline at 8:00. Template starting today but created after 8:00: today's occurrence is handled as soon as the template is saved (recorded / "Awaiting confirmation"), MSG-23 / MSG-22 not sent | FRD 3.11 A1, B1, A1a, A1b, B1b; FR-25, BR-12; SRS error row 12; FR-28, FR-29 (BA decided 2026-12-21, Q-22) |
| 2 | Automatic: create transaction | From the occurrence's own details (if any) or the template's; not counted toward the 200 / day limit; still records with a hidden category | FRD 3.11 A2, A2a, A2b; FR-28, BR-17; error rows 20, 21 |
| 3 | Send MSG-23 / MSG-22 | Via the Push notification service between 8:00 – 8:15; `{tên}` ({name}) = note, else category name. Service failure → no notification, the user sees it when opening the app | FRD 3.11 A4, B3, A4a; BR-11, NFR-05; error row 13 |
| 4 | Bar "Có n khoản chờ xác nhận" | On SCR-01, tapping it opens SCR-09 | FRD 3.11 B4–B5; FR-31 |
| 5 | Skip | Occurrence to "Skipped", no transaction created | FRD 3.11 C2a; FR-30 |
| 6 | Edit before recording | Opens SCR-02 prefilled, date not editable; input errors show MSG-01 → MSG-03 as in F1.01 | FRD 3.11 C2b (BA decided 2026-12-20) |
| 7 | Network? → Record | Transaction dated the due date even when recorded late; no network → MSG-05, occurrence stays pending | FRD 3.11 C3, C3a; FR-30, BR-06, BR-14 |

Not drawn: the user does not handle it — the occurrence stays "Awaiting confirmation" indefinitely, never auto-cancelled (FRD 3.11 C2c, BR-14); template deleted while an occurrence is pending — see the state diagram [expense-tracking-states.en.md](expense-tracking-states.en.md).

## Open questions
- None. Q-22 decided 2026-12-21 (section 3, row 1).
