---
type: wireframe
feature: expense-tracking
status: draft
updated: 2026-12-23
lang: en
source: expense-tracking-flow-2.md
sources:
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_shared/screen-patterns.md
---

# Expense Tracking — Wireframe Flow 2: View, filter, search

- **Flow:** 2 — View, filter, search, per user flow section 1.2; screens: SCR-01 → SCR-05 → SCR-01
- **Functions:** F1.02, F1.03 · **FR:** FR-09, FR-10, FR-11
- **Wireframe index:** [expense-tracking-wireframes.en.md](expense-tracking-wireframes.en.md)
- **Figma:** [Flow 2 — Xem, lọc, tìm](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-218) (file "PFA Wireframe", page `expense-tracking`; Figma labels are in Vietnamese)

> Diagram: [expense-tracking-userflow.en.html](../diagrams/expense-tracking-userflow.en.html)

How to read: 40-character frame = mobile screen · `(n)` = element number, matching the table's `#` column and the number badges in Figma · `[ Button ]` · `[____]` input · `(•)` single choice · `[x]` multiple choice · `{o}` = category icon · `═══` tab bar · `UF n` = row n of the user flow's screen transition table · data shown is sample data. App messages stay in Vietnamese; translations are in the message table below.

App messages on this flow:

| MSG | Vietnamese (on the app) | English translation |
|---|---|---|
| MSG-05 | "Không có kết nối mạng. Vui lòng thử lại" + "Thử lại" | "No network connection. Please try again" + "Retry" |
| MSG-27 | "Không tìm thấy giao dịch phù hợp" | "No matching transactions found" |
| MSG-29 | "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên" | "No transactions yet. Tap + to record your first one" |

## 1. SCR-01 Transaction list

Main screen of the Transactions tab: view the latest transactions grouped by day, plus the month's total income / expense; search, filter, add and edit start here. Entered from: opening the app / "Transactions" tab, or returning from SCR-05. Functions: F1.02, F1.03; FR-09, FR-10, FR-11. This screen is drawn in full here; other flows point back to this section.

> Figma: [SCR-01 Danh sách giao dịch](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-3)

```text
┌──────────────────────────────────────┐
│ Transactions (1)                     │
│ December 2026 (2)                    │
│ ┌──────────────────────────────────┐ │
│ │ Total income   Total expense (3) │ │
│ │ +15.000.000 đ  -4.250.000 đ      │ │
│ └──────────────────────────────────┘ │
│ [ Search by note _____ ](4) [Fil](5) │
│ [ 2 pending confirmations     › ](6) │
│ [ Suggest: recurring "Rent"?  › ](7) │
│ Today · 22/12/2026 (8)               │
│ {o} Food & drink         -85.000 đ   │
│     Breakfast pho                (9) │
│ {o} Transport            -62.000 đ   │
│     Grab to work                     │
│ 21/12/2026                           │
│ {o} Salary           +15.000.000 đ   │
│     December salary                  │
│ {o} Shopping            -450.000 đ   │
│     Jacket                           │
│                            (10)[ + ] │
│══════════════════════════════════════│
│ Transactions Reports AI assist. More │
│                                 (11) │
└──────────────────────────────────────┘
```

| # | Element | Type | Required | Validation / limits | Display / default | On tap / input | Error | Codes |
|---|---|---|---|---|---|---|---|---|
| 1 | Title "Giao dịch" (Transactions) | Title | — | — | Always shown | — | — | F1.02 |
| 2 | Month being viewed | Display text | — | — | Defaults to the current month, format "Tháng MM/YYYY" [assumption]; month is changed in SCR-05 (3) — whether to add a month switcher on this screen: Q-24 | — | — | FR-09, FR-10 |
| 3 | Total income / total expense | Display text | — | — | For the month being viewed, format `1.000.000 đ`; income with "+", expense with "-" [assumption]; empty month or no transactions = 0 đ | — | — | FR-09, NFR-10 |
| 4 | Search-by-note box | Text input | No | — | Placeholder "Tìm theo ghi chú" (Search by note) | Typing → searches notes across **all months**, partial match, case-insensitive, with or without Vietnamese diacritics; keeps the type / category filter in force (UF 5) | No results → MSG-27 in the middle of the list area; offline → MSG-05 + "Thử lại" (UF 56) | FR-11 |
| 5 | "Lọc" (Filter) button | Button | — | — | "Lọc"; while filtering shows "Lọc (n)" = number of non-default conditions [assumption] (Q-26) | → SCR-05 (UF 3) | — | FR-10 |
| 6 | "Có n khoản chờ xác nhận" (n pending confirmations) bar | Notice bar | — | — | Shown only when a recurring occurrence is "Pending confirmation" | → SCR-09 (UF 47, Flow 6) | — | FR-29, FR-31 |
| 7 | Recurring-suggestion bar | Notice bar | — | — | Shown only when a repeating expense is detected — detection rule pending Q-16; text in the sketch is an example | → SCR-08 pre-filled (UF 46, Flow 5) | — | FR-32, Q-16 |
| 8 | Day group header | Display text | — | — | Transactions grouped by day, newest day first; today shows "Hôm nay · dd/mm/yyyy" [assumption] | — | — | FR-09 |
| 9 | Transaction row | List row | — | — | Category icon + name, note (if any), amount (income "+", expense "-" [assumption]); newest first | → SCR-02 edit mode (UF 2, Flow 3) | — | FR-09, FR-12 |
| 10 | "+" button | Button | — | — | Always shown, floating bottom right | → SCR-02 add mode, type = Expense, date = today (UF 1, Flow 1) | — | FR-01 |
| 11 | Tab bar | Tab | — | — | Giao dịch (selected) · Báo cáo · Trợ lý AI · Khác (Transactions · Reports · AI assistant · More) | Reports (UF 51), AI assistant (UF 52), More (UF 22) | — | — |

