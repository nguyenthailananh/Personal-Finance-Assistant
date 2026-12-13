---
type: discovery
feature: expense-tracking
status: draft
updated: 2026-12-13
sources:
  - docs/_shared/project-profile.md
  - docs/_shared/glossary.md
lang: en
source: expense-tracking-discovery.md
---

# Expense Tracking — Discovery Note

## 1. Summary

| | |
|---|---|
| **Problem** | Individual users cannot keep track of their spending; by month-end they don't know where the money went; manual tracking is easy to forget and tedious |
| **Goal** | Record daily income and expenses very quickly, categorize correctly, review history — the data source for AI Categorization, Finance Analytics, AI Chatbot |
| **In scope** | Add / view / filter / edit / delete income and expense transactions; AI category suggestion; recurring transactions; category management |
| **Out of scope** | Login / sign-up (Q-01); Excel/CSV export (Finance Analytics); reports, budget alerts (Finance Analytics); multiple currencies; offline use |

## 2. Users & context

| Role | Main need | Access condition |
|---|---|---|
| Individual user | Record an income/expense in seconds, know where the money goes | Logged in; 1 device per account (BR-01) |

- **Platform:** mobile app
- **Entry point:** "+" button always shown on the home screen
- **Expected scale:** about 1,000 users (assumption)
- **Context:** Expense Tracking is the foundation feature of the Personal Finance Assistant app

## 3. Market benchmark

