---
type: wireframe-index
feature: expense-tracking
status: draft
updated: 2026-12-23
lang: en
source: expense-tracking-wireframes.md
sources:
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
  - docs/_shared/screen-patterns.md
---

# Expense Tracking — Wireframe index

- **Figma file:** [PFA Wireframe](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00) — page `expense-tracking`, one Section per flow
- **Shared states:** [screen-patterns.en.md](../../_shared/screen-patterns.en.md) (patterns P-01 → P-08)
- Grey low-fi wireframes, 375 × 812 mobile frame; one file per flow, following user flow section 3.

> Diagram: [expense-tracking-userflow.en.html](../diagrams/expense-tracking-userflow.en.html)

## 1. Flow list

| Flow | Name | File | Screens | Figma | Status |
|---|---|---|---|---|---|
| 1 | Add a transaction | — | SCR-01, SCR-02, SCR-03, SCR-04 | — | Not drawn |
| 2 | View, filter, search | [expense-tracking-flow-2.en.md](expense-tracking-flow-2.en.md) | SCR-01, SCR-05 | [Section Flow 2](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-218) | Draft — pending Q-24 → Q-27 |
| 3 | Edit, delete a transaction | [expense-tracking-flow-3.en.md](expense-tracking-flow-3.en.md) | SCR-01, SCR-02, SCR-03 | [Section Flow 3](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-267) | Draft — pending Q-28 |
| 4 | Manage categories | — | SCR-06, SCR-04 | — | Not drawn |
| 5 | Recurring transactions | — | SCR-07, SCR-08, SCR-03, SCR-04 | — | Not drawn |
| 6 | Handle due recurring occurrences | — | SCR-09, SCR-01, SCR-02 | — | Not drawn |

## 2. Screen list

A screen used in several flows is drawn in full in the flow named in "Drawn in full in"; other flows draw only what differs.

| SCR | Name | Drawn in full in | Figma |
|---|---|---|---|
| SCR-01 | Transaction list | [Flow 2 section 1](expense-tracking-flow-2.en.md#1-scr-01-transaction-list) | [frame](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-3) |
| SCR-02 | Add / edit transaction | [Flow 3 section 2](expense-tracking-flow-3.en.md#2-scr-02-add--edit-transaction) — edit mode; add mode noted as differences in Flow 1 | [frame](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-2) |
| SCR-03 | Choose category | [Flow 3 section 3](expense-tracking-flow-3.en.md#3-scr-03-choose-category) | [frame](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-128) |
| SCR-04 | Create / edit category | — | — |
| SCR-05 | Filter | [Flow 2 section 2](expense-tracking-flow-2.en.md#2-scr-05-filter) | [frame](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-156) |
| SCR-06 | Manage categories | — | — |
| SCR-07 | Recurring transaction list | — | — |
| SCR-08 | Create / edit recurring transaction | — | — |
| SCR-09 | Pending confirmation | — | — |
