---
type: diagram-userflow
feature: expense-tracking
status: in-review
change_request: CR-20261221-001
updated: 2026-12-21
lang: en
source: docs/expense-tracking/diagrams/expense-tracking-userflow.md
sources:
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_product/srs/pfa-srs.md
  - docs/_product/feature-list.md
  - docs/expense-tracking/frd/expense-tracking-frd.md
---

# Expense Tracking — User flow

> View as diagram: [expense-tracking-userflow.en.html](expense-tracking-userflow.en.html)

## 1. Overall user flow

- **Type:** user flow — which screen leads to which, the source of the flow split for `/wireframe` (diagram-selection.md section 1, row 8)
- **Scope:** from the home screen (SCR-01) to every Expense Tracking screen; stops at exits to other features (Reports, AI assistant, Login)
- **Related:** F1.01 → F1.12, F2.01; FR-01 → FR-34, FR-44; BR-03, BR-08, BR-13, BR-16 → BR-19; MSG-01 → MSG-28

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Transaction list"]
    S02["SCR-02 Add / edit transaction"]
    S03["SCR-03 Choose category"]
    S04["SCR-04 Create / edit category"]
    S05["SCR-05 Filter"]
    S06["SCR-06 Manage categories"]
    S07["SCR-07 Recurring list"]
    S08["SCR-08 Create / edit recurring"]
    S09["SCR-09 Awaiting confirmation"]
    KHAC(["More tab"])
    P22(["Push notification MSG-22"])
    P23(["Push notification MSG-23"])
    OBC(["Reports<br/>Finance Analytics"])
    OAI(["AI assistant<br/>AI Chatbot"])
    OLG(["Login<br/>outside feature (Q-01)"])
    D10{{"MSG-10 Saved"}}
    D20{{"MSG-20 Delete transaction?"}}
    D24{{"MSG-24 Move category"}}
    D28{{"MSG-28 Delete category?"}}
    D13{{"This only or<br/>following too? (BR-13)"}}
    D26{{"MSG-26 Delete recurring?"}}

    S01 -->|"Tap +"| S02
    S01 -->|"Tap a transaction"| S02
    S01 -->|"Tap filter"| S05
    S05 -->|"Apply or close"| S01
    S01 -->|"Search / filter<br/>no results MSG-27"| S01
    S02 -->|"Open category field"| S03
    S03 -->|"No suggestion<br/>MSG-21"| S03
    S03 -->|"Pick, opened from<br/>transaction form"| S02
    S03 -->|"+ Create new category"| S04
    S04 -->|"Save, opened from<br/>transaction form"| S02
    S04 -->|"Save, opened from management"| S06
    S04 -->|"Invalid name MSG-07<br/>50 reached MSG-08"| S04
    S02 -->|"Error MSG-01 to 06<br/>200 reached MSG-08"| S02
    S02 -->|"Save when adding"| D10
    D10 -->|"Back to list"| S01
    D10 -->|"Add another"| S02
    S02 -->|"Save when editing<br/>MSG-11"| S01
    S02 -->|"Tap Delete"| D20
    D20 -->|"Delete, MSG-12"| S01
    D20 -->|"Cancel"| S02
    D20 -->|"Offline MSG-05"| S02
    S01 -->|"More tab"| KHAC
    KHAC -->|"Categories"| S06
    KHAC -->|"Recurring transactions"| S07
    S06 -->|"Create or edit"| S04
    S06 -->|"Hide / show default"| S06
    S06 -->|"Delete category in use"| D24
    D24 -->|"Pick category, confirm"| S06
    D24 -->|"Cancel [assumption]"| S06
    S06 -->|"Delete unused category"| D28
    D28 -->|"Delete or Cancel"| S06
    S07 -->|"Create new"| S08
    S07 -->|"20 templates reached<br/>MSG-08"| S07
    S07 -->|"Tap a template"| S08
    S08 -->|"Open category field"| S03
    S03 -->|"Pick, opened from<br/>recurring form"| S08
    S04 -->|"Save, opened from<br/>recurring form"| S08
    S08 -->|"Invalid data<br/>or offline"| S08
    S08 -->|"Save when creating<br/>MSG-13"| S07
    S08 -->|"Save when editing"| D13
    D13 -->|"This only"| S07
    D13 -->|"This and following"| S07
    S08 -->|"Delete template"| D26
    D26 -->|"Delete"| S07
    D26 -->|"Cancel"| S08
    S01 -->|"Tap suggestion bar<br/>(Q-16)"| S08
    S01 -->|"Tap pending bar"| S09
    P22 -->|"Tap notification"| S09
    S09 -->|"Record or Skip"| S09
    P23 -->|"Tap notification"| S01
    S01 -->|"Reports tab"| OBC
    S01 -->|"AI assistant tab"| OAI
    S01 -->|"Login on another device<br/>MSG-25"| OLG
    S09 -->|"Edit then record"| S02
    S02 -->|"Save when editing<br/>then recording"| S09
    S01 -->|"Offline MSG-05<br/>Retry"| S01
    BD --> S01
    OBC --> KT
    OAI --> KT
    OLG --> KT
