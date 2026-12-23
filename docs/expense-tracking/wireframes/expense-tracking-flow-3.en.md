---
type: wireframe
feature: expense-tracking
status: draft
updated: 2026-12-23
lang: en
source: docs/expense-tracking/wireframes/expense-tracking-flow-3.md
sources:
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/_shared/screen-patterns.md
---

# Expense Tracking — Wireframe Flow 3: Edit, delete a transaction

- **Flow:** 3 — Edit, delete a transaction, per user flow section 1.3; screens: SCR-01 → SCR-02 (edit mode) → SCR-03 → SCR-02 → SCR-01; confirmation dialog MSG-20
- **Functions:** F1.04, F1.05 (plus F1.06, F1.07, F2.01 on the form) · **FR:** FR-12, FR-13, FR-14, FR-16, FR-17, FR-33, FR-34
- **Wireframe index:** [expense-tracking-wireframes.en.md](expense-tracking-wireframes.en.md)
- **Figma:** [Section Flow 3](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-267) — 5 frames

> Diagram: [expense-tracking-userflow.en.html](../diagrams/expense-tracking-userflow.en.html)

How to read: 40-character frame = mobile screen · `(n)` = element number, matching the table's `#` column and the number badges in Figma · `[ Button ]` · `[____]` input · `[ … ▾ ]` / `[ … › ]` picker · `(•)` single choice · `{o}` = category icon · `[img]` = receipt thumbnail · `*` = required · `UF n` = row n of the user flow's screen transition table · data shown is sample data. App messages stay in Vietnamese; translations are in the message table below.

App messages on this flow:

| MSG | Vietnamese (on the app) | English translation |
|---|---|---|
| MSG-01 | "Vui lòng nhập số tiền" | "Please enter an amount" |
| MSG-02 | "Số tiền phải từ 1.000 đến 10.000.000.000 đ" | "Amount must be between 1,000 and 10,000,000,000 đ" |
| MSG-03 | "Vui lòng chọn danh mục" | "Please choose a category" |
| MSG-04 | "Không thể chọn ngày trong tương lai" | "You cannot choose a future date" |
| MSG-05 | "Không có kết nối mạng. Vui lòng thử lại" | "No network connection. Please try again" |
| MSG-06 | "Ảnh phải là JPG/PNG và không quá 5MB" | "Image must be JPG/PNG and no larger than 5MB" |
| MSG-11 | "Đã cập nhật giao dịch" | "Transaction updated" |
| MSG-12 | "Đã xoá giao dịch" | "Transaction deleted" |
| MSG-20 | "Xoá giao dịch này? Bạn không thể khôi phục lại" [Huỷ] [Xoá] | "Delete this transaction? This cannot be undone" [Cancel] [Delete] |
| MSG-21 | "Chưa có gợi ý, vui lòng chọn danh mục" | "No suggestion yet, please choose a category" |

## 1. SCR-01 Transaction list

See [expense-tracking-flow-2.en.md](expense-tracking-flow-2.en.md) section 1. Different in this flow:

- Tapping a transaction row SCR-01 (9) → SCR-02 in edit mode (UF 2).
- After editing, back to SCR-01 with MSG-11 "Đã cập nhật giao dịch"; after deleting, with MSG-12 "Đã xoá giao dịch" — short message at the bottom of the screen, auto-hides (pattern P-07). The list and the month's income / expense totals are recalculated.

## 2. SCR-02 Add / edit transaction

One form for 2 modes; this section draws **edit mode**: edit a recorded transaction or delete it permanently. Entered from: tapping a transaction row on SCR-01 (UF 2). Functions: F1.04, F1.05, F1.06, F1.07; FR-12, FR-13, FR-14, FR-16. Add mode (Flow 1) differs in: title "Thêm giao dịch" (Add transaction), type = Expense, date = today, other fields empty, no button (9) — Flow 1 only notes the differences.

> Figma: [SCR-02 Thêm / sửa giao dịch](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-2)

```text
┌──────────────────────────────────────┐
│ ← Edit transaction (1)               │
├──────────────────────────────────────┤
│ Type *                               │
│ (•) Expense   ( ) Income         (2) │
│ Amount *                             │
│ [ 85.000                     đ ] (3) │
│ Category *                           │
│ [ {o} Food & drink           › ] (4) │
│ Date *                               │
│ [ 22/12/2026                 ▾ ] (5) │
│ Note                                 │
│ [ Breakfast pho                ] (6) │
│                           13/200     │
│ Receipt image                        │
│ [img]  [ Change ]  [ Remove ]    (7) │
│                                      │
│ [            Save              ] (8) │
│ [     Delete transaction       ] (9) │
└──────────────────────────────────────┘
```

