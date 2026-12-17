---
type: diagram-flows
feature: expense-tracking
status: draft
updated: 2026-12-17
lang: en
source: docs/expense-tracking/diagrams/expense-tracking-flows.md
sources:
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
---

# Expense Tracking — Flows

> View as diagrams: [expense-tracking-flows.en.html](expense-tracking-flows.en.html)

Detailed flow diagrams — source for this feature's FRD. The SRS does not link to this file (it holds only overview diagrams).

Not drawn in this file, with reasons:

- **View, filter, search (Discovery 5.2 steps 1–3):** almost linear, the only branch is "no results" — already in the user flow, flow 2.
- **Recurring transactions (Discovery 5.3):** 3 roles (User, Automatic scheduler, Push notification service) → `/diagram-swimlane`; lifecycle of a recurring run → `/diagram-state`.
- **AI service call over time** (3-second wait, error) → `/diagram-sequence`; here it is only one branch point.
- **Hide / show default categories:** 1 step, no branching (BR-15, FR-22).

## 1. Add transaction

- **Type:** activity — 2 roles (User, App), several branch points (diagram-selection.md section 1, row 6)
- **Scope:** from tapping "+" until saved (MSG-10); choosing a category is drawn separately in section 1.1
- **Related:** F1.01, F1.06, F1.07, F2.01; FR-01 → FR-08, FR-15; BR-02, BR-04 → BR-07, BR-17; DEC-10, DEC-12; MSG-01 → MSG-08, MSG-10

```mermaid
flowchart TD
    S(["Tap + (F1.01)"])
    A["Open form: type Expense,<br/>date today"]
    B["Enter type, amount, date<br/>note, photo"]
    C1{"Data valid?"}
    E1["Show field error<br/>MSG-01, 02, 04, 06"]
    D["Choose category<br/>(section 1.1)"]
    L["Tap Save"]
    C2{"Category chosen?"}
    E2["Show MSG-03"]
    C3{"Online?"}
    E3["MSG-05, keep form"]
    C4{"Already 200<br/>transactions today?"}
    E4(["MSG-08, not saved"])
    SV["Save transaction and<br/>category source (BR-04)"]
    M10{"MSG-10: what next?"}
    E(["Back to list"])

    S --> A
    A --> B
    B --> C1
    C1 -->|"No"| E1
    E1 --> B
    C1 -->|"Yes"| D
    D --> L
    L --> C2
    C2 -->|"No"| E2
    E2 --> D
    C2 -->|"Yes"| C3
    C3 -->|"No"| E3
    E3 --> L
    C3 -->|"Yes"| C4
    C4 -->|"Yes"| E4
    C4 -->|"No"| SV
    SV --> M10
    M10 -->|"Back to list"| E
    M10 -->|"Add another"| A
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | Tap + → Open form | Default type Expense, default date today | FR-01 |
| 2 | Enter details | Required: type, amount, date; optional: note (≤ 200 characters), 1 JPG / PNG photo ≤ 5MB. Switching Income ↔ Expense after choosing a category clears the category (BR-08) | FR-02, FR-14, FR-16 |
| 3 | Data valid? | Amount 1,000 – 10,000,000,000 VND; date not in the future; photo has valid format and size. Invalid → error at the field, form kept | FR-03, FR-04, FR-14, BR-05 |
| 4 | Choose category | See section 1.1 | FR-17, FR-33 |
| 5 | Category chosen? | Category is required and must match the transaction type | FR-15, BR-02 |
| 6 | Online? | Offline → not saved, data kept on the form | FR-06, BR-06 |
| 7 | Already 200 transactions today? | Checked on Save, counting transactions **created** that day | FR-08, BR-17, DEC-10, DEC-12 |
| 8 | Save transaction | Stores the category source; tapping Save repeatedly creates only 1 transaction | FR-05, FR-07, BR-04, BR-07 |
| 9 | MSG-10: what next? | [Về danh sách] (Back to list) → SCR-01; [Thêm khoản khác] (Add another) → empty form | FR-05 |

Not drawn: leaving the app while entering → no draft saved, the form is empty on return (Discovery section 10).

### 1.1 Choose category

- **Type:** activity — small diagram for step 4 of section 1, shared with the recurring transaction form
- **Scope:** from opening the category field until a category is chosen
- **Related:** F1.07, F1.08, F2.01; FR-17, FR-18, FR-19, FR-33, FR-34; BR-03, BR-04, BR-17; DEC-03; MSG-07, MSG-08, MSG-21

```mermaid
flowchart TD
    S(["Open category field"])
    C1{"Field empty?"}
    AI["Send transaction details<br/>to AI service"]
    C2{"Reply within 3 seconds?"}
    SG["Show 1 suggestion<br/>at top of list"]
    NS["Show list only<br/>with MSG-21"]
    LS["Show categories<br/>of same type"]
    C3{"User chooses"}
    N["Enter new category name"]
    C4{"Name valid and<br/>under 50?"}
    E4["MSG-07 or MSG-08"]
    E(["Category chosen<br/>source stored (BR-04)"])

    S --> C1
    C1 -->|"Yes"| AI
    C1 -->|"No"| LS
    AI --> C2
    C2 -->|"Yes"| SG
    C2 -->|"No"| NS
    SG --> C3
    NS --> C3
    LS --> C3
    C3 -->|"Keep AI suggestion"| E
    C3 -->|"Pick existing"| E
    C3 -->|"Create new"| N
    N --> C4
    C4 -->|"No"| E4
    E4 --> N
    C4 -->|"Yes"| E
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | Field empty? | The AI service is asked only when the category field is empty, even if there is no note yet | BR-03, DEC-03, FR-33 |
| 2 | Reply within 3 seconds? | Yes → 1 suggestion at the top of the list. Over 3 seconds or error → no suggestion, show MSG-21, choosing and saving work as usual | FR-33, FR-34, MSG-21 |
| 3 | User chooses | "Keep AI suggestion" only exists when there is a suggestion. Category source is stored by how it was chosen: kept suggestion / picked by user / newly created | FR-17, BR-04 |
| 4 | Name valid and under 50? | Name 2–30 characters, unique within the same type (MSG-07); already 50 custom categories (MSG-08) | FR-18, FR-19, BR-17 |
| 5 | Category chosen | A newly created category is selected immediately | FR-18 |