```

How to read: `SCR-xx` rectangles are screens; hexagons are message / confirmation boxes shown over a screen; rounded boxes are entry points from outside (push notifications, tabs) or exits to other features; the black dot ● is the start (user opens the feature); the circle ◉ is the end — in the overview it means leaving the feature, in each flow it is the "Done" arrow from the flow's last screen (section 3). An arrow back to the same screen = stay on the screen, show a message or refresh its content.

The overall diagram above has all 56 screen-transition arrows (not counting arrows from ● and to ◉) and is hard to read. The small diagrams below split it by the 6 flows in section 3 — each is the scope of one `/wireframe` part. Arrows keep their labels and row numbers in the transition table (section 4); a shared arrow may appear in several flows. Rows 51–53 (exits to other features) appear only in the overall diagram.

### 1.1 Flow 1 — Add a transaction

- **Transition table rows (section 4):** 1, 6–10, 12–16

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Transaction list"]
    S02["SCR-02 Add / edit transaction"]
    S03["SCR-03 Choose category"]
    S04["SCR-04 Create / edit category"]
    D10{{"MSG-10 Saved"}}

    S01 -->|"Tap +"| S02
    S02 -->|"Open category field"| S03
    S03 -->|"No suggestion<br/>MSG-21"| S03
    S03 -->|"Pick, opened from<br/>transaction form"| S02
    S03 -->|"+ Create new category"| S04
    S04 -->|"Save, opened from<br/>transaction form"| S02
    S04 -->|"Invalid name MSG-07<br/>50 reached MSG-08"| S04
    S02 -->|"Error MSG-01 to 06<br/>200 reached MSG-08"| S02
    S02 -->|"Save when adding"| D10
    D10 -->|"Back to list"| S01
    D10 -->|"Add another"| S02
    BD --> S01
    S01 -->|"Done"| KT
```

### 1.2 Flow 2 — View, filter, search

- **Transition table rows (section 4):** 3–5, 56

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Transaction list"]
    S05["SCR-05 Filter"]

    S01 -->|"Tap filter"| S05
    S05 -->|"Apply or close"| S01
    S01 -->|"Search / filter<br/>no results MSG-27"| S01
    S01 -->|"Offline MSG-05<br/>Retry"| S01
    BD --> S01
    S01 -->|"Done"| KT
```

### 1.3 Flow 3 — Edit, delete a transaction

- **Transition table rows (section 4):** 2, 6–8, 13, 17–21

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Transaction list"]
    S02["SCR-02 Add / edit transaction"]
    S03["SCR-03 Choose category"]
    D20{{"MSG-20 Delete transaction?"}}

    S01 -->|"Tap a transaction"| S02
    S02 -->|"Open category field"| S03
    S03 -->|"No suggestion<br/>MSG-21"| S03
    S03 -->|"Pick, opened from<br/>transaction form"| S02
    S02 -->|"Error MSG-01 to 06<br/>200 reached MSG-08"| S02
    S02 -->|"Save when editing<br/>MSG-11"| S01
    S02 -->|"Tap Delete"| D20
    D20 -->|"Delete, MSG-12"| S01
    D20 -->|"Cancel"| S02
    D20 -->|"Offline MSG-05"| S02
    BD --> S01
    S01 -->|"Done"| KT
```

