---
type: testcases
feature: expense-tracking
status: draft
updated: 2026-12-23
lang: en
source: expense-tracking-testcases-f1-06.md
sources:
  - docs/expense-tracking/frd/expense-tracking-frd.md
  - docs/expense-tracking/userstories/expense-tracking-userstories.md
---

# F1.06 — Attach a receipt photo — Test Cases

> Part of [expense-tracking-testcases.en.md](expense-tracking-testcases.en.md). FRD: [F1.06](../../frd/expense-tracking-frd.en.md#36-f106--attach-a-receipt-photo).
> **Test image files** (prepared by QA): `hoadon.jpg` (1MB) · `hoadon.png` (1MB) · `hoadon-moi.png` (1MB) · `hoadon.heic` (1MB) · `hoadon.pdf` (1MB) · `hoadon-6mb.jpg` (6MB) · `anh-4-9mb.jpg` (4.9MB) · `anh-5-1mb.jpg` (5.1MB).
> **Transaction with a photo** used in TC-052, 053 — created as in TC-051 (source: FR-14): Expense 50.000 đ "Ăn uống" (Food & drink) with note "Có hoá đơn" (Has receipt), photo `hoadon.jpg`.

## 1. Main flow

#### TC-051 — Save a transaction with a JPG or PNG photo and view it again

| Item | Content |
|---|---|
| Purpose | Checks the receipt photo is stored with the transaction for later reference |
| Type | Happy |
| Priority | Low |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.06 step 1–4 · US-03 AC-1 · FR-14 · MSG-10 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, enter the amount, note, choose a category | `50.000` · `"Có hoá đơn"` · `"Ăn uống"` | The form is complete |
| 2 | Choose to add a photo, pick 1 photo | `hoadon.jpg` | The form shows hoadon.jpg attached |
| 3 | Tap "Lưu" (Save), tap [Về danh sách] (Back to list) | — | MSG-10 "Đã lưu giao dịch thành công" (Transaction saved) appears, then SCR-01 opens |
| 4 | Tap the "Có hoá đơn" transaction | — | SCR-02 shows the hoadon.jpg photo |
| 5 | Repeat steps 1–4 with a PNG photo | `hoadon.png` | SCR-02 shows the hoadon.png photo |

#### TC-052 — Choosing another photo replaces the old one

| Item | Content |
|---|---|
| Purpose | Checks the max-1-photo rule when the user changes the photo |
| Type | Happy |
| Priority | Low |
| Run | Automatable |
| Preconditions | The transaction with a photo exists (see top of file) |
| Trace | F1.06 step 1a · US-03 AC-2 · FR-14 · MSG-11 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Có hoá đơn" transaction on SCR-01 | — | SCR-02 shows the hoadon.jpg photo |
| 2 | Tap "Đổi ảnh" (Change photo), pick 1 photo | `hoadon-moi.png` | The form shows hoadon-moi.png in place of hoadon.jpg |
| 3 | Tap "Lưu" (Save), then tap the "Có hoá đơn" transaction again | — | MSG-11 "Đã cập nhật giao dịch" (Transaction updated) appears; reopening shows only 1 photo, hoadon-moi.png |

#### TC-053 — Removing the photo leaves the transaction without a photo

| Item | Content |
|---|---|
| Purpose | Checks users can remove a wrongly attached photo |
| Type | Happy |
| Priority | Low |
| Run | Automatable |
| Preconditions | The transaction with a photo exists (see top of file) |
| Trace | F1.06 step 1b · US-03 AC-2 · FR-14 · MSG-11 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap the "Có hoá đơn" transaction on SCR-01 | — | SCR-02 shows the hoadon.jpg photo |
| 2 | Tap "Gỡ ảnh" (Remove photo) | — | The form has no photo |
| 3 | Tap "Lưu" (Save), then tap the "Có hoá đơn" transaction again | — | MSG-11 "Đã cập nhật giao dịch" appears; reopening shows the transaction has no photo |

## 2. Errors and exceptions

#### TC-054 — Error when the photo has the wrong format or is over 5MB

| Item | Content |
|---|---|
| Purpose | Checks the app only accepts JPG / PNG up to 5MB |
| Type | Error |
| Priority | Low |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.06 step 3a · US-03 AC-3 · FR-14 · MSG-06 · SCR-02 · SRS error row 6 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, choose to add a photo, pick 1 file | `hoadon.heic` | MSG-06 "Ảnh phải là JPG/PNG và không quá 5MB" (Photo must be JPG/PNG and no larger than 5MB) appears; the form has no photo |
| 2 | Choose to add a photo, pick 1 file | `hoadon.pdf` | MSG-06 "Ảnh phải là JPG/PNG và không quá 5MB" appears; the form has no photo |
| 3 | Choose to add a photo, pick 1 file | `hoadon-6mb.jpg` (6MB) | MSG-06 "Ảnh phải là JPG/PNG và không quá 5MB" appears; the form has no photo |

## 3. Boundary values

#### TC-055 — A 4.9MB photo can be attached

| Item | Content |
|---|---|
| Purpose | Checks a photo just under the 5MB limit is accepted |
| Type | Boundary |
| Priority | Low |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.06 step 3 · US-03 AC-1 · FR-14 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, choose to add a photo, pick 1 photo | `anh-4-9mb.jpg` (4.9MB) | The form shows the photo attached; MSG-06 does not appear |

#### TC-056 — Error for a 5.1MB photo

| Item | Content |
|---|---|
| Purpose | Checks a photo just over the 5MB limit is blocked |
| Type | Boundary |
| Priority | Low |
| Run | Automatable |
| Preconditions | — |
| Trace | F1.06 step 3a · US-03 AC-3 · FR-14 · MSG-06 · SCR-02 |
| Ready | Yes |

| Step | Action | Data | Expected result |
|---|---|---|---|
| 1 | Tap "+" on SCR-01, choose to add a photo, pick 1 photo | `anh-5-1mb.jpg` (5.1MB) | MSG-06 "Ảnh phải là JPG/PNG và không quá 5MB" appears; the form has no photo |