## 2. Edit, delete transaction

The two branches split right after opening a transaction, so they are drawn as 2 diagrams. Both start from: tap a transaction in the list → the form opens in edit mode (SCR-02).

### 2.1 Edit transaction

- **Type:** activity — 2 roles, with branching (diagram-selection.md section 1, row 6)
- **Scope:** from opening the transaction until updated (MSG-11)
- **Related:** F1.04; FR-12; BR-05, BR-06, BR-08, BR-19; MSG-01 → MSG-06, MSG-11

```mermaid
flowchart TD
    S(["Tap a transaction (F1.04)"])
    ED["Edit details, re-choose<br/>category if needed"]
    C1{"Data valid?"}
    E1["Show field error<br/>MSG-01 to 04, 06"]
    C2{"Online?"}
    E2["MSG-05, keep form"]
    SV["Update only this<br/>transaction (BR-19)"]
    E(["MSG-11 Updated"])

    S --> ED
    ED --> C1
    C1 -->|"No"| E1
    E1 --> ED
    C1 -->|"Yes"| C2
    C2 -->|"No"| E2
    E2 --> ED
    C2 -->|"Yes"| SV
    SV --> E
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | Edit details | As when adding: switching Income ↔ Expense clears the category; choose a category as in section 1.1 | FR-12, FR-16, BR-08 |
| 2 | Data valid? | Same checks as when adding, including "category chosen" (MSG-03) | FR-03, FR-04, FR-14, FR-15 |
| 3 | Online? | Offline → not saved, form kept | FR-06, BR-06 |
| 4 | Update | Transaction created by a recurring rule: only that transaction changes, the recurring template does not | FR-12, BR-19 |

### 2.2 Delete transaction

- **Type:** activity — 2 roles, with branching (diagram-selection.md section 1, row 6)
- **Scope:** from tapping "Delete" in the edit form until deleted (MSG-12)
- **Related:** F1.05; FR-13; BR-06, BR-09, BR-19; DEC-04; MSG-05, MSG-12, MSG-20

```mermaid
flowchart TD
    S(["Tap Delete in edit form (F1.05)"])
    C1{"MSG-20: Delete<br/>this transaction?"}
    BK(["Back to edit form"])
    C2{"Online?"}
    E2["MSG-05, not deleted"]
    DL["Permanently delete only<br/>this one (BR-09, BR-19)"]
    E(["MSG-12 Deleted"])

    S --> C1
    C1 -->|"Cancel"| BK
    C1 -->|"Delete"| C2
    C2 -->|"No"| E2
    E2 --> BK
    C2 -->|"Yes"| DL
    DL --> E
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | MSG-20: Delete this transaction? | Always asks for confirmation; [Huỷ] (Cancel) returns to the form | FR-13, BR-09, DEC-04 |
| 2 | Online? | Offline → not deleted | FR-13, BR-06 |
| 3 | Permanently delete | No trash bin; a transaction created by a recurring rule is deleted alone, the template is unchanged | BR-09, BR-19 |