### 1.4 Flow 4 — Manage categories

- **Transition table rows (section 4):** 11, 12, 22, 23, 25–31

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Transaction list"]
    KHAC(["More tab"])
    S06["SCR-06 Manage categories"]
    S04["SCR-04 Create / edit category"]
    D24{{"MSG-24 Move category"}}
    D28{{"MSG-28 Delete category?"}}

    S01 -->|"More tab"| KHAC
    KHAC -->|"Categories"| S06
    S06 -->|"Create or edit"| S04
    S06 -->|"Hide / show default"| S06
    S06 -->|"Delete category in use"| D24
    D24 -->|"Pick category, confirm"| S06
    D24 -->|"Cancel [assumption]"| S06
    S06 -->|"Delete unused category"| D28
    D28 -->|"Delete or Cancel"| S06
    S04 -->|"Save, opened from management"| S06
    S04 -->|"Invalid name MSG-07<br/>50 reached MSG-08"| S04
    BD --> S01
    S06 -->|"Done"| KT
```

### 1.5 Flow 5 — Recurring transactions

- **Transition table rows (section 4):** 9, 12, 22, 24, 32–46

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Transaction list"]
    KHAC(["More tab"])
    S07["SCR-07 Recurring list"]
    S08["SCR-08 Create / edit recurring"]
    S03["SCR-03 Choose category"]
    S04["SCR-04 Create / edit category"]
    D13{{"This only or<br/>following too? (BR-13)"}}
    D26{{"MSG-26 Delete recurring?"}}

    S01 -->|"More tab"| KHAC
    KHAC -->|"Recurring transactions"| S07
    S07 -->|"Create new"| S08
    S07 -->|"20 templates reached<br/>MSG-08"| S07
    S07 -->|"Tap a template"| S08
    S08 -->|"Open category field"| S03
    S03 -->|"Pick, opened from<br/>recurring form"| S08
    S03 -->|"+ Create new category"| S04
    S04 -->|"Save, opened from<br/>recurring form"| S08
    S04 -->|"Invalid name MSG-07<br/>50 reached MSG-08"| S04
    S08 -->|"Invalid data<br/>or offline"| S08
    S08 -->|"Save when creating<br/>MSG-13"| S07
    S08 -->|"Save when editing"| D13
    D13 -->|"This only"| S07
    D13 -->|"This and following"| S07
    S08 -->|"Delete template"| D26
    D26 -->|"Delete"| S07
    D26 -->|"Cancel"| S08
    S01 -->|"Tap suggestion bar<br/>(Q-16)"| S08
    BD --> S01
    S07 -->|"Done"| KT
```

### 1.6 Flow 6 — Handle a due recurring occurrence

- **Transition table rows (section 4):** 13, 47–50, 54, 55

```mermaid
flowchart TD
    BD@{ shape: sm-circ }
    style BD fill:#222,stroke:#222
    KT@{ shape: fr-circ }
    S01["SCR-01 Transaction list"]
    S09["SCR-09 Awaiting confirmation"]
    S02["SCR-02 Add / edit transaction"]
    P22(["Push notification MSG-22"])
    P23(["Push notification MSG-23"])

    S01 -->|"Tap pending bar"| S09
    P22 -->|"Tap notification"| S09
    S09 -->|"Record or Skip"| S09
    S09 -->|"Edit then record"| S02
    S02 -->|"Error MSG-01 to 06<br/>200 reached MSG-08"| S02
    S02 -->|"Save when editing<br/>then recording"| S09
    P23 -->|"Tap notification"| S01
    BD --> S01
    BD --> P22
    BD --> P23
    S09 -->|"Done"| KT
    S01 -->|"Done"| KT
```

## 2. Screen list

