# Personal Finance Assistant — AI-assisted BA Workspace

> 🇻🇳 Tiếng Việt · [🇬🇧 English](README.en.md)

Bộ tài liệu Business Analysis cho một app mobile **trợ lý tài chính cá nhân**, được làm với AI (Claude Code) như một trợ lý BA — kèm toàn bộ cấu hình AI tôi tự thiết kế: skill, quy tắc làm việc, hook.

## Sản phẩm

| # | Feature | Mô tả | Trạng thái |
|---|---|---|---|
| F1 | Expense Tracking | Ghi nhận thu/chi hằng ngày | Discovery ✅ |
| F2 | AI Categorization | AI tự phân loại giao dịch | — |
| F3 | Finance Analytics | Báo cáo, biểu đồ, xu hướng chi tiêu, xuất dữ liệu | — |
| F4 | AI Chatbot | Hỏi đáp tài chính bằng ngôn ngữ tự nhiên | — |

## Quy trình BA

```
 /feature-discovery ──► /product-scope ──► /feature-list ──► /diagrams ──► /srs
   (từng feature)         (cả sản phẩm)      (cả sản phẩm)    (sản phẩm +     (cả sản phẩm)
                                                               từng feature)      │
       ┌───────────────────────────────────────────────────────────────────────────┘
       ▼
 /wireframe ──► /user-story ──► /frd ──► /test-cases ──► CR ──► Lịch sử / Phiên bản
 (từng feature)
```

Mỗi bước là một skill; skill sau đọc đầu ra của các bước trước làm nguồn. Mã `BR / MSG / Q / DEC / F / FR / SCR / US / TC` giữ nguyên xuyên suốt để truy vết.

### Chi tiết từng skill

