---
type: screen-patterns
feature: _shared
status: draft
updated: 2026-12-22
sources:
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/diagrams/expense-tracking-userflow.md
lang: en
source: screen-patterns.md
---

# Screen patterns — Shared screen states

States repeated across many screens. Wireframes (`/wireframe`) write "per pattern P-xx" instead of redrawing; a screen that differs from the pattern is drawn separately with the reason. Messages are taken verbatim from the SRS "Messages" section (app text stays in Vietnamese, with an English translation).

## 1. Pattern list

| Code | State | When | What the screen shows | MSG | Basis |
|---|---|---|---|---|---|
| P-01 | Loading | Opening a screen, changing month, filtering, searching — waiting for data | Grey placeholders matching the content layout; buttons visible but not yet tappable | — | NFR-02 (≤ 2 seconds); presentation: **assumption** |
| P-02 | Empty list | Nothing to show yet | Message in the middle of the list area + button to add the first item | MSG-29 (transaction list); other lists have no message yet → `Q-xx` | FR-09 |
| P-03 | No results | Filter or search returns nothing | Message in the middle of the list area; filter conditions / search box kept so the user can change them | MSG-27 | FR-10, FR-11; SRS error row 18 |
| P-04 | Offline on open | Opening the list, filtering, searching without network | No old data shown; message in the middle + "Thử lại" (Retry) button | MSG-05 | SRS error row 22; BA decided 2026-12-20 |
| P-05 | Offline on save | Save / edit / delete / Confirm without network | Not performed; form data kept; message shown | MSG-05 | BR-06; SRS error row 5 |
| P-06 | Field error | Tapping Save with an empty / out-of-range field | Message right below the invalid field; form kept | MSG-01 → 04, MSG-06, MSG-07 | FR-03 |
| P-07 | Success | Save / edit / delete done | Short message at the bottom of the screen, auto-hides — except MSG-10, which is a dialog with 2 buttons [Về danh sách] [Thêm khoản khác] | MSG-10 → 13 | FR-05; presentation of MSG-11 → 13: **assumption** |
| P-08 | Confirmation dialog | Irreversible action (delete) or an extra choice is needed | Dialog over the middle of the screen, background dimmed; cancel button left, action button right | MSG-20, MSG-24, MSG-26, MSG-28 | FR-13, FR-20, FR-27; button position: **assumption** |

App messages used in the sketches below:

| MSG | Vietnamese (on the app) | English translation |
|---|---|---|
| MSG-29 | "Chưa có giao dịch nào. Bấm + để ghi khoản đầu tiên" | "No transactions yet. Tap + to record your first one" |
| MSG-05 | "Không có kết nối mạng. Vui lòng thử lại" | "No network connection. Please try again" |
| MSG-01 | "Vui lòng nhập số tiền" | "Please enter an amount" |
| MSG-20 | "Xoá giao dịch này? Bạn không thể khôi phục lại" [Huỷ] [Xoá] | "Delete this transaction? This cannot be undone" [Cancel] [Delete] |

## 2. Sketches

### P-02 Empty list

```text
┌──────────────────────────────────────┐
│ Transactions                         │
├──────────────────────────────────────┤
│                                      │
│   Chưa có giao dịch nào. Bấm + để    │
│   ghi khoản đầu tiên      (MSG-29)   │
│                                      │
│                                [ + ] │
└──────────────────────────────────────┘
```

### P-04 Offline on open

```text
┌──────────────────────────────────────┐
│ Transactions                         │
├──────────────────────────────────────┤
│                                      │
│   Không có kết nối mạng. Vui lòng    │
│   thử lại                 (MSG-05)   │
│            [ Thử lại ]               │
│                                      │
└──────────────────────────────────────┘
```

### P-06 Field error

```text
│ Amount *                             │
│ [ _____________________ đ ]          │
│ Vui lòng nhập số tiền     (MSG-01)   │
```

### P-08 Confirmation dialog

```text
┌────────────────────────────────┐
│ Xoá giao dịch này? Bạn không   │
│ thể khôi phục lại   (MSG-20)   │
│                                │
│   [ Huỷ ]          [ Xoá ]     │
└────────────────────────────────┘
```

## 3. Open questions

- [ ] How success messages MSG-11 → 13 are shown (short auto-hiding bar) and the button position in confirmation dialogs are assumptions — BA to confirm when reviewing the first wireframe.
