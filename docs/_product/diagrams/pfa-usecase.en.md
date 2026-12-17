---
type: diagram-usecase
feature: _product
status: draft
updated: 2026-12-17
lang: en
source: docs/_product/diagrams/pfa-usecase.md
sources:
  - docs/_product/feature-list.md
  - docs/_product/product-scope.md
  - docs/_product/project-profile.md
  - docs/_product/srs/pfa-srs.md
---

# Personal Finance Assistant — Use case

> View as diagram: [pfa-usecase.en.html](pfa-usecase.en.html)

## 1. Product-wide use case

- **Type:** use case — who can do what with the product, grouped by module (diagram-selection.md section 1, row 2)
- **Scope:** the 20 Must / Should / Could functions in the Feature List; the 4 Won't functions (F1.13, F1.14, F1.15, F4.03) and Login (Q-01, not yet in any module) are not drawn
- **Related:** F1.01 → F1.12, F2.01, F2.02, F3.01 → F3.04, F4.01, F4.02; BR-02, BR-03, BR-04, BR-11; Q-05, Q-16

```plantuml
@startuml
left to right direction
skinparam packageStyle rectangle

actor "User" as U
actor "System\n(scheduler)" as SYS
actor "AI service" as AI
actor "Push notification\nservice" as PUSH

rectangle "Personal Finance Assistant" {
  rectangle "F1 Expense Tracking" {
    usecase "F1.01 Add a transaction" as UC0101
    usecase "F1.02 View the transaction list" as UC0102
    usecase "F1.03 Filter / search transactions" as UC0103
    usecase "F1.04 Edit a transaction" as UC0104
    usecase "F1.05 Delete a transaction" as UC0105
    usecase "F1.06 Attach a receipt photo" as UC0106
    usecase "F1.07 Choose a category" as UC0107
    usecase "F1.08 Manage custom categories" as UC0108
    usecase "F1.09 Customize default categories" as UC0109
    usecase "F1.10 Create / edit a recurring transaction" as UC0110
    usecase "F1.11 Confirm / skip a recurring occurrence" as UC0111
    usecase "F1.11 Record / remind recurring at 8:00" as UC0111S
    usecase "F1.12 Suggest a recurring transaction (Q-16)" as UC0112
  }
  rectangle "F2 AI Categorization" {
    usecase "F2.01 Suggest a category" as UC0201
    usecase "F2.02 Learn from user\nchoices [assumption]" as UC0202
  }
  rectangle "F3 Finance Analytics" {
    usecase "F3.01 View report by period" as UC0301
    usecase "F3.02 View report by category" as UC0302
    usecase "F3.03 Export data" as UC0303
    usecase "F3.04 Set a budget (Q-05)" as UC0304
  }
  rectangle "F4 AI Chatbot" {
    usecase "F4.01 Ask about transactions, spending" as UC0401
    usecase "F4.02 Ask about reports, trends" as UC0402
  }
}

U -- UC0101
U -- UC0102
U -- UC0104
U -- UC0105
U -- UC0108
U -- UC0109
U -- UC0110
U -- UC0111
U -- UC0301
U -- UC0302
U -- UC0303
U -- UC0304
U -- UC0401
U -- UC0402
SYS -- UC0111S

UC0201 -- AI
UC0401 -- AI
UC0402 -- AI
UC0111S -- PUSH

UC0101 ..> UC0107 : <<include>>
UC0110 ..> UC0107 : <<include>>
UC0107 ..> UC0202 : <<include>>
UC0201 ..> UC0107 : <<extend>>
UC0108 ..> UC0107 : <<extend>>
UC0106 ..> UC0101 : <<extend>>
UC0103 ..> UC0102 : <<extend>>
UC0112 ..> UC0110 : <<extend>>
@enduml
```

### Actors

| Actor | Kind | Description | Connected to |
|---|---|---|---|
| User | Primary | Individual user; no administrator role | 14 use cases the user performs |
| System (scheduler) | Primary | Work that runs on a schedule | F1.11 Record / remind recurring at 8:00 |
| AI service | Secondary | External service suggesting categories and answering questions | F2.01, F4.01, F4.02 |
| Push notification service | Secondary | External service delivering MSG-22, MSG-23 to the phone | F1.11 Record / remind recurring at 8:00 |

### Include / extend relationships

| # | From | To | Kind | Reason | Related codes |
|---|---|---|---|---|---|
| 1 | F1.01 Add a transaction | F1.07 Choose a category | include | Always happens: category is mandatory | BR-02 |
| 2 | F1.10 Create / edit a recurring transaction | F1.07 Choose a category | include | Always happens: recurring templates also require a category | BR-02, FR-23 |
| 3 | F1.07 Choose a category | F2.02 Learn from user choices | include `[assumption]` | The category source is always recorded; using it for learning is an assumption | BR-04, FR-35 |
| 4 | F2.01 Suggest a category | F1.07 Choose a category | extend | Only when the category field is empty | BR-03, FR-33 |
| 5 | F1.08 Manage custom categories | F1.07 Choose a category | extend | Optional: "+ Tạo danh mục mới" (create new category) right in the form | FR-17, FR-18 |
| 6 | F1.06 Attach a receipt photo | F1.01 Add a transaction | extend | Optional | FR-14 |
| 7 | F1.03 Filter / search transactions | F1.02 View the transaction list | extend | Optional | FR-10, FR-11 |
| 8 | F1.12 Suggest a recurring transaction | F1.10 Create / edit a recurring transaction | extend | Only when the app detects a repeated expense | FR-32, Q-16 |

**Not drawn, with reasons:** Login (not yet in any module — Q-01); F4 reading F3's report results (shared data, not a user task — see [pfa-context.en.md](pfa-context.en.md) section 2); the 4 Won't functions.

## Open questions

- [ ] Q-01: Which module owns login / sign-up / the 1-device rule?
- [ ] Q-05: Does Finance Analytics include budgeting by category / month?
- [ ] Q-16: What counts as a "repeated expense" for suggesting a recurring transaction?