| # | Bước | Skill (mô tả) | Làm gì | Đầu vào | Đầu ra lưu tại | Trạng thái |
|---|---|---|---|---|---|---|
| 1 | Discovery | [/feature-discovery](.claude/skills/feature-discovery/SKILL.md) | Làm rõ một feature qua 6 vòng "đề xuất trước, hỏi sau" | Ý tưởng, project-profile, glossary | [{feature}/discovery/](docs/expense-tracking/discovery/) | Hoàn thiện |
| 2 | Product Scope | [/product-scope](.claude/skills/product-scope/SKILL.md) | Tổng hợp các Discovery Note thành module, phạm vi, luồng tổng cấp sản phẩm | Discovery Note, project-profile | [_product/product-scope.md](docs/_product/product-scope.md) | Hoàn thiện |
| 3 | Feature List | [/feature-list](.claude/skills/feature-list/SKILL.md) | Cây Module → Feature → Chức năng, kèm ưu tiên | Product Scope, MoSCoW trong Discovery | [_product/](docs/_product/) `feature-list.md` | Khung |
| 4 | Diagrams | [/diagrams](.claude/skills/diagrams/SKILL.md) | Context, use case, business flow, BPMN, state (Mermaid) | Product Scope, Feature List, luồng Discovery | [_product/diagrams/](docs/_product/diagrams/), [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Khung |
| 5 | SRS | [/srs](.claude/skills/srs/SKILL.md) | Đặc tả yêu cầu cho cả sản phẩm (IEEE 29148) | Product Scope, Feature List, Diagrams, Discovery, glossary | [_product/srs/](docs/_product/srs/) | Khung |
| 6 | Wireframe | [/wireframe](.claude/skills/wireframe/SKILL.md) | Danh sách màn hình, chuyển màn hình, wireframe từng màn hình | SRS, luồng, sơ đồ feature | [{feature}/wireframes/](docs/expense-tracking/wireframes/) | Khung |
| 7 | User Story | [/user-story](.claude/skills/user-story/SKILL.md) | User story + tiêu chí chấp nhận (Given/When/Then) | SRS, Wireframe | [{feature}/userstories/](docs/expense-tracking/userstories/) | Khung |
| 8 | FRD | [/frd](.claude/skills/frd/SKILL.md) | Đặc tả chi tiết từng chức năng: trường, kiểm tra, thông báo, xử lý | User Story, Wireframe, SRS, BR, MSG | [{feature}/frd/](docs/expense-tracking/frd/) | Khung |
| 9 | Test case | [/test-cases](.claude/skills/test-cases/SKILL.md) | Test case + ma trận truy vết FR → US → TC | FRD, tiêu chí chấp nhận, BR, MSG | [{feature}/test/testcases/](docs/expense-tracking/test/testcases/) | Khung |

- Bấm tên skill để đọc mô tả đầy đủ (`SKILL.md`): các bước, quy tắc, khung tài liệu.
- `{feature}` là thư mục của từng feature (`expense-tracking`, `ai-categorization`, `finance-analytics`, `ai-chatbot`); link trong bảng dẫn tới thư mục của Expense Tracking làm ví dụ.
- **Khung**: đã định nghĩa đầu vào, đầu ra, mã định danh; nội dung lõi đang xây dựng.

## Tài liệu nổi bật

| Tài liệu | Nội dung | Bản Việt | Bản Anh |
|---|---|---|---|
| Project Profile | Bối cảnh sản phẩm, người dùng mục tiêu, ràng buộc chung, 7 app đối thủ | [project-profile.md](docs/_shared/project-profile.md) | [.en.md](docs/_shared/project-profile.en.md) |
| SRS | Đặc tả yêu cầu phần mềm cho cả sản phẩm | | |
| [Expense Tracking](docs/expense-tracking/) — User Story | | | |
| [Expense Tracking](docs/expense-tracking/) — Wireframe | | | |
| [Expense Tracking](docs/expense-tracking/) — FRD | | | |
| [Expense Tracking](docs/expense-tracking/) — Test case | | | |
| Glossary | Thuật ngữ Việt ↔ Anh, mã định danh BR / MSG / Q / DEC | [glossary.md](docs/_shared/glossary.md) | [.en.md](docs/_shared/glossary.en.md) |

**Quản lý phiên bản:** [CHANGELOG](CHANGELOG.md) · [lịch sử từng tài liệu](docs/_shared/history.md) (tự động)

## Cách tôi dùng AI

### Mục tiêu

- Đưa AI vào **từng bước** của quy trình BA, không chỉ chat hỏi đáp rời rạc.
- Giữ chất lượng tài liệu: AI không được tự bịa yêu cầu, không tự ghi file khi tôi chưa duyệt.
- Dựng một **workspace AI có thể tái sử dụng** cho dự án khác.

### Cấu hình AI (tự thiết kế)

```
             ┌──────────────────────────── CLAUDE.md ────────────────────────────┐
             │  Bối cảnh: sản phẩm, workflow, nơi lưu, quy ước (AI đọc mỗi phiên) │
             └───────────────────────────────────┬───────────────────────────────┘
                                                 │
   ┌────────────────────┐        ┌───────────────┴──────────────┐        ┌──────────────────┐
   │ Rules              │        │ Skills: 9 bước quy trình     │        │ Hook             │
   │ working-agreement  │───────►│ /feature-discovery → …       │──ghi──►│ doc-history.js   │
   │ bilingual-docs     │ áp lên │ → /test-cases + khung t.liệu │  file  │ → history.md/.en │
   └────────────────────┘        └───────────────┬──────────────┘        └──────────────────┘
                                                 ▼
                              docs/**/*.md + *.en.md
```

| Thành phần | File | Vai trò |
|---|---|---|
| Bối cảnh dự án cho AI | [CLAUDE.md](CLAUDE.md) | AI đọc mỗi phiên: sản phẩm, workflow, nơi lưu, quy ước |
| Skill | [.claude/skills/](.claude/skills/) | 9 skill theo 9 bước quy trình — xem [Chi tiết từng skill](#chi-tiết-từng-skill) |
| Quy tắc làm việc | [working-agreement.md](.claude/rules/working-agreement.md) | BA quyết – AI đề xuất, xin phép trước khi ghi, không bịa, bắt mâu thuẫn |
| Quy tắc song ngữ | [bilingual-docs.md](.claude/rules/bilingual-docs.md) | Mọi tài liệu có bản Việt + Anh |
| Hook | [doc-history.js](.claude/hooks/doc-history.js) | Tự ghi lịch sử mỗi lần AI tạo/sửa tài liệu |
| Cấu hình quyền | [settings.json](.claude/settings.json) | AI chỉ được tự sửa trong `docs/` |

### Kiểm soát chất lượng output của AI

- **Xin phép trước khi ghi** — AI mô tả sẽ tạo/sửa gì, tôi duyệt mới ghi.
- **Không bịa** — thiếu thông tin → câu hỏi mở `Q-xx`; giả định ghi rõ là giả định; tra cứu phải có nguồn.
- **Bắt mâu thuẫn** — thông tin mới trái điều đã chốt → AI dừng, hỏi lại, ghi `DEC-xx`.
- **Giới hạn quyền** — AI chỉ được tự sửa trong `docs/`.
- **Tự kiểm trước khi xin duyệt** — mỗi luồng có bước đánh số, mọi giới hạn có con số, mọi thông báo là câu nguyên văn.
- **Lịch sử tự động + Git** — mọi thay đổi đều xem lại / quay lại được.

## Cấu trúc

```
├── README / CLAUDE / CHANGELOG (.md + .en.md), LICENSE
├── .claude/
│   ├── skills/                     ← 9 skill, mỗi skill 1 thư mục (SKILL.md + khung tài liệu)
│   ├── rules/                      ← working-agreement, bilingual-docs
│   ├── hooks/doc-history.js
│   └── settings.json
├── _scripts/                       ← script kiểm tra trước khi push
└── docs/
    ├── _shared/                    ← project-profile, glossary, history
    ├── _product/                   ← product-scope, feature-list, diagrams/, srs/
    ├── {feature}/                  ← discovery/ diagrams/ wireframes/ userstories/ frd/ test/testcases/
    ├── cr/                         ← Change Request
    └── meetings/
```

## Công cụ

Claude Code (VS Code extension) · Git + GitHub Desktop · Markdown.

## Giấy phép

[CC BY-NC 4.0](LICENSE.vi.md) — © 2026 nguyenthailananh. Được dùng lại và chỉnh sửa nếu **ghi tên tác giả** (nguyenthailananh) và **không dùng cho mục đích thương mại**.