| # | Element | Type | Required | Validation / limits | Display / default | On tap / input | Error | Codes |
|---|---|---|---|---|---|---|---|---|
| 1 | Title "Sửa giao dịch" (Edit transaction), ← button | Title | — | — | Always shown | ← → SCR-01, changes not saved | — | F1.04 |
| 2 | Type | Single choice | Yes | Income / Expense | Prefilled from the transaction | Switching Income ↔ Expense with a category chosen → category (4) cleared | — | FR-16, BR-08 |
| 3 | Amount | Number input | Yes | Whole number 1,000 – 10,000,000,000 đ; shown as `1.000.000 đ` | Prefilled | — | Empty → MSG-01, out of range → MSG-02, below the field (P-06) | FR-03, FR-12 |
| 4 | Category | Picker | Yes | Same type as (2) | Icon + name of the chosen category | → SCR-03 (UF 6) | Not chosen → MSG-03 below the field (P-06) | FR-15, FR-17, BR-02 |
| 5 | Date | Date picker | Yes | Not in the future | Prefilled, dd/mm/yyyy | Opens the calendar | Future date → MSG-04 below the field (P-06) | FR-04, BR-05 |
| 6 | Note | Text input | No | Max 200 characters | Prefilled (if any); counter "n/200" below the field | — | — | FR-02 |
| 7 | Receipt image | Image | No | 1 JPG / PNG image ≤ 5MB | With image: thumbnail + "Đổi ảnh" (Change), "Gỡ ảnh" (Remove); none: "Thêm ảnh" (Add image) button [assumption] | Change → pick a new image replacing the old one; Remove → image taken off the form | Wrong format / over 5MB → MSG-06 below the field, old image kept | FR-14 |
| 8 | "Lưu" (Save) button | Primary button | — | Repeated taps handled once | Always shown | Valid → SCR-01 + MSG-11 (UF 17); errors → form kept (UF 13). The 200 transactions / day limit does not apply | Offline → MSG-05, form kept (P-05) | FR-12, BR-06, BR-07 |
| 9 | "Xoá giao dịch" (Delete transaction) button | Button | — | — | Edit mode only; outlined, below Save | → dialog MSG-20 (UF 18) | — | FR-13, BR-09 |

**Screen states**

| State | When | What the screen shows | MSG |
|---|---|---|---|
| With data | Opening a transaction to edit | As drawn above, prefilled with the tapped row's data | — |
| Loading | — | Not applicable: the form uses the data of the row tapped on SCR-01, nothing is reloaded | — |
| Empty | — | Not applicable: a transaction always has all required fields | — |
| Field error | Tapping Save with an empty / invalid amount, no category, a future date, a wrong image | Per pattern P-06, message right below the field; form kept | MSG-01 → 04, MSG-06 |
| Category cleared | Switching Income ↔ Expense with a category chosen | Field (4) empty, placeholder "Chọn danh mục" (Choose category); opening (4) asks for an AI suggestion (section 3) | — |
| Created by a recurring template | Editing a transaction recorded by a recurring template | As drawn above, plus a secondary line under the title: "Tạo từ giao dịch định kỳ "Tiền nhà" — sửa / xoá chỉ áp dụng cho giao dịch này" (Created from recurring "Rent" — edit / delete applies to this transaction only) [assumption] (Q-28) | — |
| Saving / deleting | Save or [Xoá] tapped, waiting for the result | Button (8) dimmed, not tappable until there is a result [assumption] | — |
| Offline | Tapping Save or [Xoá] without network | Per pattern P-05: nothing saved / deleted, form kept | MSG-05 |

**Delete confirmation dialog** (per pattern P-08)

```text
┌────────────────────────────────┐
│ Xoá giao dịch này? Bạn không   │
│ thể khôi phục lại   (MSG-20)   │
│                                │
│   [ Huỷ ]          [ Xoá ]     │
└────────────────────────────────┘
```

| Button | Result | Codes |
|---|---|---|
| [Huỷ] (Cancel) | Dialog closes, transaction kept, stays on SCR-02 | UF 20, FR-13 |
| [Xoá] (Delete) | Transaction deleted permanently (no trash) → SCR-01 + MSG-12; created by a recurring template: only that transaction is deleted. Figma: [SCR-02 — Xoá giao dịch](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-69) | UF 19, FR-13, BR-09, BR-19 |
| [Xoá] while offline | Nothing deleted, dialog closes, stays on SCR-02 + MSG-05 | UF 21, BR-06 |

## 3. SCR-03 Choose category

Choose a category of the same type for the transaction. Entered from: category field SCR-02 (4) (UF 6). Functions: F1.07, F2.01; FR-17, FR-33, FR-34. In Flow 3 the category field usually already has a value, so the app does **not** ask for an AI suggestion (BR-03) — the sketch below is that main state.

> Figma: [SCR-03 Chọn danh mục](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-128)

```text
┌──────────────────────────────────────┐
│ ← Choose category (1)                │
├──────────────────────────────────────┤
│ Expense categories (2)               │
│ (•) {o} Food & drink             (3) │
│ ( ) {o} Transport                    │
│ ( ) {o} Shopping                     │
│ ( ) {o} Bills & utilities            │
│ ( ) {o} Housing                      │
│ ( ) {o} Health                       │
│ ⋮ (scroll)                           │
│ ( ) {o} Other                        │
│                                      │
│ [ + Create new category        ] (4) │
└──────────────────────────────────────┘
```