| Code | Screen | Purpose | Function |
|---|---|---|---|
| SCR-01 | Transaction list (home screen) | View newest transactions by day, monthly income / expense totals; has "+" button, search box, filter button, "awaiting confirmation" bar, recurring suggestion bar | F1.02, F1.03, F1.12 |
| SCR-02 | Add / edit transaction | One form, 2 modes: add (type = Expense, date = today) and edit (adds a "Delete" button) | F1.01, F1.04, F1.05, F1.06 |
| SCR-03 | Choose category | AI suggestion at the top (when the field is empty), categories of the same type, "+ Tạo danh mục mới" (create new category) | F1.07, F2.01 |
| SCR-04 | Create / edit category | Enter name, pick an icon from the built-in set, type (chosen only at creation, not changeable when editing); opened from SCR-03 or SCR-06 | F1.08, F1.09 |
| SCR-05 | Filter | Choose month, Income / Expense, category | F1.03 |
| SCR-06 | Manage categories | View Income / Expense categories; hide / show default categories; create, edit, delete custom categories | F1.08, F1.09 |
| SCR-07 | Recurring transaction list | View recurring templates, create a new one | F1.10 |
| SCR-08 | Create / edit recurring transaction | Like the transaction form (no photo) + cycle every 1 day / week / month / year + mode Automatic / Confirm reminder; edit mode has a "Delete template" button | F1.10 |
| SCR-09 | Awaiting confirmation | Pending recurring occurrences, each row with [Ghi nhận] (Record) / [Bỏ qua] (Skip) and a way to edit before recording | F1.11 |

## 3. Flow list

Each flow is one part of `/wireframe`.

| # | Flow | Screens in order | Message / confirmation boxes | Function |
|---|---|---|---|---|
| 1 | Add a transaction | SCR-01 → SCR-02 → SCR-03 → (SCR-04 for quick create) → SCR-02 | MSG-10 | F1.01, F1.06, F1.07, F2.01 |
| 2 | View, filter, search | SCR-01 → SCR-05 → SCR-01 | — | F1.02, F1.03 |
| 3 | Edit, delete a transaction | SCR-01 → SCR-02 (edit mode) → SCR-03 → SCR-02 → SCR-01 | MSG-20 | F1.04, F1.05 |
| 4 | Manage categories | More tab → SCR-06 → SCR-04 → SCR-06 | MSG-24, MSG-28 | F1.08, F1.09 |
| 5 | Recurring transactions | More tab → SCR-07 → SCR-08 → SCR-03 → SCR-08 → SCR-07; SCR-01 → SCR-08 (suggestion) | BR-13 question, MSG-26 | F1.10, F1.12 |
| 6 | Handle a due recurring occurrence | Push MSG-22 / pending bar → SCR-09 → (SCR-02 when editing then recording) → SCR-09; push MSG-23 → SCR-01 | — | F1.11 |

## 4. Screen transition table

Each row = 1 arrow on the diagram. "Back" buttons to the previous screen are not drawn.

