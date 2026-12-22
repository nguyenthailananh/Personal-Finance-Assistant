---
type: diagram-usecase
feature: _product
status: draft
updated: 2026-12-22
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

Scope: the 20 Must / Should / Could functions in the Feature List, split into 4 sections by function group so each diagram stays readable (≤ 8 use cases per section). The 4 Won't functions (F1.13, F1.14, F1.15, F4.03) and Login (Q-01, not yet in any module) are not drawn. F4 reading F3's report results is shared data, not a user task — see the module flow in [product-scope.en.md](../product-scope.en.md) section 3. SRS section 3 links to this file.

Notation (UML 2.5): stick figure = actor, outside the boundary; `<<system>>` = non-human actor; ellipse = use case; frame = product boundary; plain line without arrowhead = actor takes part in the use case; dashed «include» = always pulled in, «extend» = optional extension (arrow points to the base use case).

| Actor | Kind | Description | In sections |
|---|---|---|---|
| User | Primary | Individual user; no administrator role | 1, 2, 3, 4 |
| System (scheduler) | Primary | Work that runs on a schedule | 3 |
| AI service | Secondary | External service suggesting categories and answering questions | 2, 4 |
| Push notification service | Secondary | External service delivering MSG-22, MSG-23 to the phone | 3 |

## 1. Transactions

- **Type:** use case — who can do what, group "Transactions" (diagram-selection.md section 1, row 2)
- **Scope:** 7 use case
- **Related:** F1.01 → F1.07; FR-01 → FR-17; BR-02

```plantuml
@startuml
left to right direction
skinparam shadowing false
skinparam ArrowColor #555555
skinparam usecase {
  BackgroundColor #EEF2FF
  BorderColor #6366F1
}
skinparam rectangle {
  BorderColor #94A3B8
}

actor "User" as U

rectangle "Personal Finance Assistant — Transactions" {
  usecase "F1.01 Add a transaction" as UC0101
  usecase "F1.02 View the transaction list" as UC0102
  usecase "F1.03 Filter / search transactions" as UC0103
  usecase "F1.04 Edit a transaction" as UC0104
  usecase "F1.05 Delete a transaction" as UC0105
  usecase "F1.06 Attach a receipt photo" as UC0106
  usecase "F1.07 Choose a category" as UC0107
}

U -- UC0101
U -- UC0102
U -- UC0104
U -- UC0105

UC0101 ..> UC0107 : <<include>>
UC0106 ..> UC0101 : <<extend>>
UC0103 ..> UC0102 : <<extend>>
@enduml
```

| # | From | To | Kind | Reason | Related codes |
|---|---|---|---|---|---|
| 1 | F1.01 Add a transaction | F1.07 Choose a category | include | Always happens: category is mandatory | BR-02 |
| 2 | F1.06 Attach a receipt photo | F1.01 Add a transaction | extend | Optional | FR-14 |
| 3 | F1.03 Filter / search transactions | F1.02 View the transaction list | extend | Optional | FR-10, FR-11 |

## 2. Categories and AI suggestion

- **Type:** use case — who can do what, group "Categories and AI suggestion" (diagram-selection.md section 1, row 2)
- **Scope:** 5 use case
- **Related:** F1.07, F1.08, F1.09, F2.01, F2.02; FR-15 → FR-22, FR-33 → FR-35; BR-03, BR-04, BR-15, BR-16

```plantuml
@startuml
left to right direction
skinparam shadowing false
skinparam ArrowColor #555555
skinparam usecase {
  BackgroundColor #EEF2FF
  BorderColor #6366F1
}
skinparam rectangle {
  BorderColor #94A3B8
}

actor "User" as U

rectangle "Personal Finance Assistant — Categories and AI suggestion" {
  usecase "F1.07 Choose a category" as UC0107
  usecase "F1.08 Manage custom categories" as UC0108
  usecase "F1.09 Customize default categories" as UC0109
  usecase "F2.01 Suggest a category" as UC0201
  usecase "F2.02 Learn from user\nchoices [assumption]" as UC0202
}

actor "AI service" as AI <<system>>

U -- UC0107
U -- UC0108
U -- UC0109
UC0201 -- AI

UC0201 ..> UC0107 : <<extend>>
UC0108 ..> UC0107 : <<extend>>
UC0107 ..> UC0202 : <<include>>
@enduml
```

