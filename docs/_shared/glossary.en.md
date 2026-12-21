---
type: glossary
status: draft
updated: 2026-12-20
links: []
lang: en
source: glossary.md
---

# Glossary

> Translation standard for English versions (`.claude/rules/bilingual-docs.md`). New terms → add to both versions.

| Term (VI) | Term (EN) | Definition | Notes |
|---|---|---|---|
| Giao dịch | Transaction | A recorded income or expense entry | |
| Khoản thu | Income | Money in: salary, bonus... | |
| Khoản chi | Expense | Money out | |
| Danh mục | Category | Group used to classify transactions (Food, Transport, Salary...) | |
| Danh mục mặc định | Default category | Category pre-created by the system | |
| Danh mục tự tạo | Custom category | Category created by the user | |
| Ví / nguồn tiền | Wallet / Payment source | Cash, card, e-wallet | |
| Giao dịch định kỳ | Recurring transaction | Transaction repeating on a schedule | |
| Đề xuất danh mục (AI) | AI category suggestion | Category suggested by AI for a transaction | |
| Tài khoản | Account | A registered user; all information belongs to 1 account | ERD: `TAI_KHOAN` |
| Mẫu giao dịch định kỳ | Recurring template | Template transaction details + cycle + mode, used to create recurring transactions | ERD: `MAU_DINH_KY` |
| Lần định kỳ | Recurring occurrence | One due date of a recurring template, with a state | ERD: `LAN_DINH_KY` |
| Nguồn danh mục | Category source | How a transaction's category was chosen: kept AI suggestion / picked / newly created | BR-04 |
| Ngân sách | Budget | Spending limit per category / month | Awaits Q-05; ERD: `NGAN_SACH` |
| Tin nhắn chat | Chat message | One chatbot question and answer, stored per account | ERD: `TIN_NHAN_CHAT` |
| BA | Business Analyst | Business analysis specialist | |
| SRS | Software Requirements Specification | Software requirements specification | |
| FRD | Functional Requirements Document | Functional requirements document | |
| CR | Change Request | Request to change a document after baseline | |
| User story | User story | Describes an outcome the user wants: "As a … I want … so that …" | Code `US-xx` |
| Tiêu chí chấp nhận | Acceptance criteria | Conditions for accepting a story as done, written as Given / When / Then | Code `AC-n` |
| Chờ xác nhận | Awaiting confirmation | State of a due occurrence in Confirm reminder mode, waiting for the user to Record / Skip | BR-14 |
| Đã huỷ (lần định kỳ) | Cancelled (recurring occurrence) | State of an occurrence "Awaiting confirmation" when its recurring template is deleted; no transaction is created | BR-18 |

## Identifier codes

Codes stay unchanged across all documents (Discovery, SRS, User Story, Test case, CR) for traceability. Numbered continuously across the project.

| Code | Meaning | Example |
|---|---|---|
| F{m}.{nn} | Function code in the Feature List: module number + sequence; never renumbered once assigned | F1.01: Add a transaction |
| BR-xx | Business Rule | BR-02: Category is mandatory and must match the transaction type (Income/Expense) |
| MSG-xx | Message shown in the app: 01–09 error, 10–19 success, 20–29 info | MSG-10: "Đã lưu giao dịch thành công" ("Transaction saved successfully") |
| Q-xx | Open question — not yet known or decided; once answered it usually becomes a DEC or BR | Q-01: Which module owns login? |
| DEC-xx | Decision made, with rationale and rejected options | DEC-04: Deleting a transaction is permanent, with confirmation |
| FR-xx | Functional requirement (SRS); numbered continuously product-wide, each FR points to 1 F function | FR-05: Save a valid transaction and show MSG-10 |
| NFR-xx | Non-functional requirement (SRS), measurable / testable; numbered continuously | NFR-01: Finish adding 1 transaction in ≤ 15 seconds |
| SCR-xx | Screen code, assigned in the user flow (`/diagram-userflow`), numbered per feature; reused by wireframe, FRD, test cases | SCR-02: Add / edit transaction |
| US-xx | User story (`/user-story`); numbered continuously product-wide, each story points to ≥ 1 FR | US-01: Record an income / expense |
| AC-n | Acceptance criterion of a story, numbered within each story; when cited elsewhere, write it with the story | US-01 AC-3: Empty / out-of-range amount → MSG-01, MSG-02 |
| TC-xxx | Test case (`/test-cases`); 3 digits, numbered continuously product-wide, never renumbered or reused | TC-005: Error when the amount is empty |