## 3. Manage categories

Create / edit and delete are 2 separate actions on the Manage categories screen (SCR-06), so they are drawn as 2 diagrams. Hide / show a default category is a single step — not drawn.

### 3.1 Create, edit category

- **Type:** activity — 2 roles, with branching (diagram-selection.md section 1, row 6)
- **Scope:** from tapping create / tapping a category until saved
- **Related:** F1.08, F1.09; FR-18, FR-19, FR-22; BR-15, BR-17; MSG-07, MSG-08

```mermaid
flowchart TD
    S(["Tap create or<br/>tap a category"])
    N["Enter / edit name, icon<br/>type (create only)"]
    C1{"Name 2–30 characters,<br/>not a duplicate?"}
    E1["Show MSG-07"]
    C2{"Creating and already<br/>50 custom categories?"}
    E2(["MSG-08, not created"])
    E(["Category saved"])

    S --> N
    N --> C1
    C1 -->|"No"| E1
    E1 --> N
    C1 -->|"Yes"| C2
    C2 -->|"Yes"| E2
    C2 -->|"No"| E
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | Enter / edit | Default categories: only name and icon can change; custom categories: name and icon can be edited | FR-18, FR-22, BR-15 |
| 2 | Name valid? | 2–30 characters, unique within the same type | FR-18, MSG-07 |
| 3 | Creating and already 50? | Applies only when creating; editing has no limit | FR-19, BR-17, MSG-08 |

### 3.2 Delete a custom category

- **Type:** activity — 2 roles, with branching (diagram-selection.md section 1, row 6)
- **Scope:** from tapping delete on a custom category until deleted; default categories have no delete button (BR-15)
- **Related:** F1.08; FR-20; BR-15, BR-16; MSG-24; Q-17

```mermaid
flowchart TD
    S(["Tap delete custom category"])
    C1{"Used by transactions or<br/>recurring templates?"}
    M24{"MSG-24: choose a<br/>replacement category"}
    MV["Move transactions and<br/>templates to chosen one"]
    C2{"Confirm delete?<br/>[assumption] (Q-17)"}
    BK(["Not deleted"])
    E(["Category deleted"])

    S --> C1
    C1 -->|"Yes"| M24
    M24 -->|"Confirm"| MV
    M24 -->|"Cancel [assumption]"| BK
    MV --> E
    C1 -->|"No"| C2
    C2 -->|"Delete"| E
    C2 -->|"Cancel"| BK
```

| # | Step / element | Description | Related codes |
|---|---|---|---|
| 1 | Used by transactions or recurring templates? | Counts both transactions and recurring templates that use this category | FR-20, BR-16 |
| 2 | MSG-24: choose a replacement category | Default "Khác" (Other); the Cancel button is an `[assumption]` — not stated in Discovery | FR-20, MSG-24 |
| 3 | Move then delete | Transactions and recurring templates move to the chosen category, then the category is deleted | FR-20, BR-16 |
| 4 | Confirm delete? | Unused category: whether to ask for confirmation awaits Q-17; drawn per the "ask" proposal | Q-17 |

## Open questions

- [ ] Q-17: When deleting a custom category with no transactions / recurring templates, should the app ask for confirmation? (section 3.2)