| # | From | To | Action | Condition / result | Related codes |
|---|---|---|---|---|---|
| 1 | SCR-01 | SCR-02 | Tap "+" | Opens the add form, type = Expense, date = today | FR-01 |
| 2 | SCR-01 | SCR-02 | Tap a transaction | Opens the form directly in edit mode; no separate "Transaction detail" screen (BA decided 2026-12-20) | FR-12 |
| 3 | SCR-01 | SCR-05 | Tap the filter button | — | FR-10 |
| 4 | SCR-05 | SCR-01 | Apply or close | List shown by the filter | FR-10 |
| 5 | SCR-01 | SCR-01 | Search by note / filter | Searches all months, keeping the active type / category filter. No results → empty state with MSG-27 (shared by search and filter) | FR-10, FR-11, MSG-27 |
| 6 | SCR-02 | SCR-03 | Open the category field | Field empty → call the AI service, a suggestion within ≤ 3 seconds is shown at the top | FR-17, FR-33, BR-03 |
| 7 | SCR-03 | SCR-03 | (automatic) | AI service over 3 seconds, error, or an invalid suggested category (hidden, other type) → list only + MSG-21 | FR-34, MSG-21 |
| 8 | SCR-03 | SCR-02 | Pick a category / keep the suggestion | Opened from the transaction form; category source recorded | FR-17, BR-04 |
| 9 | SCR-03 | SCR-04 | Tap "+ Tạo danh mục mới" | — | FR-17, FR-18 |
| 10 | SCR-04 | SCR-02 | Save a valid category | Opened from SCR-03 of the transaction form → new category selected right away | FR-18 |
| 11 | SCR-04 | SCR-06 | Save a valid category | Opened from SCR-06 | FR-18 |
| 12 | SCR-04 | SCR-04 | Save | Duplicate / wrong-length name → MSG-07; 50 custom categories reached → MSG-08; offline → MSG-05 | FR-18, FR-19, MSG-07, MSG-08 |
| 13 | SCR-02 | SCR-02 | Enter / Save | Amount empty / invalid MSG-01, MSG-02; no category MSG-03; future date MSG-04; offline MSG-05; invalid photo MSG-06; 200 transactions that day reached MSG-08 → keep form | FR-03, FR-04, FR-06, FR-08, FR-14, FR-15, BR-06, BR-17 |
| 14 | SCR-02 | MSG-10 | Save when adding, valid | Save transaction + category source; repeated taps create only 1 (BR-07) | FR-05, FR-07 |
| 15 | MSG-10 | SCR-01 | Tap [Về danh sách] (Back to list) | — | FR-05 |
| 16 | MSG-10 | SCR-02 | Tap [Thêm khoản khác] (Add another) | Empty form, add mode | FR-05 |
| 17 | SCR-02 | SCR-01 | Save when editing, valid | Shows MSG-11; a transaction created by recurring is edited alone (BR-19) | FR-12, MSG-11, BR-19 |
| 18 | SCR-02 | MSG-20 | Tap "Delete" (edit mode) | — | FR-13 |
| 19 | MSG-20 | SCR-01 | Tap [Xoá] (Delete) | Permanent delete, shows MSG-12; a transaction created by recurring is deleted alone (BR-19) | FR-13, BR-09, BR-19 |
| 20 | MSG-20 | SCR-02 | Tap [Huỷ] (Cancel) | Not deleted | FR-13 |
| 21 | MSG-20 | SCR-02 | Tap [Xoá] while offline | Not deleted, shows MSG-05 | FR-13, BR-06 |
| 22 | SCR-01 | More tab | Tap the "More" tab | Product-level tab; tab bar: Transactions · Reports · AI assistant · More. The More tab holds "Categories" and "Recurring transactions" (BA decided 2026-12-20) | — |
| 23 | More tab | SCR-06 | Tap "Categories" | — | FR-18, FR-22 |
| 24 | More tab | SCR-07 | Tap "Recurring transactions" | — | FR-23 |
| 25 | SCR-06 | SCR-04 | Tap create or tap a category | Default category: rename / re-icon only | FR-18, FR-22, BR-15 |
| 26 | SCR-06 | SCR-06 | Hide / show a default category | Default categories have no delete button; offline → MSG-05, no change | FR-22, BR-15 |
| 27 | SCR-06 | MSG-24 | Delete a custom category with transactions / recurring templates | — | FR-20, BR-16 |
| 28 | MSG-24 | SCR-06 | Pick a replacement category (default "Khác" / Other), confirm | Move transactions and recurring templates, delete the category; offline → MSG-05, no change | FR-20, BR-16 |
| 29 | MSG-24 | SCR-06 | Cancel | Not deleted `[assumption]` — Discovery does not list a Cancel button | FR-20 |
| 30 | SCR-06 | MSG-28 | Delete an unused custom category | No transaction / recurring template uses it → ask for confirmation | FR-20, MSG-28 |
| 31 | MSG-28 | SCR-06 | Tap [Xoá] (Delete) or [Huỷ] (Cancel) | Delete → category removed; Cancel → not deleted; offline → MSG-05, not deleted | FR-20 |
| 32 | SCR-07 | SCR-08 | Tap "Create new" | Fewer than 20 templates | FR-23 |
| 33 | SCR-07 | SCR-07 | Tap "Create new" | 20 templates reached → MSG-08 | FR-24, MSG-08 |
| 34 | SCR-07 | SCR-08 | Tap a template | Opens edit mode | FR-26 |
| 35 | SCR-08 | SCR-03 | Open the category field | As row 6 | FR-17, FR-33 |
| 36 | SCR-03 | SCR-08 | Pick a category | Opened from the recurring form | FR-17 |
| 37 | SCR-04 | SCR-08 | Save a valid category | Opened from SCR-03 of the recurring form → new category selected right away | FR-18 |
| 38 | SCR-08 | SCR-08 | Save | Invalid data (MSG-01 → 04) or offline (MSG-05) → keep form | FR-23, BR-06 |
| 39 | SCR-08 | SCR-07 | Save when creating, valid | Shows MSG-13 | FR-23, MSG-13 |
| 40 | SCR-08 | BR-13 question | Save when editing | — | FR-26, BR-13 |
| 41 | BR-13 question | SCR-07 | Choose "This occurrence only" | Recorded occurrences unchanged | FR-26 |
| 42 | BR-13 question | SCR-07 | Choose "This and following occurrences" | Recorded occurrences unchanged | FR-26 |
| 43 | SCR-08 | MSG-26 | Tap "Delete template" | — | FR-27 |
| 44 | MSG-26 | SCR-07 | Tap [Xoá] (Delete) | Delete template, keep recorded transactions, the pending occurrence moves to "Cancelled"; offline → MSG-05, not deleted | FR-27, BR-18 |
| 45 | MSG-26 | SCR-08 | Tap [Huỷ] (Cancel) | Not deleted | FR-27 |
| 46 | SCR-01 | SCR-08 | Tap the recurring suggestion bar | Suggestion bar on SCR-01; recurring form prefilled from the repeated item (BA decided 2026-12-20); how repeats are detected pending Q-16 | FR-32, Q-16 |
| 47 | SCR-01 | SCR-09 | Tap the "n items awaiting confirmation" bar | Shown only when occurrences are pending; together with push notification MSG-22 these are the 2 ways into SCR-09 (BA decided 2026-12-20) | FR-29, FR-31 |
| 48 | Push MSG-22 | SCR-09 | Tap the notification | 8:00 on the due date, Confirm reminder mode | FR-29, BR-11 |
| 49 | SCR-09 | SCR-09 | Tap [Ghi nhận] / [Bỏ qua] on a row | Record → create a transaction dated on the due date; the row leaves the list. Offline → MSG-05, the row stays | FR-30, BR-14 |
| 50 | Push MSG-23 | SCR-01 | Tap the notification | Automatic recurring recorded at 8:00 | FR-28 |
| 51 | SCR-01 | Reports | Tap the "Reports" tab | Goes to Finance Analytics | — |
| 52 | SCR-01 | AI assistant | Tap the "AI assistant" tab | Goes to AI Chatbot | — |
| 53 | SCR-01 | Login | (automatic) | Account logged in on another device → MSG-25, logged out; happens on any screen, drawn as 1 shared arrow from SCR-01 (BA decided 2026-12-20) | BR-01, MSG-25, Q-01 |
| 54 | SCR-09 | SCR-02 | Choose to edit a row before recording | Form prefilled with the occurrence's details; date = due date, not editable (BA decided 2026-12-20) | FR-44, BR-14 |
| 55 | SCR-02 | SCR-09 | Save when editing then recording, valid | Records the transaction like [Ghi nhận] (Record), no 200 / day limit; the row leaves SCR-09. Input error or offline → form kept (row 13) | FR-44, FR-30 |
| 56 | SCR-01 | SCR-01 | Open the list / filter / search while offline | No stale data; show MSG-05 with a "Thử lại" (Retry) button (BA decided 2026-12-20) | FR-09, FR-10, FR-11, BR-06 |

**Not drawn on the diagram, with reasons:**

- Switching Income ↔ Expense clears the category (BR-08, FR-16): no screen change, only SCR-02 / SCR-08 content changes.
- Leaving the app while entering: no draft saved, reopening shows SCR-01 — no dedicated screen or message.
- Recurring due while the phone is off / offline, push service failure: the system still processes it; the user sees the result on SCR-01 / SCR-09 via row 47.
- Tapping [Ghi nhận] / [Bỏ qua] directly on push MSG-22 without opening the app: passes through no screen.

## 5. Open questions

- [ ] Q-01: Which module owns login / sign-up / the 1-device rule? (row 53)
- [ ] Q-16: What counts as a "repeated expense" for suggesting a recurring transaction? (row 46)
