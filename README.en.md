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
 /feature-discovery ──► /product-scope ──► /feature-list ──► /diagrams ──► /srs
   (per feature)          (whole product)    (whole product)  (product +      (whole product)
                                                               per feature)       │
       ┌───────────────────────────────────────────────────────────────────────────┘
       ▼
 /wireframe ──► /user-story ──► /frd ──► /test-cases ──► CR ──► History / Versions
 (per feature)
```

Each step is a skill; each skill reads the outputs of earlier steps as its source. `BR / MSG / Q / DEC / F / FR / SCR / US / TC` codes stay unchanged throughout for traceability.

### Skill details

| # | Step | Skill (spec) | What it does | Inputs | Output saved in | Status |
|---|---|---|---|---|---|---|
| 1 | Discovery | [/feature-discovery](.claude/skills/feature-discovery/SKILL.md) | Clarify one feature in 6 "propose first, ask second" rounds | Idea, project-profile, glossary | [{feature}/discovery/](docs/expense-tracking/discovery/) | Complete |
| 2 | Product Scope | [/product-scope](.claude/skills/product-scope/SKILL.md) | Consolidate Discovery Notes into product-level modules, scope, end-to-end flow | Discovery Notes, project-profile | [_product/product-scope.md](docs/_product/product-scope.en.md) | Complete |
| 3 | Feature List | [/feature-list](.claude/skills/feature-list/SKILL.md) | Module → Feature → Function tree, with priority | Product Scope, MoSCoW in Discovery | [_product/](docs/_product/) `feature-list.md` | Skeleton |
| 4 | Diagrams | [/diagrams](.claude/skills/diagrams/SKILL.md) | Context, use case, business flow, BPMN, state (Mermaid) | Product Scope, Feature List, Discovery flows | [_product/diagrams/](docs/_product/diagrams/), [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Skeleton |
| 5 | SRS | [/srs](.claude/skills/srs/SKILL.md) | Requirements specification for the whole product (IEEE 29148) | Product Scope, Feature List, Diagrams, Discovery, glossary | [_product/srs/](docs/_product/srs/) | Skeleton |
| 6 | Wireframe | [/wireframe](.claude/skills/wireframe/SKILL.md) | Screen list, screen flow, wireframe per screen | SRS, flows, feature diagrams | [{feature}/wireframes/](docs/expense-tracking/wireframes/) | Skeleton |
| 7 | User Story | [/user-story](.claude/skills/user-story/SKILL.md) | User stories + acceptance criteria (Given/When/Then) | SRS, Wireframe | [{feature}/userstories/](docs/expense-tracking/userstories/) | Skeleton |
| 8 | FRD | [/frd](.claude/skills/frd/SKILL.md) | Detailed spec per function: fields, validation, messages, processing | User Story, Wireframe, SRS, BR, MSG | [{feature}/frd/](docs/expense-tracking/frd/) | Skeleton |
| 9 | Test case | [/test-cases](.claude/skills/test-cases/SKILL.md) | Test cases + FR → US → TC traceability matrix | FRD, acceptance criteria, BR, MSG | [{feature}/test/testcases/](docs/expense-tracking/test/testcases/) | Skeleton |

- Click a skill name to read its full spec (`SKILL.md`): steps, rules, document template.
- `{feature}` is each feature's folder (`expense-tracking`, `ai-categorization`, `finance-analytics`, `ai-chatbot`); links in the table point to the Expense Tracking folder as an example.
- **Skeleton**: inputs, outputs and identifier codes defined; core content in progress.

## Key documents

| Document | Content | Vietnamese | English |
|---|---|---|---|
| Project Profile | Product context, target users, general constraints, 7 competitor apps | [project-profile.md](docs/_shared/project-profile.md) | [.en.md](docs/_shared/project-profile.en.md) |
| SRS | Software requirements specification for the whole product | | |
| [Expense Tracking](docs/expense-tracking/) — User Story | | | |
| [Expense Tracking](docs/expense-tracking/) — Wireframe | | | |
| [Expense Tracking](docs/expense-tracking/) — FRD | | | |
| [Expense Tracking](docs/expense-tracking/) — Test case | | | |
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
   │ Rules              │        │ Skills: 9 workflow steps     │        │ Hook             │
   │ working-agreement  │───────►│ /feature-discovery → …       │─writes►│ doc-history.js   │
   │ bilingual-docs     │ govern │ → /test-cases + templates    │ files  │ → history.md/.en │
   └────────────────────┘        └───────────────┬──────────────┘        └──────────────────┘
                                                 ▼
                              docs/**/*.md + *.en.md
```

| Component | File | Role |
|---|---|---|
| Project context for the AI | [CLAUDE.md](CLAUDE.md) | Read by the AI every session: product, workflow, locations, conventions |
| Skills | [.claude/skills/](.claude/skills/) | 9 skills for the 9 workflow steps — see [Skill details](#skill-details) |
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
│   ├── skills/                     ← 9 skills, one folder each (SKILL.md + document template)
│   ├── rules/                      ← working-agreement, bilingual-docs
│   ├── hooks/doc-history.js
│   └── settings.json
├── _scripts/                       ← pre-push safety check script
└── docs/
    ├── _shared/                    ← project-profile, glossary, history
    ├── _product/                   ← product-scope, feature-list, diagrams/, srs/
    ├── {feature}/                  ← discovery/ diagrams/ wireframes/ userstories/ frd/ test/testcases/
    ├── cr/                         ← Change Requests
    └── meetings/
```

## Tools

Claude Code (VS Code extension) · Git + GitHub Desktop · Markdown.

## License

[CC BY-NC 4.0](LICENSE.en.md) — © 2026 nguyenthailananh. Reuse and adaptation are allowed with **attribution** (nguyenthailananh) and for **non-commercial purposes only**.
