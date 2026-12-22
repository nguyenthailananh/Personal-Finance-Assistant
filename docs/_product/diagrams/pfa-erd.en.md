---
type: diagram-erd
feature: _product
status: draft
updated: 2026-12-22
lang: en
source: docs/_product/diagrams/pfa-erd.md
sources:
  - docs/_product/srs/pfa-srs.md
  - docs/expense-tracking/discovery/expense-tracking-discovery.md
  - docs/_product/product-scope.md
  - docs/_product/feature-list.md
---

# Personal Finance Assistant — ERD

> View as diagrams: [pfa-erd.en.html](pfa-erd.en.html)

One ERD for the whole product, referenced from SRS section 5 "Data requirements". Each information group appears once even when several modules use it. Detailed field lists (required, limits, format) belong to the FRD.

Not drawn, with reasons:

- **Reports (F3.01, F3.02):** computed from transactions, not stored separately.
- **Exported files (F3.03):** not stored.
- **AI suggestions (F2.01):** not stored separately; only the "category source" on the transaction is stored — enough for F2.02 to learn.
- **Per-module diagrams:** not needed yet — the overall ERD has room for the key information of every group.
Notation (crow's foot): `‖` exactly 1 · `o|` 0 or 1 · `o<` 0 or many · solid line = identifying relationship (the child cannot exist on its own; only Recurring template — Recurring occurrence) · dashed line = non-identifying relationship.

## 1. Overall ERD

- **Type:** ERD — information groups stored by the whole product and their relations (diagram-selection.md section 1, row 7)
- **Scope:** the 4 modules F1–F4 and the account
- **Related:** F1.01–F1.12, F2.02, F3.04, F4.01, F4.02; BR-01, BR-02, BR-04, BR-10 → BR-19; FR-43; NFR-06, NFR-09; DEC-08; Q-01, Q-05, Q-11; SRS section 5

```mermaid
erDiagram
    TAI_KHOAN ||..o{ GIAO_DICH : "records"
    TAI_KHOAN ||..o{ DANH_MUC : "has own set"
    TAI_KHOAN ||..o{ MAU_DINH_KY : "creates"
    TAI_KHOAN ||..o{ NGAN_SACH : "sets (Q-05)"
    TAI_KHOAN ||..o{ TIN_NHAN_CHAT : "chats"
    DANH_MUC ||..o{ GIAO_DICH : "classifies"
    DANH_MUC ||..o{ MAU_DINH_KY : "used by"
    DANH_MUC ||..o{ NGAN_SACH : "limits (Q-05)"
    MAU_DINH_KY ||--o{ LAN_DINH_KY : "generates"
    LAN_DINH_KY |o..o| GIAO_DICH : "recorded as"

    TAI_KHOAN {
        string thiet_bi "1 device per account (BR-01)"
        date ngay_tao "created on"
    }
    GIAO_DICH {
        string loai "Income or Expense"
        int so_tien "1,000 to 10 billion VND"
        date ngay "not in the future (BR-05)"
        string nguon_danh_muc "kept suggestion, picked, created (BR-04)"
        string ghi_chu "up to 200 characters"
    }
    DANH_MUC {
        string ten "2 to 30 characters"
        string loai "Income or Expense"
        string kieu "default or custom (BR-15)"
        string hien_thi "hidden or shown"
    }
    MAU_DINH_KY {
        string chu_ky "every 1 day, week, month, year"
        string che_do "Automatic or Remind to confirm (BR-10)"
        date ngay_bat_dau "start date"
        int so_tien "amount"
    }
    LAN_DINH_KY {
        date ngay_den_han "29 to 31 moves to month end (BR-12)"
        string trang_thai "Not yet due, Awaiting, Recorded, Skipped, Cancelled"
    }
    NGAN_SACH {
        string thang "assumption, awaits Q-05"
        int han_muc "limit"
    }
    TIN_NHAN_CHAT {
        string cau_hoi "question"
        string cau_tra_loi "answer"
        datetime thoi_diem "time"
    }
```

Entity and attribute codes stay in Vietnamese without diacritics (same as the VI file); meanings are in the table below.

| # | Information group | Meaning | Written by | Read by | Related codes |
|---|---|---|---|---|---|
| 1 | Account (`TAI_KHOAN`) | A registered user; all other information belongs to 1 account; limits are per account | Login (Q-01) | All modules | BR-01, BR-17, DEC-08, Q-01 |
| 2 | Transaction (`GIAO_DICH`) | 1 income / expense; exactly 1 category of the same type; with category source; receipt photo (≤ 1) | F1 | F2 (learning), F3 (reports), F4 (answers) | BR-02, BR-04, BR-05, BR-07, BR-17 |
| 3 | Category (`DANH_MUC`) | Each account has its own set: the default set (10 Expense, 5 Income) created at sign-up + up to 50 custom categories | F1 | F2, F3 | BR-15, BR-16, BR-17, DEC-09 |
| 4 | Recurring template (`MAU_DINH_KY`) | Template transaction details (no photo) + cycle every 1 day / week / month / year, no end date + mode; up to 20 per account | F1 | F1 | BR-10, BR-12, BR-13, BR-17, BR-18 |
| 5 | Recurring occurrence (`LAN_DINH_KY`) | Each due date of a template; "Recorded" creates 1 transaction; an occurrence "Awaiting confirmation" moves to "Cancelled" when the template is deleted | F1 | F1 | BR-11, BR-14, BR-18, BR-19 |
| 6 | Budget (`NGAN_SACH`) | Spending limit per category / month `[assumption]` | F3 | F3, F4 | F3.04, Q-05 |
| 7 | Chat message (`TIN_NHAN_CHAT`) | Chatbot questions and answers, stored per account for review; kept until the account is deleted (NFR-09) | F4 | F4 | F4.01, F4.02, FR-43, NFR-09 |

| Relation | Cardinality | Reason |
|---|---|---|
| Category — Transaction | Each transaction exactly 1 category; 1 category many transactions | Category is required (BR-02); deleting a custom category moves its transactions to another category (BR-16) |
| Category — Recurring template | Each template exactly 1 category | Same as transactions; deleting a category also moves templates (BR-16) |
| Recurring template — Recurring occurrence | 1 template many occurrences | 1 occurrence per due date |
| Recurring occurrence — Transaction | Each occurrence 0 or 1 transaction; each transaction belongs to at most 1 occurrence | Only "Recorded" occurrences create a transaction; manually entered transactions belong to none. Editing / deleting a transaction does not change the template (BR-19) |
| Account — Category | 1 account many categories, including the default set | Decided: default categories belong to each account, since each user renames / hides their own (BR-15) |

## Open questions

- [ ] Q-01: Which module owns login / sign-up / the 1-device rule? (Account group)
- [ ] Q-05: Does Finance Analytics have a budgeting feature? (Budget group)
- [ ] Q-11: Which Vietnamese personal data protection regulations apply? Resolved part: data is kept until the account is deleted; deleting the account removes all data within ≤ 30 days (NFR-09). (applies to every group)