**Screen states**

| State | When | What the screen shows | MSG |
|---|---|---|---|
| With data | The month being viewed has transactions | As sketched above | — |
| Loading | Opening, applying a filter, searching | Per pattern P-01 | — |
| Empty — no transactions at all | The account has no transactions yet | Per pattern P-02; (3) = 0 đ, (4), (5), (10) still shown. Figma: [SCR-01 — Trống](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-86) | MSG-29 |
| Empty — month has no transactions | The month being viewed is empty but the account has transactions in other months | Empty list, (3) = 0 đ, **no** message (Q-21 closed) | — |
| No results | Search or filter returns nothing | Per pattern P-03; search text and filter conditions kept. Figma: [SCR-01 — Không có kết quả](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-114) | MSG-27 |
| Offline | Opening the list, filtering, searching without network | Per pattern P-04: no old data (hide (3) → (9)), MSG-05 + "Thử lại" button; tapping "Thử lại" reloads. Figma: [SCR-01 — Mất mạng](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-142) | MSG-05 |

## 2. SCR-05 Filter

Choose month, Income / Expense type and categories to filter the SCR-01 list. Shown as a bottom sheet over SCR-01 [assumption]. Entered from: SCR-01 "Lọc" button (5). Function: F1.03; FR-10.

> Figma: [SCR-05 Bộ lọc](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=2-156)

The sketch shows an example after the user picked type Expense and 2 categories. On first open the filter is at its default: current month, All, every category (FRD F1.03 step A2).

```text
┌──────────────────────────────────────┐
│ (SCR-01 dimmed behind)               │
├──────────────────────────────────────┤
│ Filter (1)                Close (2)  │
│ Month (3)                            │
│ [ December 2026                 › ]  │
│ Type (4)                             │
│ ( ) All   (•) Expense   ( ) Income   │
│ Category (5)                         │
│ [x] Food & drink [x] Transport       │
│ [ ] Shopping     [ ] Entertainment   │
│ [ ] Bills & utilities   [ ] Other    │
│                                      │
│ [   Clear   ](6)   [   Apply   ](7)  │
└──────────────────────────────────────┘
```

| # | Element | Type | Required | Validation / limits | Display / default | On tap / input | Error | Codes |
|---|---|---|---|---|---|---|---|---|
| 1 | Title "Bộ lọc" (Filter) | Title | — | — | Always shown | — | — | F1.03 |
| 2 | "Đóng" (Close) button | Button | — | — | Always shown | → SCR-01, keeps the previous filter, changes not applied (UF 4; FRD A2a) | — | FR-10 |
| 3 | Month | Picker | Yes | Future months cannot be chosen [assumption] | Filter in force; defaults to the current month | Opens the month list | — | FR-10 |
| 4 | Type | Single choice | Yes | — | Filter in force; defaults to "Tất cả" (All) | Choose All / Expense / Income | — | FR-10 |
| 5 | Category | Multiple choice (Q-25) | No | Only visible categories of the type chosen in (4) [assumption] (Q-25) | Defaults to every category (nothing ticked = every category) [assumption] | Tap to tick / untick | — | FR-10 |
| 6 | "Xoá lọc" (Clear filter) button | Button | — | — | Always shown [assumption] (Q-27) | Resets (3) (4) (5) to default; not applied until (7) is tapped [assumption] | — | FR-10 |
| 7 | "Áp dụng" (Apply) button | Primary button | — | — | Always shown | → SCR-01 showing transactions matching every condition; totals for the chosen month (UF 4) | No results → SCR-01 MSG-27; offline → SCR-01 MSG-05 (UF 56) | FR-10, NFR-02 |

**Screen states**

| State | When | What the screen shows | MSG |
|---|---|---|---|
| With data | Opening the filter | As sketched above, pre-selected with the filter in force | — |
| Loading | — | Not applicable: months, types and categories are already on the device [assumption] | — |
| Empty | — | Not applicable: default categories always exist (FR-21) | — |
| Offline | Tapping "Áp dụng" without network | Filter closes, SCR-01 per pattern P-04 (UF 56) | MSG-05 |

## Open questions

- [ ] Q-24: Where is the month being viewed changed — only in the Filter (as wireframed), or also via ‹ › month buttons directly on SCR-01? FRD F1.02 step 3b2 says "the user can still switch months" but the user flow has no month-switch step on SCR-01. (proposal: Filter only)
- [ ] Q-25: Does the category filter allow one or several categories? Does the category list change with the Income / Expense type selected? (proposal: several; show only categories of that type, "All" shows both groups)
- [ ] Q-26: Should the "Lọc" button show the number of active conditions, e.g. "Lọc (2)"? (proposal: yes)
- [ ] Q-27: Does the filter have a "Xoá lọc" (Clear filter) button to reset to default? (proposal: yes, not applied until "Áp dụng" is tapped)

## Other documents to update

| Document | Where | Mismatch | Fix with |
|---|---|---|---|
| `docs/expense-tracking/frd/expense-tracking-frd.md` | F1.02 step 3b2 "switch months" | Unclear where months are switched — pending Q-24 | `/frd expense-tracking` after Q-24 is closed |
| `docs/expense-tracking/frd/expense-tracking-frd.md` | F1.03 flow A | No "Clear filter", multi-category choice — pending Q-25, Q-27 | `/frd expense-tracking` after closing |
| `docs/expense-tracking/diagrams/expense-tracking-userflow.md` | Flow 2 | If Q-24 adds ‹ › buttons on SCR-01 → a transition row is needed | `/diagram-userflow expense-tracking` |