| # | From | To | Kind | Reason | Related codes |
|---|---|---|---|---|---|
| 1 | F2.01 Suggest a category | F1.07 Choose a category | extend | Only when the category field is empty | BR-03, FR-33 |
| 2 | F1.08 Manage custom categories | F1.07 Choose a category | extend | Optional: "+ Tạo danh mục mới" (create new category) right in the form | FR-17, FR-18 |
| 3 | F1.07 Choose a category | F2.02 Learn from user choices [assumption] | include | The category source is always recorded; using it for learning is an `[assumption]` | BR-04, FR-35 |

## 3. Recurring transactions

- **Type:** use case — who can do what, group "Recurring transactions" (diagram-selection.md section 1, row 2)
- **Scope:** 5 use case
- **Related:** F1.10, F1.11, F1.12; FR-23 → FR-32; BR-10 → BR-14; Q-16

```plantuml
@startuml
left to right direction
skinparam shadowing false
skinparam ArrowColor #555555
skinparam usecase {
  BackgroundColor #EEF2FF
  BorderColor #6366F1
}
skinparam rectangle {
  BorderColor #94A3B8
}

actor "User" as U
actor "System\n(scheduler)" as SYS <<system>>

rectangle "Personal Finance Assistant — Recurring transactions" {
  usecase "F1.10 Create / edit a recurring transaction" as UC0110
  usecase "F1.11 Confirm / skip a recurring occurrence" as UC0111
  usecase "F1.11 Record / remind recurring at 8:00" as UC0111S
  usecase "F1.12 Suggest a recurring transaction (Q-16)" as UC0112
  usecase "F1.07 Choose a category" as UC0107
}

actor "Push notification\nservice" as PUSH <<system>>

U -- UC0110
U -- UC0111
SYS -- UC0111S
UC0111S -- PUSH

UC0110 ..> UC0107 : <<include>>
UC0112 ..> UC0110 : <<extend>>
@enduml
```

| # | From | To | Kind | Reason | Related codes |
|---|---|---|---|---|---|
| 1 | F1.10 Create / edit a recurring transaction | F1.07 Choose a category | include | Always happens: recurring templates also require a category (F1.07: see section 2) | BR-02, FR-23 |
| 2 | F1.12 Suggest a recurring transaction (Q-16) | F1.10 Create / edit a recurring transaction | extend | Only when the app detects a repeated expense | FR-32, Q-16 |

## 4. Reports and Chatbot

- **Type:** use case — who can do what, group "Reports and Chatbot" (diagram-selection.md section 1, row 2)
- **Scope:** 6 use case
- **Related:** F3.01 → F3.04, F4.01, F4.02; FR-36 → FR-43; Q-05

```plantuml
@startuml
left to right direction
skinparam shadowing false
skinparam ArrowColor #555555
skinparam usecase {
  BackgroundColor #EEF2FF
  BorderColor #6366F1
}
skinparam rectangle {
  BorderColor #94A3B8
}

actor "User" as U

rectangle "Personal Finance Assistant — Reports and Chatbot" {
  usecase "F3.01 View report by period" as UC0301
  usecase "F3.02 View report by category" as UC0302
  usecase "F3.03 Export data" as UC0303
  usecase "F3.04 Set a budget (Q-05)" as UC0304
  usecase "F4.01 Ask about transactions, spending" as UC0401
  usecase "F4.02 Ask about reports, trends" as UC0402
}

actor "AI service" as AI <<system>>

U -- UC0301
U -- UC0302
U -- UC0303
U -- UC0304
U -- UC0401
U -- UC0402
UC0401 -- AI
UC0402 -- AI
@enduml
```

No include / extend relationships: each task is independent; F4.01, F4.02 use the AI service to answer.

## Open questions

- [ ] Q-01: Which module owns login / sign-up / the 1-device rule?
- [ ] Q-05: Does Finance Analytics include budgeting by category / month?
- [ ] Q-16: What counts as a "repeated expense" for suggesting a recurring transaction?