| Product | What they do | Applied to us | Source |
|---|---|---|---|
| Money Lover | Deleting a transaction requires confirmation; create a category while picking one; recurring transactions auto-recorded when due | Delete with confirmation (BR-08); create category inside the form (5.1) | [Help Center](https://moneylover.zendesk.com/hc/en-us/articles/33742206448793-Create-edit-delete-and-merge-categories), [Recurring](https://note.moneylover.me/how-to-add-frequently-incurred-transactions) |
| Wallet by BudgetBakers | Recurring set to Automatic or Manual (awaiting approval); day 31 in a shorter month is skipped; detects repeating entries | Choose Automatic / Confirm-reminder (BR-09); days 29–31 move to month-end instead of being skipped (BR-11); repeat detection kept as Could | [Planned Payments](https://support.budgetbakers.com/hc/en-us/articles/7149523920786) |
| Quicken | Recurring edit: "only this one" or "this and all future ones" | Adopted as-is (BR-12) | [Quicken Mac Help](https://info.quicken.com/mac/edit-an-existing-scheduled-transaction-in-the-regi) |
| YNAB | Editing a scheduled transaction only affects future ones, never past ones | Recorded occurrences are never changed (BR-12) | [YNAB Support](https://support.ynab.com/en_us/editing-and-deleting-scheduled-transactions-a-guide-Skru9yNJo.md) |
| Copilot Money | AI categorization that learns from user corrections | Record whether the user kept or changed the AI suggestion (BR-04) so the AI can learn | [Review](https://www.moneycrashers.com/copilot-money-review/) |
| Monarch Money | AI reads receipts / orders to assign categories | Not adopted — receipt photos are stored only, not sent to AI (data risk) | [Review](https://robberger.com/best-ai-budgeting-apps/) |

Not verified: which apps suggest a category while the user is manually entering a transaction.

## 4. Features (MoSCoW)

- **Must:** add income/expense transactions; mandatory category; pick an existing category or create one inside the form; optional fields (time, note, wallet, receipt photo); view list + filter by date / type / category; edit; permanent delete with confirmation; balance and monthly spending update immediately.
- **Should:** AI category suggestion; record category source; recurring transactions (Automatic / Confirm-reminder, push at 8:00); category management (default + custom).
- **Could:** AI detects repeating entries and suggests creating a recurring transaction.
- **Won't (this time):** multiple currencies; offline use; multi-device sync; data export; recycle bin for transactions.

## 5. Business flows

### 5.1 Add a transaction

1. User taps "+" on the home screen.
2. System opens the form: type = Expense, date = today, time = now.
3. User picks Income/Expense, enters the amount, (optional) note, wallet, receipt photo.
4. User opens the category field. If it is empty → system sends the note, amount, time and user's history to the AI → shows 1 suggested category if the AI responds within 3 seconds (BR-03).
5. User picks: the AI suggestion / an existing category / "+ Create new category".
6. User taps "Save" → system validates data (section 8) and network (BR-06).
7. Valid → transaction saved with its category source (BR-04) → MSG-10 + [Back to list] [Add another]; balance updates immediately.

```
 USER                         SYSTEM                          AI (external service)
  ├─ Tap "+" ──────────────► Open form (Expense, today)
  ├─ Enter type, amount, note...
  ├─ Open category field
  │                    ┌──────────────────────┐
  │                    │ Category empty?      │
  │                    └──────────────────────┘
  │                      │ No             │ Yes
  │                      │                ▼
  │                      │     Send transaction info ────────► Suggest 1 category
  │                      │     Show suggestion ◄────────────── (over 3 seconds → MSG-21)
  ├─ Pick: AI suggestion / existing category / + create new
  ├─ Tap "Save" ───────────► Validate data ── invalid ──► MSG-01…06 at the field
  │                                │ valid
  │                          Online? ── no ──► MSG-07, keep data on form
  │                                │ yes
  │                          Save transaction + category source
  ◄── MSG-10 + [Back to list] [Add another]
```

### 5.2 View, edit, delete transactions

1. User opens the transaction list, filters by date range / type / category.
2. **Edit:** select a transaction → edit → "Save" → validated as in 5.1 → MSG-11.
3. **Delete:** select a transaction → "Delete" → MSG-20 asks for confirmation → [Delete] → permanently deleted (BR-08) → MSG-12; balance updates immediately.

### 5.3 Recurring transactions

1. User creates a recurring transaction: same input as a normal one + cycle + mode (BR-09).
2. At 8:00 AM on the due date (BR-10), even if the user doesn't open the app:
   - **Automatic:** create the transaction + push MSG-23.
   - **Confirm-reminder:** push MSG-22 + add to "Pending confirmation"; [Record] → transaction created, [Skip] → not created.
3. Due day 29–31 missing in the month → last day of the month (BR-11).
4. Editing a recurring transaction → ask "Only this one / This and all future ones" (BR-12).

```
 SYSTEM (8:00 on due date)                              USER
  ├─ Compute due date (29–31 missing → month-end)
  │        ┌──────────────────┐
  │        │ Automatic mode?  │
  │        └──────────────────┘
  │          │ Yes            │ No
  │          ▼                ▼
  │   Create transaction  Add to "Pending confirmation"
  │   Push MSG-23 ───►    Push MSG-22 ─────────────────► Open notification
  │                                                      ├─ [Record] → create transaction
  │                                                      └─ [Skip]   → not created
  │                     (not handled → stays "Pending confirmation", never auto-cancelled — BR-13)
```

### 5.4 Category management

1. The system ships a default category set for Income and Expense (Q-02).
2. Default categories: rename, change icon, hide — not delete (BR-14).
3. Custom categories: created from the management screen or inside the form; can be edited and deleted.
4. Deleting a custom category that has transactions → user picks a category to move them to, default "Khác" / Other (BR-15).

## 6. Business rules

| Code | Rule | Applies to flow |
|---|---|---|
| BR-01 | Login required. Each account is logged in on only 1 device; logging in on a new device logs out the old one (MSG-24) | All |
| BR-02 | Category is mandatory and must match the transaction type (Income/Expense) | 5.1, 5.2 |
| BR-03 | AI suggests when the user opens an empty category field; shows 1 suggestion; waits at most 3 seconds, then skips | 5.1 |
| BR-04 | Each transaction records its category source: AI suggestion / picked / newly created | 5.1, 5.2 |
| BR-05 | Transaction date cannot be in the future (future items use recurring) | 5.1, 5.2 |
| BR-06 | Network required to save | 5.1, 5.2 |
| BR-07 | Tapping "Save" several times in a row creates only 1 transaction | 5.1 |
| BR-08 | Deleting a transaction is permanent and always asks for confirmation first | 5.2 |
| BR-09 | Recurring: daily / weekly / monthly / yearly cycle; Automatic or Confirm-reminder mode (default Confirm-reminder) | 5.3 |
| BR-10 | Create the transaction or send the reminder at 8:00 AM on the due date, via push | 5.3 |
| BR-11 | Due day 29–31 missing in the month → record on the last day of the month | 5.3 |
| BR-12 | Editing recurring: "Only this one" or "This and all future ones"; recorded occurrences are never changed | 5.3 |
| BR-13 | A "Pending confirmation" occurrence is never auto-cancelled | 5.3 |
| BR-14 | Default categories can only be renamed / re-iconed / hidden, not deleted | 5.4 |
| BR-15 | Deleting a custom category with transactions → its transactions must be moved to another category (default "Khác" / Other) | 5.4 |
| BR-16 | Switching Income ↔ Expense after choosing a category → category cleared, user picks again | 5.1, 5.2 |

## 7. Data & states

**Information to store:**
- Transaction: type, amount, category, date, time, note, wallet, receipt photo, category source (AI / picked / new).
- Category: name, icon, type (Income/Expense), default or custom, hidden or visible.
- Recurring transaction: template transaction info, cycle, mode, start date.
- Recurring occurrence: due date, state.

| Object | From state | To | When |
|---|---|---|---|
| Recurring occurrence | Not due | Pending confirmation | 8:00 on due date, Confirm-reminder mode |
| Recurring occurrence | Not due | Recorded | 8:00 on due date, Automatic mode |
| Recurring occurrence | Pending confirmation | Recorded | User taps [Record] |
| Recurring occurrence | Pending confirmation | Skipped | User taps [Skip] |
| Default category | Visible | Hidden (can be shown again) | User hides the category |

## 8. Validation & limits

| Field / parameter | Required | Rule / value |
|---|---|---|
| Type | ✅ | Income or Expense; default Expense |
| Amount | ✅ | VND, integer, 1,000 – 10,000,000,000 |
| Category | ✅ | Same type as the transaction (BR-02) |
| Date | ✅ | Default today; not in the future (BR-05) |
| Time | — | Default current time |
| Note | — | Max 200 characters |
| Wallet / payment source | — | Cash / Card / E-wallet |
| Receipt photo | — | Max 1 photo, ≤ 5MB, JPG/PNG |
| New category name | ✅ when creating | 2–30 characters, not duplicating an existing category |
| Recurring cycle | ✅ when creating | Daily / Weekly / Monthly / Yearly |
| Max custom categories | | 50 / account |
| Max recurring transactions | | 20 / account |
| AI wait time | | 3 seconds |
| AI suggestions shown | | 1 |

## 9. Messages

App UI strings are in Vietnamese; the English translation is given for reference.

| Code | Type | When | Wording (VI — shown in app) | English translation |
|---|---|---|---|---|
| MSG-01 | Error | Amount missing | "Vui lòng nhập số tiền" | "Please enter an amount" |
| MSG-02 | Error | Amount out of range | "Số tiền phải từ 1.000đ đến 10.000.000.000đ" | "Amount must be between 1,000đ and 10,000,000,000đ" |
| MSG-03 | Error | Category missing | "Vui lòng chọn danh mục" | "Please choose a category" |
| MSG-04 | Error | Future date chosen | "Không thể chọn ngày trong tương lai" | "Cannot choose a future date" |
| MSG-05 | Error | Duplicate category name | "Danh mục này đã tồn tại" | "This category already exists" |
| MSG-06 | Error | Photo over 5MB | "Ảnh vượt quá 5MB, vui lòng chọn ảnh khác" | "Photo exceeds 5MB, please choose another" |
| MSG-07 | Error | No network on save | "Không có kết nối mạng. Vui lòng thử lại" | "No network connection. Please try again" |
| MSG-10 | Success | Transaction saved | "Đã lưu giao dịch thành công" + [Về danh sách] [Thêm khoản khác] | "Transaction saved successfully" + [Back to list] [Add another] |
| MSG-11 | Success | Transaction edited | "Đã cập nhật giao dịch" | "Transaction updated" |
| MSG-12 | Success | Transaction deleted | "Đã xoá giao dịch" | "Transaction deleted" |
| MSG-13 | Success | Category created | "Đã tạo danh mục {tên}" | "Category {name} created" |
| MSG-20 | Info | Delete confirmation | "Bạn chắc chắn muốn xoá giao dịch này? Hành động này không thể hoàn tác." [Huỷ] [Xoá] | "Are you sure you want to delete this transaction? This action cannot be undone." [Cancel] [Delete] |
| MSG-21 | Info | AI over 3 seconds | "Chưa có gợi ý, vui lòng chọn danh mục" | "No suggestion yet, please choose a category" |
| MSG-22 | Info | Recurring reminder | "Đến hạn: {tên} {số tiền}. Ghi nhận ngay?" [Bỏ qua] [Ghi nhận] | "Due: {name} {amount}. Record now?" [Skip] [Record] |
| MSG-23 | Info | Automatic recurring recorded | "Đã tự ghi {tên} {số tiền}" | "Auto-recorded {name} {amount}" |
| MSG-24 | Info | Logged out by login on another device | "Tài khoản đã đăng nhập trên thiết bị khác" | "Account signed in on another device" |

## 10. Exceptions

| Situation | System handling | What the user sees |
|---|---|---|
| Network lost when tapping Save | Not saved; data kept on the form | MSG-07, tap Save again when online |
| AI errors or takes over 3 seconds | Suggestion skipped | MSG-21, pick a category, save normally |
| App closed while entering | No draft saved | Empty form on reopen |
| Logged out while entering (login elsewhere) | Data being entered is lost | MSG-24 |
| Save tapped twice (slow network) | Only 1 transaction (BR-07) | 1 transaction in the list |
| Pending recurring occurrence never handled | Stays "Pending confirmation" (BR-13) | Still visible in the pending list |
| No transactions yet | — | Empty screen suggesting tapping "+" |
| Filter returns nothing | — | "No matching transactions", option to clear filters |
| Limit of 50 categories / 20 recurring reached | Block creating more | Message (wording finalized in SRS) |

## 11. Assumptions, risks & success metrics

**Assumptions:**
- About 1,000 users; mobile app only; VND only.
- Login / sign-up is handled by another feature (Q-01).
- Category suggestion uses an external AI service.

| Risk | Likelihood | Business impact | Mitigation |
|---|---|---|---|
| Users find manual entry tedious and abandon the app after a few weeks | Frequent | No data for Analytics and Chatbot | Only 3 required fields, AI category suggestion, recurring transactions |
| AI suggests wrongly too often, users lose trust | Occasional | Users ignore suggestions, poor categorization | Track the suggestion keep rate (BR-04); below threshold (Q-03) → revisit |
| Personal financial data leaked | Rare | Loss of reputation, breach of personal data protection rules | Send the AI only what is needed, never receipt photos |

**Success metrics:**
- ≥ 60% of users still have transactions in week 4 after sign-up.
- Adding 1 transaction takes ≤ 15 seconds.
- ≥ 70% of transactions keep the AI-suggested category.

## 12. Decision log

| Code | Decision | Reason / rejected option |
|---|---|---|
| DEC-01 | Record both income and expenses | The original idea only mentioned "spending"; income is needed for Finance Analytics to compute balance and savings rate |
| DEC-02 | Category mandatory before saving; dropped the "AI categorizes later" option | **Contradiction caught during the interview:** the BA approved a flow with an "Uncategorized" branch, then required "always categorize before saving" → decided per the later requirement, removing the "Uncategorized" state |
| DEC-03 | AI suggests when the user opens an empty category field, even without a note | Rejected option: suggest only when a note exists. Amount, time and history are also used so a suggestion is still possible |
| DEC-04 | Deleting a transaction is permanent, with confirmation | Rejected option: recycle bin restorable for N days. Confirmation follows Money Lover |
| DEC-05 | Recurring offers Automatic / Confirm-reminder; days 29–31 move to month-end | Follows Wallet, but does not skip months lacking the day as Wallet does |
| DEC-06 | Recurring edit: "Only this one / This and all future ones" | Follows Quicken; never editing recorded occurrences follows YNAB |
| DEC-07 | Default categories cannot be deleted | Finance Analytics needs a stable category set to compare months |
| DEC-08 | Online only, 1 device per account, data export belongs to Finance Analytics | Scope reduction: no multi-device sync or offline data handling needed |

## 13. Open questions

- [ ] Q-01: Which feature owns login / sign-up / the 1-device rule? The current 4 features have no Login/Account feature.
- [ ] Q-02: What exactly is the default category set (Income and Expense)?
- [ ] Q-03: What AI suggestion keep-rate threshold counts as "good"?
- [ ] Q-04: Is there a daily transaction limit to prevent spam?
