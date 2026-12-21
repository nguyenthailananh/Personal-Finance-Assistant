---
type: discovery
feature: expense-tracking
status: draft
updated: 2026-12-13
sources:
  - docs/_product/project-profile.md
  - docs/_shared/glossary.md
  - docs/_product/product-scope.md
lang: en
source: expense-tracking-discovery.md
---

# Expense Tracking — Discovery Note

## 1. Summary

| | |
|---|---|
| **Problem** | Individual users cannot keep track of their spending and do not know where their money went by the end of the month; manual tracking (notebook, Excel) is easy to forget and tedious, so the data is incomplete |
| **Goal** | Record every income and expense on the phone in a few seconds, categorized — the data source for AI Categorization, Finance Analytics, AI Chatbot |
| **In scope** | Add / view / filter / edit / delete income and expense transactions; AI category suggestion; recurring transactions; category management |
| **Out of scope** | Login / sign-up (Q-01); reports, charts, budgets, Excel/CSV export (Finance Analytics); multiple currencies; offline use; multiple devices at once |

## 2. Users & context

| Role | Main need | Access condition |
|---|---|---|
| Individual user (employed, monthly income, small daily spending) | Record an income/expense in seconds, know where the money goes | Logged in; one device per account (BR-01) |

- **Platform:** mobile app, online only
- **Entry point:** "+" button always shown on the home screen; transaction list on the main tab
- **Expected scale:** about 1,000 users (assumption)
- **Why first:** the other 3 modules all need transaction data — without Expense Tracking the AI has nothing to categorize, reports have no figures and the chatbot has nothing to answer about

## 3. Market reference

