---
type: diagram-sequence
feature: expense-tracking
status: draft
updated: 2026-12-22
lang: en
source: docs/expense-tracking/diagrams/expense-tracking-sequence.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_product/srs/pfa-srs.md
---

# Expense Tracking — Sequence

> View as diagram: [expense-tracking-sequence.en.html](expense-tracking-sequence.en.html)

Notation (UML 2.5): stick figure = user · solid arrowhead = call that waits · open arrowhead = send without waiting (the app carries on) · dashed = reply · `alt` frame = cases, guard shown in [ ] · number before a message = order.

## 1. F2.01 Category suggestion

- **Type:** sequence — calls the AI service, waits at most 3 seconds, has timeout and invalid-answer cases (diagram-selection.md section 1, row 5)
- **Scope:** starts when the user opens the category field on SCR-02 / SCR-08 … ends when a category is chosen and the category source recorded
- **Related:** F2.01, F1.07, FRD section 3.12; FR-33, FR-34; BR-03, BR-04; MSG-21; NFR-07

```mermaid
sequenceDiagram
    autonumber
    actor U as User
    participant A as App
    participant AI as AI service
    U->>A: Open the category field
    alt Field already has a category (BR-03)
        A-->>U: SCR-03 with the list only
    else Field is empty
        A-)AI: Send type, amount, note (NFR-07)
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

| # | Message / element | Description | Related codes |
|---|---|---|---|
| 1 | Open the category field | On SCR-02 (transaction) or SCR-08 (recurring template); even with no note yet | FRD 3.12 step 1 |
| 2 | Field already has a category | The AI service is not asked | FRD 3.12 step 1a; BR-03 |
| 3 | Send to the AI service | Sent without waiting — the list shows at once. Only type, amount, note — never the photo, name, email, phone number | FRD 3.12 step 2; FR-33, NFR-07 |
| 4 | Wait at most 3 seconds | The list shows at once; a suggestion arriving within 3 seconds is inserted at the top | FRD 3.12 steps 3–4; BR-03 |
| 5–7 | Check the suggestion | Must be a visible category, same type as the form, in the account's category set; invalid → treated as a timeout | FRD 3.12 step 5, 5a (BA decided 2026-12-20) |
| 8 | Over 3 seconds or error | Show MSG-21; a late answer is ignored; the user still picks and saves normally | FRD 3.12 step 4a; FR-34 |
| 9–14 | Category source | Kept suggestion / Picked / Newly created — recorded when the transaction is saved | FRD 3.12 steps 6, 6a, 6b; BR-04 |

## Open questions

- None.
