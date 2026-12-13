# Personal Finance Assistant — AI-assisted BA Workspace

> [🇻🇳 Tiếng Việt](README.md) · 🇬🇧 English

Business Analysis documentation for a **personal finance assistant** mobile app, produced with AI (Claude Code) as a BA assistant — together with the full AI setup I designed myself: skills, working rules, hooks.

## Product

| # | Feature | Description | Status |
|---|---|---|---|
| F1 | Expense Tracking | Record daily income/expenses | Discovery ✅ |
| F2 | AI Categorization | AI auto-categorizes transactions | — |
| F3 | Finance Analytics | Reports, charts, spending trends, data export | — |
| F4 | AI Chatbot | Finance Q&A in natural language | — |

## BA workflow

```
Discovery → SRS → User Story → Wireframe → FRD → Test case → CR → History / Versions
```

## Key documents

| Document | Content | Vietnamese | English |
|---|---|---|---|
| Project Profile | Product context, target users, general constraints, 7 competitor apps | [project-profile.md](docs/_shared/project-profile.md) | [.en.md](docs/_shared/project-profile.en.md) |
| Product Scope | 4 modules, end-to-end flow between modules | [product-scope.md](docs/_product/product-scope.md) | [.en.md](docs/_product/product-scope.en.md) |
| Discovery Note — Expense Tracking | 17 rules, 18 messages, 11 decisions | [expense-tracking-discovery.md](docs/expense-tracking/discovery/expense-tracking-discovery.md) | [.en.md](docs/expense-tracking/discovery/expense-tracking-discovery.en.md) |
| Glossary | VI ↔ EN terms, BR / MSG / Q / DEC identifier codes | [glossary.md](docs/_shared/glossary.md) | [.en.md](docs/_shared/glossary.en.md) |

**Version management:** [CHANGELOG](CHANGELOG.en.md) · [per-document history](docs/_shared/history.en.md) (automatic)

## How I use AI

### Goals

- Bring AI into **each step** of the BA process, not just ad-hoc chat Q&A.
- Keep document quality: the AI must not invent requirements or write files before I approve.
- Build a **reusable AI workspace** for other projects.

### AI setup (self-designed)

```
             ┌──────────────────────────── CLAUDE.md ─────────────────────────────┐
             │ Context: product, workflow, locations, conventions (read each session) │
             └───────────────────────────────────┬────────────────────────────────┘
                                                 │
   ┌────────────────────┐        ┌───────────────┴──────────────┐        ┌──────────────────┐
   │ Rules              │        │ Skill /feature-discovery     │        │ Hook             │
   │ working-agreement  │───────►│ 6 "propose first, ask        │─writes►│ doc-history.js   │
   │ bilingual-docs     │ govern │ second" rounds + template    │ files  │ → history.md/.en │
   └────────────────────┘        └───────────────┬──────────────┘        └──────────────────┘
                                                 ▼
                              docs/{feature}/discovery/*.md + *.en.md
```

| Component | File | Role |
|---|---|---|
| Project context for the AI | [CLAUDE.md](CLAUDE.md) | Read by the AI every session: product, workflow, locations, conventions |
| Skill | [/feature-discovery](.claude/skills/feature-discovery/SKILL.md) + [Discovery Note template](.claude/skills/feature-discovery/discovery-note.md) | Clarifies a new feature in 6 "propose first, ask second" rounds |
| Working rules | [working-agreement.md](.claude/rules/working-agreement.md) | BA decides – AI proposes, ask before writing, no fabrication, catch contradictions |
| Bilingual rule | [bilingual-docs.md](.claude/rules/bilingual-docs.md) | Every document in Vietnamese + English |
| Hook | [doc-history.js](.claude/hooks/doc-history.js) | Auto-logs every AI create/edit of a document |
| Permissions | [settings.json](.claude/settings.json) | The AI may only edit freely inside `docs/` |

### Controlling AI output quality

- **Ask before writing** — the AI describes what it will create/edit; it writes only after I approve.
- **No fabrication** — missing information → open question `Q-xx`; assumptions labelled as such; research must cite sources.
- **Catch contradictions** — new information conflicting with a decision → the AI stops, asks, logs `DEC-xx`.
- **Limited permissions** — the AI may only edit freely inside `docs/`.
- **Self-check before asking for approval** — every flow has numbered steps, every limit has a number, every message is exact wording.
- **Automatic history + Git** — every change can be reviewed / reverted.

## Structure

```
├── README / CLAUDE / CHANGELOG (.md + .en.md), LICENSE
├── .claude/
│   ├── skills/feature-discovery/   ← skill + document template
│   ├── rules/                      ← working-agreement, bilingual-docs
│   ├── hooks/doc-history.js
│   └── settings.json
├── _scripts/                       ← pre-push safety check script
└── docs/
    ├── _shared/                    ← project-profile, glossary, history
    ├── _product/                   ← product-scope, srs/ (shared product SRS)
    ├── {feature}/                  ← discovery/ userstories/ wireframes/ frd/ test/testcases/
    ├── cr/                         ← Change Requests
    └── meetings/
```

## Tools

Claude Code (VS Code extension) · Git + GitHub Desktop · Markdown.

## License

[CC BY-NC 4.0](LICENSE.en.md) — © 2026 nguyenthailananh. Reuse and adaptation are allowed with **attribution** (nguyenthailananh) and for **non-commercial purposes only**.