| Product | What they do | Applied to us | Source |
|---|---|---|---|
| Money Lover | Deleting a transaction requires confirmation; create a category while picking one; recurring transactions recorded automatically when due | Delete with confirmation (BR-09); create a category inside the form (5.1) | [Help Center](https://moneylover.zendesk.com/hc/en-us/articles/33742206448793-Create-edit-delete-and-merge-categories), [Recurring](https://note.moneylover.me/how-to-add-frequently-incurred-transactions) |
| Wallet by BudgetBakers | Recurring: Automatic or Manual (awaiting approval); day 31 in a shorter month is skipped; detects repeating entries | Automatic / Confirm reminder choice (BR-10); days 29–31 move to month end instead of skipping (BR-12); repeat detection kept as Could | [Planned Payments](https://support.budgetbakers.com/hc/en-us/articles/7149523920786) |
| Quicken | Edit recurring: "this occurrence only" or "this and future occurrences" | Adopted as is (BR-13) | [Quicken Mac Help](https://info.quicken.com/mac/edit-an-existing-scheduled-transaction-in-the-regi) |
| YNAB | Editing recurring affects future occurrences only, past ones unchanged | Never edit recorded occurrences (BR-13) | [YNAB Support](https://support.ynab.com/en_us/editing-and-deleting-scheduled-transactions-a-guide-Skru9yNJo.md) |
| Copilot Money | AI categorization that learns from user corrections | Record the category source (BR-04) so the AI can learn | [Review](https://www.moneycrashers.com/copilot-money-review/) |
| Monarch Money | AI reads receipts / orders to assign categories | Not adopted — receipt photo is only Could, stored only, not sent to AI | [Review](https://robberger.com/best-ai-budgeting-apps/) |

Not verified: which app shows a category suggestion while the user is entering a transaction manually.

## 4. Features (MoSCoW)

- **Must:** add, list, edit, delete income/expense transactions; mandatory category; AI category suggestion when the category field is empty.
- **Should:** recurring transactions; custom category management; filter / search transactions.
- **Could:** attach 1 receipt photo; detect repeating expenses and suggest a recurring transaction.
- **Won't (this time):** multiple currencies; offline use; multiple devices at once.

## 5. Business flows

### 5.1 Add a transaction

1. User taps "+" on the home screen.
2. System opens the form: type = Expense, date = today.
3. User picks Income/Expense, enters amount, date, (optional) note, photo. System validates the amount (section 8); if invalid, shows an error and keeps the form.
4. User opens the category field. If it is empty → system calls AI Categorization; if the AI answers within 3 seconds, 1 suggestion is shown at the top of the list, otherwise only the list is shown with MSG-21 (BR-03).
5. User chooses: keep the AI suggestion / pick an existing category / "+ Create new category".
6. User taps "Save" → system validates data (section 8) and connectivity (BR-06); if offline, shows MSG-05 and keeps the form.
7. Valid → save the transaction with its category source (BR-04) → MSG-10 + [Back to list] [Add another].

```
 USER                                   SYSTEM
 ────                                   ──────
 (1) Tap "+"
        │
        ▼
 (2) Enter: Income/Expense, amount ───► Amount valid? ──No──► Show error, keep form
     date (default today),                       │Yes
     note, photo (optional)                      ▼
        │
        ▼
 (3) Open Category field
        │
        ├── Field empty? ──Yes──────────► Call AI CATEGORIZATION
        │                                 ┌─ Result within 3 s? ─┐
        │                                 │Yes                   │No
        │                                 ▼                      ▼
        │                        Show 1 suggestion at     Show list only
        │                        top of the list           + MSG-21
        │                                 │                      │
        ▼                                 └──────────┬───────────┘
 (4) Choose: keep AI suggestion / pick existing / create new category
        │
        ▼
 (5) Tap "Save" ──────────────────────► Online? ──No──► MSG-05, keep form
                                                │Yes
                                                ▼
                                        Save transaction + category source (AI / user)
                                                │
                                                ▼
 (6) See MSG-10 + 2 buttons: [Back to list] [Add another]
```

> View as diagram: [expense-tracking-flows.en.html](../diagrams/expense-tracking-flows.en.html) — section 1 (F1.01)

### 5.2 View, filter, edit, delete transactions

1. User opens the Transactions tab.
2. System shows the newest transactions first, grouped by day, with the month's total income and total expense.
3. User filters by month, by Income/Expense, by category, or searches by note.
4. **Edit:** select a transaction → edit → "Save" → validated as in 5.1 → MSG-11.
5. **Delete:** select a transaction → "Delete" → MSG-20 asks for confirmation → [Delete] → permanently deleted, no recycle bin (BR-09) → MSG-12.

### 5.3 Recurring transactions

1. User creates a template: entered like a normal transaction + cycle (daily / weekly / monthly / yearly) + mode (Automatic / Confirm reminder, default Confirm reminder) (BR-10) → MSG-13.
2. At 8:00 on the due date (BR-11), even if the user does not open the app:
   - **Automatic:** system records the transaction + sends push MSG-23.
   - **Confirm reminder:** sends push MSG-22 + adds it to the "Awaiting confirmation" list; [Record] → creates the transaction with the due date, [Skip] → not created.
3. Due date 29–31 in a month without that day → last day of the month (BR-12).
4. Editing a recurring transaction → ask "This occurrence only / This and future occurrences" (BR-13).

```
 SYSTEM (8:00 on due date)                             USER
  ├─ Compute due date (29–31 missing → month end)
  │        ┌──────────────────┐
  │        │ Automatic mode?  │
  │        └──────────────────┘
  │          │ Yes            │ No
  │          ▼                ▼
  │   Record transaction  Add to "Awaiting confirmation"
  │   Push MSG-23 ───►  Push MSG-22 ────────────────► Open notification
  │                                                     ├─ [Record] → create transaction (due date)
  │                                                     └─ [Skip]   → not created
  │                     (no action → stays "Awaiting confirmation", never auto-cancelled — BR-14)
```

> View as diagram: [expense-tracking-flows.en.html](../diagrams/expense-tracking-flows.en.html) — section 3 (F1.11)

### 5.4 Category management

1. The system ships a default category set: 10 Expense categories, 5 Income categories (section 8).
2. Default categories: rename, change icon, hide — cannot be deleted (BR-15).
3. Custom categories: created on the management screen or inside the form; can be edited and deleted.
4. Deleting a custom category that has transactions → MSG-24, user picks a category to move the transactions and recurring templates to, default "Khác" (Other) (BR-16).

## 6. Business rules

| Code | Rule | Applies to flow |
|---|---|---|
| BR-01 | Login required. Each account is logged in on 1 device only; logging in on a new device logs out the old one (MSG-25) | All |
| BR-02 | Category is mandatory and must match the transaction type (Income/Expense) | 5.1, 5.2 |
| BR-03 | AI suggests when the user opens an empty category field; shows 1 suggestion; waits at most 3 seconds, then skips and shows MSG-21 | 5.1 |
| BR-04 | Each transaction records its category source: kept AI suggestion / picked / created new | 5.1, 5.2 |
| BR-05 | Transaction date cannot be in the future (future items use recurring) | 5.1, 5.2 |
| BR-06 | Saving requires a network connection | 5.1, 5.2 |
| BR-07 | Tapping "Save" repeatedly creates only 1 transaction | 5.1 |
| BR-08 | Switching Income ↔ Expense after choosing a category → category is cleared, user picks again | 5.1, 5.2 |
| BR-09 | Deleting a transaction is permanent and always asks for confirmation first | 5.2 |
| BR-10 | Recurring: cycle daily / weekly / monthly / yearly; mode Automatic or Confirm reminder (default Confirm reminder) | 5.3 |
| BR-11 | Record the transaction or send the reminder at 8:00 on the due date, via push notification | 5.3 |
| BR-12 | Due date 29–31 in a month without that day → recorded on the last day of the month | 5.3 |
| BR-13 | Edit recurring: "This occurrence only" or "This and future occurrences"; recorded occurrences are never edited | 5.3 |
| BR-14 | An "Awaiting confirmation" occurrence is never auto-cancelled; late confirmation still records it on the due date | 5.3 |
| BR-15 | Default categories can only be renamed / re-iconed / hidden, not deleted | 5.4 |
| BR-16 | Deleting a custom category that has transactions → its transactions and recurring templates must move to another category (default "Khác") | 5.4 |
| BR-17 | Per-account limits: 50 custom categories, 20 recurring transactions, 200 transactions/day; exceeding is blocked with MSG-08 | 5.1, 5.3, 5.4 |

## 7. Data & states

**Information to store:**
- Transaction: type, amount, date, category, category source (kept AI suggestion / picked / created new), note, photo, linked recurring template (if any), created and last-edited time.
- Category: name, icon, type (Income/Expense), default or custom, hidden or shown.
- Recurring template: template transaction details, cycle, mode, start date.
- Recurring occurrence: due date, status.

| Object | From state | To | When |
|---|---|---|---|
| Recurring occurrence | Not due | Awaiting confirmation | 8:00 on due date, Confirm reminder mode |
| Recurring occurrence | Not due | Recorded | 8:00 on due date, Automatic mode |
| Recurring occurrence | Awaiting confirmation | Recorded | User taps [Record] |
| Recurring occurrence | Awaiting confirmation | Skipped | User taps [Skip] |
| Default category | Shown | Hidden (can be shown again) | User hides the category |

## 8. Validation & limits

| Field / parameter | Required | Rule / value |
|---|---|---|
| Type | ✅ | Income or Expense; default Expense |
| Amount | ✅ | VND, integer, 1,000 – 10,000,000,000 |
| Date | ✅ | Default today; not in the future (BR-05) |
| Category | ✅ | Same type as the transaction (BR-02) |
| Note | — | Max 200 characters |
| Receipt photo | — | Max 1 photo, ≤ 5MB, JPG/PNG |
| Custom category name | ✅ when creating | 2–30 characters, unique within the same type |
| Recurring cycle | ✅ when creating | Daily / Weekly / Monthly / Yearly |
| Max custom categories | | 50 / account |
| Max recurring transactions | | 20 / account |
| Max transactions per day | | 200 / account |
| AI wait time | | 3 seconds |
| Number of AI suggestions | | 1 |
| Default Expense categories (10) | | Ăn uống (Food & drink), Di chuyển (Transport), Mua sắm (Shopping), Hoá đơn & tiện ích (Bills & utilities), Nhà ở (Housing), Sức khoẻ (Health), Giáo dục (Education), Giải trí (Entertainment), Gia đình & quà tặng (Family & gifts), Khác (Other) |
| Default Income categories (5) | | Lương (Salary), Thưởng (Bonus), Kinh doanh (Business), Được tặng (Gifts received), Khác (Other) |

## 9. Messages

App UI strings are in Vietnamese; the English translation is given for reference.

| Code | Type | When | Wording (VI — shown in app) | English translation |
|---|---|---|---|---|
| MSG-01 | Error | Amount not entered | "Vui lòng nhập số tiền" | "Please enter an amount" |
| MSG-02 | Error | Amount out of range | "Số tiền phải từ 1.000 đến 10.000.000.000 đ" | "Amount must be between 1,000 and 10,000,000,000 VND" |
| MSG-03 | Error | No category chosen | "Vui lòng chọn danh mục" | "Please choose a category" |
| MSG-04 | Error | Future date chosen | "Không thể chọn ngày trong tương lai" | "You cannot choose a future date" |
| MSG-05 | Error | Offline when saving | "Không có kết nối mạng. Vui lòng thử lại" | "No network connection. Please try again" |
| MSG-06 | Error | Photo wrong format or over 5MB | "Ảnh phải là JPG/PNG và không quá 5MB" | "Photo must be JPG/PNG and no larger than 5MB" |
| MSG-07 | Error | Category name duplicate or wrong length | "Tên danh mục phải từ 2–30 ký tự và chưa tồn tại" | "Category name must be 2–30 characters and not already exist" |
| MSG-08 | Error | Limit reached (categories / recurring / transactions per day) | "Bạn đã đạt giới hạn {số} {loại}" | "You have reached the limit of {number} {type}" |
| MSG-10 | Success | Transaction saved | "Đã lưu giao dịch thành công" + [Về danh sách] [Thêm khoản khác] | "Transaction saved successfully" + [Back to list] [Add another] |
| MSG-11 | Success | Transaction edited | "Đã cập nhật giao dịch" | "Transaction updated" |
| MSG-12 | Success | Transaction deleted | "Đã xoá giao dịch" | "Transaction deleted" |
| MSG-13 | Success | Recurring transaction created | "Đã tạo giao dịch định kỳ" | "Recurring transaction created" |
| MSG-20 | Info | Delete confirmation | "Xoá giao dịch này? Bạn không thể khôi phục lại" [Huỷ] [Xoá] | "Delete this transaction? You cannot restore it" [Cancel] [Delete] |
| MSG-21 | Info | AI over 3 seconds | "Chưa có gợi ý, vui lòng chọn danh mục" | "No suggestion yet, please choose a category" |
| MSG-22 | Info | Recurring reminder (push at 8:00) | "Hôm nay có khoản {tên} {số tiền} đ. Xác nhận ghi?" [Bỏ qua] [Ghi nhận] | "Today: {name} {amount} VND. Record it?" [Skip] [Record] |
| MSG-23 | Info | Automatic recurring recorded (push at 8:00) | "Đã tự ghi {tên} {số tiền} đ" | "Automatically recorded {name} {amount} VND" |
| MSG-24 | Info | Deleting a category that has transactions | "Danh mục có {n} giao dịch. Chuyển sang danh mục:" [chọn, mặc định "Khác"] | "This category has {n} transactions. Move them to:" [pick, default "Other"] |
| MSG-25 | Info | Logged out because of login on another device | "Tài khoản đã đăng nhập trên thiết bị khác" | "Your account was logged in on another device" |

## 10. Exceptions

| Situation | System handling | What the user sees |
|---|---|---|
| AI does not answer within 3 seconds or fails | Skip the suggestion | MSG-21, picks a category, saves normally |
| Offline when tapping Save | Not saved; form data kept | MSG-05, taps Save again when online |
| App closed during entry | No draft saved | Empty form on reopening |
| Save tapped twice (slow network) | Only 1 transaction created (BR-07) | 1 transaction in the list |
| Recurring due while the phone is off or offline | Automatic: still recorded on the right date. Confirm reminder: stays "Awaiting confirmation" (BR-14) | Late confirmation still records it on the due date |
| Recurring on day 29–31, month lacks that day | Recorded on the last day of the month (BR-12) | Transaction on the month's last day |
| Logged out during entry (login on another device) | Entered data is lost | MSG-25 |
| Deleting a category used by a recurring template | Template moves to the replacement the user picks (BR-16) | MSG-24 |
| Limit of 50 categories / 20 recurring / 200 transactions per day reached | Creation blocked (BR-17) | MSG-08 |

## 11. Assumptions, risks & success metrics

**Assumptions:**
- About 1,000 users; mobile app only; VND only.
- Login / sign-up handled by another module (Q-01).
- Category suggestion uses an external AI service.

| Risk | Likelihood | Business impact | Mitigation |
|---|---|---|---|
| Users find entry tedious and leave after a few days | Frequent | No data for the other 3 modules | Entry ≤ 15 seconds; recurring auto-recording; "Add another" button for consecutive entry |
| AI suggests wrongly too often, users lose trust | Occasional | Poor categorization, wrong reports | Track the suggestion keep-rate (BR-04); below 70% → review the AI |
| Custom categories become messy | Occasional | Month-to-month comparison reports less accurate | Keep default categories fixed (BR-15); limit of 50 custom categories (BR-17) |

**Success metrics:**
- ≥ 60% of new users still record transactions in week 4.
- Adding 1 transaction takes ≤ 15 seconds (from tapping "+" to saved).
- ≥ 70% of AI suggestions are kept by the user.

## 12. Decision log

| Code | Decision | Rationale / rejected options |
|---|---|---|
| DEC-01 | Record both income and expenses | Income is needed for Finance Analytics to compute balance and savings rate |
| DEC-02 | Category mandatory before saving | Rejected option: save first, AI categorizes later ("Uncategorized" state). Reports are only correct when every transaction has a category |
| DEC-03 | AI suggests when the user opens an empty category field, even without a note; 1 suggestion, wait at most 3 seconds | Rejected option: suggest only when a note exists |
| DEC-04 | Deleting a transaction is permanent, with confirmation | Rejected option: recycle bin restorable for N days. Confirmation follows Money Lover |
| DEC-05 | Recurring offers Automatic / Confirm reminder; days 29–31 move to month end | Follows Wallet, but without skipping short months as Wallet does |
| DEC-06 | Edit recurring: "This occurrence only / This and future occurrences" | Follows Quicken; recorded occurrences never edited, as in YNAB |
| DEC-07 | Default categories cannot be deleted, only renamed / re-iconed / hidden | Finance Analytics needs a stable category set to compare months |
| DEC-08 | Online only, 1 device per account, data export belongs to Finance Analytics | Smaller scope: no multi-device sync or offline data handling |
| DEC-09 | Default category set: 10 Expense, 5 Income (section 8) | Covers common personal spending; "Khác" (Other) for both types |
| DEC-10 | Limit of 200 transactions/day per account | Blocks junk entry; a normal individual user never reaches it |
| DEC-11 | Keep the message when the AI exceeds 3 seconds (MSG-21), the notification when recurring is auto-recorded (MSG-23), and the "Awaiting confirmation" list with [Skip] | **Contradiction caught during synthesis:** the round 5–6 drafts lacked these 3 points, unlike what had been agreed earlier → BA chose to keep them, so the user always knows what the system did |
| DEC-12 | The 200 transactions/day limit (DEC-10) is checked on tapping Save and counted by the transaction's creation date | Blocks junk entry at the moment of saving, matches the user flow. Rejected option: checking on tapping "+" |

## 13. Open questions

- [ ] Q-01: Which module owns login / sign-up / the one-device rule? None of the current 4 modules covers Login/Account.
- [x] Q-02: What exactly is the default category set (Income and Expense)? → Resolved: DEC-09, section 8.
- [x] Q-03: What AI suggestion keep-rate counts as "good"? → Resolved: ≥ 70%, section 11.
- [x] Q-04: Is there a daily transaction limit to block junk entry? → Resolved: 200 transactions/day, DEC-10, BR-17.
