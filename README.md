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
Discovery → SRS → User Story → Wireframe → FRD → Test case → CR → Lịch sử / Phiên bản
```

## Tài liệu nổi bật

| Tài liệu | Nội dung | Bản Việt | Bản Anh |
|---|---|---|---|
| Project Profile | Bối cảnh sản phẩm, người dùng mục tiêu, ràng buộc chung, 7 app đối thủ | [project-profile.md](docs/_shared/project-profile.md) | [.en.md](docs/_shared/project-profile.en.md) |
| Product Scope | 4 module, luồng tổng giữa các module | [product-scope.md](docs/_product/product-scope.md) | [.en.md](docs/_product/product-scope.en.md) |
| Discovery Note — Expense Tracking | 17 quy tắc, 18 thông báo, 11 quyết định | [expense-tracking-discovery.md](docs/expense-tracking/discovery/expense-tracking-discovery.md) | [.en.md](docs/expense-tracking/discovery/expense-tracking-discovery.en.md) |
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
   │ Rules              │        │ Skill /feature-discovery     │        │ Hook             │
   │ working-agreement  │───────►│ 6 vòng "đề xuất trước,       │──ghi──►│ doc-history.js   │
   │ bilingual-docs     │ áp lên │ hỏi sau" + khung tài liệu    │  file  │ → history.md/.en │
   └────────────────────┘        └───────────────┬──────────────┘        └──────────────────┘
                                                 ▼
                              docs/{feature}/discovery/*.md + *.en.md
```

| Thành phần | File | Vai trò |
|---|---|---|
| Bối cảnh dự án cho AI | [CLAUDE.md](CLAUDE.md) | AI đọc mỗi phiên: sản phẩm, workflow, nơi lưu, quy ước |
| Skill | [/feature-discovery](.claude/skills/feature-discovery/SKILL.md) + [khung Discovery Note](.claude/skills/feature-discovery/discovery-note.md) | Làm rõ feature mới theo 6 vòng "đề xuất trước, hỏi sau" |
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
│   ├── skills/feature-discovery/   ← skill + khung tài liệu
│   ├── rules/                      ← working-agreement, bilingual-docs
│   ├── hooks/doc-history.js
│   └── settings.json
├── _scripts/                       ← script kiểm tra trước khi push
└── docs/
    ├── _shared/                    ← project-profile, glossary, history
    ├── _product/                   ← product-scope, srs/ (SRS chung cả sản phẩm)
    ├── {feature}/                  ← discovery/ userstories/ wireframes/ frd/ test/testcases/
    ├── cr/                         ← Change Request
    └── meetings/
```

## Công cụ

Claude Code (VS Code extension) · Git + GitHub Desktop · Markdown.

## Giấy phép

[CC BY-NC 4.0](LICENSE.vi.md) — © 2026 nguyenthailananh. Được dùng lại và chỉnh sửa nếu **ghi tên tác giả** (nguyenthailananh) và **không dùng cho mục đích thương mại**.