| # | Element | Type | Required | Validation / limits | Display / default | On tap / input | Error | Codes |
|---|---|---|---|---|---|---|---|---|
| 1 | Title "Chọn danh mục" (Choose category), ← button | Title | — | — | Always shown | ← → SCR-02, previous category kept | — | F1.07 |
| 2 | Group title | Display text | — | — | "Danh mục Chi" (Expense categories) or "Danh mục Thu" (Income categories), per the form's type | — | — | BR-02 |
| 3 | Category row | List row | — | Only shown categories of the same type (hidden default categories are not listed) | Icon + name; the chosen category is marked (•); default categories first, custom ones after [assumption] | Choose → SCR-02, field (4) shows the chosen category, category source = "Tự chọn" (Chosen manually) (UF 8) | — | FR-17, FR-22, BR-04, BR-15 |
| 4 | "+ Tạo danh mục mới" (+ Create new category) | Button | — | — | Always shown, end of the list | → SCR-04 (UF 9 — drawn in Flow 1 / Flow 4) | — | FR-17, FR-18 |

**Screen states**

| State | When | What the screen shows | MSG |
|---|---|---|---|
| With data | Opened while the category field has a value | As drawn above, no suggestion row | — |
| With AI suggestion | Opened while the category field is empty (after switching Income ↔ Expense) and the AI service returns a valid suggestion within ≤ 3 seconds | "Đề xuất" (Suggested) group at the top: 1 category row tagged "Đề xuất AI" (AI suggestion) — sketch below; keeping it → category source = "Giữ đề xuất" (Kept suggestion). Figma: [SCR-03 — Có đề xuất AI](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-177) | — |
| Waiting for suggestion | During the 3-second wait for the AI service | List shown at once and selectable; suggestion slot is a grey placeholder (P-01) [assumption] | — |
| No suggestion | AI service over 3 seconds, error, or invalid suggestion (hidden, other type) | Banner at the top, list still selectable, saving works normally — sketch below (UF 7). Figma: [SCR-03 — Không có gợi ý](https://www.figma.com/design/39zhuFfMlOuAuuOdRtZV00/?node-id=21-225) | MSG-21 |
| Empty | — | Not applicable: each type always has the default category "Khác" (Other) (FR-21) | — |
| Offline | Opened without network | Category list still shown [assumption]; no suggestion → as "No suggestion" | MSG-21 |

With AI suggestion:

```text
┌──────────────────────────────────────┐
│ ← Choose category                    │
├──────────────────────────────────────┤
│ Suggested                            │
│ ( ) {o} Food & drink [ AI suggestion]│
│ Expense categories                   │
│ ( ) {o} Food & drink                 │
│ ( ) {o} Transport                    │
│ ⋮ (scroll)                           │
│ [ + Create new category        ]     │
└──────────────────────────────────────┘
```

No suggestion:

```text
┌──────────────────────────────────────┐
│ ← Choose category                    │
├──────────────────────────────────────┤
│ [ Chưa có gợi ý, vui lòng chọn     ] │
│ [ danh mục              (MSG-21)   ] │
│ Expense categories                   │
│ ( ) {o} Food & drink                 │
│ ( ) {o} Transport                    │
│ ⋮ (scroll)                           │
│ [ + Create new category        ]     │
└──────────────────────────────────────┘
```

## Open questions

- [ ] Q-28: When editing a transaction created by a recurring template, should a secondary line "Tạo từ giao dịch định kỳ "{name}" — sửa / xoá chỉ áp dụng cho giao dịch này" be shown? The SRS has no such message — a new MSG (code 20–29) is needed if kept. (proposal: yes, so users know editing does not change the template — BR-19)

## Other documents to update

| Document | Where | What differs | Fix with |
|---|---|---|---|
| `docs/expense-tracking/diagrams/expense-tracking-userflow.md` | Section 1.3 Flow 3, arrow "4a. Lỗi MSG-01 đến 06, đủ 200 MSG-08"; transition table row 13 column "Flow · bước" has `3 · 4a` | Shows MSG-08 (200 transactions / day reached) for editing too, contrary to FR-12 and FRD F1.04 step 5 (editing is not subject to the 200 limit). The wireframe follows the FRD | `/diagram-userflow expense-tracking` |
| `docs/expense-tracking/wireframes/expense-tracking-flow-2.md` | SCR-05 (5) category "Hoá đơn" | The default category is actually "Hoá đơn & tiện ích" (Bills & utilities) (FRD F1.09) | `/wireframe expense-tracking 2` |
| `docs/_product/srs/pfa-srs.md` | Section 7 Messages | No message yet for a recurring-created transaction when editing — waiting on Q-28 | `/srs` after Q-28 is settled |
