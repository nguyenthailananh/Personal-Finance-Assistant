# Personal Finance Assistant — AI-assisted BA Workspace

> [🇻🇳 Tiếng Việt](README.md) · 🇬🇧 English

Business Analysis documentation for a **personal finance assistant** mobile app, produced with AI (Claude Code) as a BA assistant — together with the full AI setup I designed myself: skills, working rules, hooks.

---

# A. Project

## Project description

**Personal Finance Assistant** is a mobile app that helps individual users record daily income and expenses, get AI category suggestions, view financial reports and ask a Vietnamese-language chatbot about their own finances.

- **Problem:** users do not know where their money went by the end of the month; manual tracking is easily abandoned and categorizing each expense by hand is off-putting.
- **Users:** employed individuals with a monthly income and small daily spending.
- **Platform & constraints:** mobile app, Vietnamese market, VND only, login required, online only.

## Features

| # | Module | Description | Documentation progress |
|---|---|---|---|
| F1 | Expense Tracking | Add, view, edit, delete income/expense transactions; recurring transactions; category management | Discovery ✅ · Feature List ✅ |
| F2 | AI Categorization | AI suggests a category while the user enters a transaction | Feature List ✅ |
| F3 | Finance Analytics | Income/expense reports by period and category; data export | Feature List ✅ |
| F4 | AI Chatbot | Finance Q&A in natural language | Feature List ✅ |

## Project documents

| Document | Content | Vietnamese | English |
|---|---|---|---|
| Project Profile | Product overview, target users, differentiators, general constraints, 7 competitor apps, open-question tracker | [project-profile.md](docs/_product/project-profile.md) | [.en.md](docs/_product/project-profile.en.md) |
| Product Scope | 4 modules, dependencies between modules, end-to-end flow | [product-scope.md](docs/_product/product-scope.md) | [.en.md](docs/_product/product-scope.en.md) |
| Feature List | 24 functions (codes F1.01…), MoSCoW priority, dependencies, documentation progress, user journey | [feature-list.md](docs/_product/feature-list.md) | [.en.md](docs/_product/feature-list.en.md) |
| SRS | Software requirements specification for the whole product | | |

Detailed per-feature documents (Discovery Note, Wireframe, User Story, FRD, Test case) live in each feature's folder — see [B.1](#1-ba-workflow--skills) and [B.2](#2-folder-structure).

---

# B. Applying AI

## 1. BA workflow & skills

```
 /feature-discovery ──► /product-scope ──► /feature-list ──► [overview diagrams] ──► /srs
   (per feature)          (whole product)    (whole product)  (whole product)         │
       ┌──────────────────────────────────────────────────────────────────────────────┘
       ▼
 /diagram-userflow ──► /wireframe ──► /user-story ──► /frd + [flow diagrams] ──► /test-cases
 (per feature)                                         (per function)             │
       ┌──────────────────────────────────────────────────────────────────────────┘
       ▼
 CR ──► History / Versions
```

`[overview diagrams]` = 4a context, 4b use case, 4i BPMN, 4g ERD — the product-level diagrams the SRS needs (IEEE 29148), run on their own or called by `/srs` (the BA picks which diagrams to draw). `4h` user flow is drawn after the SRS, before wireframes. `[flow diagrams]` = 4c–4f, drawn per function while writing the FRD. Chosen via [diagram-selection.md](.claude/rules/diagram-selection.md).

Each step is a skill; each skill reads the outputs of earlier steps as its source. `BR / MSG / Q / DEC / F / FR / SCR / US / TC` codes stay unchanged throughout for traceability.

| # | Skill (spec) | Usage | What it does | Inputs | Output saved in | Status |
|---|---|---|---|---|---|---|
| 1 | [/feature-discovery](.claude/skills/feature-discovery/SKILL.md) | `/feature-discovery <feature or idea>` | Clarify one feature in 6 "propose first, ask second" rounds | Idea, project-profile, glossary | [{feature}/discovery/](docs/expense-tracking/discovery/) | Complete |
| 2 | [/product-scope](.claude/skills/product-scope/SKILL.md) | `/product-scope` | Consolidate Discovery Notes into product-level modules, scope, end-to-end flow | Discovery Notes, project-profile | [_product/product-scope.md](docs/_product/product-scope.en.md) | Complete |
| 3 | [/feature-list](.claude/skills/feature-list/SKILL.md) | `/feature-list` | Module → Group → Function tree (code F1.01), priority, dependencies, documentation progress, user journey | Product Scope, MoSCoW in Discovery | [_product/feature-list.md](docs/_product/feature-list.en.md) | Complete |
| 4a | [/diagram-context](.claude/skills/diagram-context/SKILL.md) | `/diagram-context` | Product context + flow between modules (Mermaid) | Product Scope, Feature List, Discovery flows | [_product/diagrams/](docs/_product/diagrams/) | Complete |
| 4b | [/diagram-usecase](.claude/skills/diagram-usecase/SKILL.md) | `/diagram-usecase` | Who can do what, include / extend (PlantUML) | Product Scope, Feature List, Discovery flows | [_product/diagrams/](docs/_product/diagrams/) | Complete |
| 4c | [/diagram-activity](.claude/skills/diagram-activity/SKILL.md) | `/diagram-activity <feature>` | 1–2-role flow with branches (Mermaid) | Product Scope, Feature List, Discovery flows | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Complete |
| 4d | [/diagram-swimlane](.claude/skills/diagram-swimlane/SKILL.md) | `/diagram-swimlane <feature>` | ≥ 3-role flow, one column per role (PlantUML) | Product Scope, Feature List, Discovery flows | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Complete |
| 4e | [/diagram-sequence](.claude/skills/diagram-sequence/SKILL.md) | `/diagram-sequence <feature>` | Time-ordered exchange with external services (Mermaid) | Product Scope, Feature List, Discovery flows | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Complete |
| 4f | [/diagram-state](.claude/skills/diagram-state/SKILL.md) | `/diagram-state <feature>` | State lifecycle of an object (Mermaid) | Product Scope, Feature List, Discovery flows | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Complete |
| 4g | [/diagram-erd](.claude/skills/diagram-erd/SKILL.md) | `/diagram-erd` | Information groups stored by the whole product and their relations (Mermaid) — 1 shared ERD | SRS Data requirements section, all Discovery Notes, Product Scope | [_product/diagrams/](docs/_product/diagrams/) | Complete |
| 4h | [/diagram-userflow](.claude/skills/diagram-userflow/SKILL.md) | `/diagram-userflow <feature>` | Screens, transitions, flow split for wireframes (Mermaid) | Product Scope, Feature List, Discovery flows | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Complete |
| 4i | [/diagram-bpmn](.claude/skills/diagram-bpmn/SKILL.md) | `/diagram-bpmn` | Product-level business process across roles, BPMN 2.0, downloadable .bpmn file | Product Scope, project-profile, Discovery flows | [_product/diagrams/](docs/_product/diagrams/) | Complete |
| 5 | [/srs](.claude/skills/srs/SKILL.md) | `/srs [module]` | One requirements specification for the whole product (IEEE 29148): FRs in "When / If" form, measurable NFRs, errors & exceptions, traceability. Asks at the start which modules are detailed; after writing the SRS, asks which overview diagrams to create, calls the matching skills and embeds ASCII summaries + HTML links | Product Scope, Feature List, Discovery, diagrams, glossary | [_product/srs/](docs/_product/srs/) | Complete |
| 6 | [/wireframe](.claude/skills/wireframe/SKILL.md) | `/wireframe <feature>` | Wireframe per screen, following the flows split in the user flow | User flow, SRS | [{feature}/wireframes/](docs/expense-tracking/wireframes/) | Skeleton |
| 7 | [/user-story](.claude/skills/user-story/SKILL.md) | `/user-story <feature>` | User stories + acceptance criteria (Given/When/Then) | SRS, User flow, Wireframe | [{feature}/userstories/](docs/expense-tracking/userstories/) | Complete |
| 8 | [/frd](.claude/skills/frd/SKILL.md) | `/frd <feature>` | Spec per function (main flow, branches / exceptions), data fields, messages, traceability; flow / state / sequence diagrams (4c–4f) | SRS, User Story, User flow, ERD | [{feature}/frd/](docs/expense-tracking/frd/) | Complete |
| 9 | [/test-cases](.claude/skills/test-cases/SKILL.md) | `/test-cases <feature>` | Test cases + FR → US → TC traceability matrix | FRD, acceptance criteria, BR, MSG | [{feature}/test/testcases/](docs/expense-tracking/test/testcases/) | Complete |

- Type the command in Claude Code (VS Code). The AI drafts each round, the BA replies "agree" or corrects it; the AI asks for approval before writing files, and every document is written in Vietnamese + English.
- Click a skill name to read its full spec (`SKILL.md`): steps, rules, document template.
- `{feature}` is each feature's folder; links in the table point to the Expense Tracking folder as an example.
- **Skeleton**: inputs, outputs and identifier codes defined; core content in progress.

## 2. Folder structure

### 2.1 Overview

```
Personal-Finance-Assistant/
├── README, CLAUDE, CHANGELOG (.md + .en.md), LICENSE   ← introduction, AI context, versions, license
├── .claude/        ← AI setup: skills, rules, hook, permissions
├── _scripts/       ← helper scripts
└── docs/           ← all BA documents (each file has a Vietnamese .md + English .en.md)
```

### 2.2 `.claude/` — AI setup

```
.claude/
├── settings.json                  ← AI permissions + hook registration
├── rules/
│   ├── working-agreement.md       ← how the AI works with the BA
│   ├── bilingual-docs.md          ← bilingual rule
│   ├── diagram-selection.md       ← which diagram → which skill
│   ├── diagram-correctness.md     ← how to write + check diagrams
│   └── change-request.md          ← changing approved documents via CR
├── hooks/
│   ├── doc-history.js             ← auto-logs document history
│   └── approved-guard.js          ← blocks edits to approved documents without a CR
└── skills/                        ← one folder per skill
    ├── feature-discovery/         ← SKILL.md + discovery-note.md (document template)
    ├── product-scope/             ← SKILL.md + product-scope-template.md
    ├── feature-list/              ← SKILL.md + feature-list-template.md
    ├── context-diagram/ usecase-diagram/ activity/ activity-swimlane/
    │   sequence/ state/ erd/ user-flow/ bpmn/ ← SKILL.md (one skill per diagram type)
    ├── srs/                       ← SKILL.md + srs-template.md
    ├── user-story/                ← SKILL.md + userstory-template.md
    ├── frd/                       ← SKILL.md + frd-template.md
    ├── test-cases/                ← SKILL.md + testcases-template.md
    └── wireframe/                 ← SKILL.md (skeleton)
```

| File / folder | Role |
|---|---|
| [CLAUDE.md](CLAUDE.md) (repo root) | Read by the AI every session: product, workflow, locations, naming conventions |
| [settings.json](.claude/settings.json) | The AI may only edit freely inside `docs/`; registers the history hook |
| [working-agreement.md](.claude/rules/working-agreement.md) | BA decides – AI proposes; ask before writing; no fabrication; catch contradictions; identifier code table |
| [bilingual-docs.md](.claude/rules/bilingual-docs.md) | Every document in Vietnamese + English, same structure |
| [diagram-selection.md](.claude/rules/diagram-selection.md) · [diagram-correctness.md](.claude/rules/diagram-correctness.md) | Which diagram type and skill; how to write Mermaid / PlantUML without errors, 4-level checks |
| [doc-history.js](.claude/hooks/doc-history.js) | Each AI create/edit of a document in `docs/` → automatically logs 1 row in the history (both languages) |
| [change-request.md](.claude/rules/change-request.md) · [approved-guard.js](.claude/hooks/approved-guard.js) | `approved` documents change only through a Change Request (`docs/cr/`); the hook blocks direct edits |
| [skills/](.claude/skills/) | `SKILL.md` = the steps the AI follows; template file = shape of the output document |

### 2.3 `docs/` — BA documents

```
docs/
├── _shared/                       ← shared: glossary, history
│   ├── glossary.md                ← VI ↔ EN terms, identifier codes
│   └── history.md                 ← per-document history (written by hook)
├── _product/                      ← product level
│   ├── project-profile.md         ← context, users, competitors, open-question tracker
│   ├── product-scope.md           ← modules, end-to-end flow
│   ├── feature-list.md            ← function tree, F codes, documentation progress
│   ├── diagrams/                  ← context + module flow, use case (.md + .html)
│   └── srs/                       ← shared product SRS
├── {feature}/                     ← expense-tracking, ai-categorization, finance-analytics, ai-chatbot
│   ├── discovery/                 ← {feature}-discovery.md
│   ├── diagrams/                  ← flows, states, userflow (.md + .html)
│   ├── wireframes/
│   ├── userstories/
│   ├── frd/
│   └── test/testcases/
├── cr/                            ← Change Requests (CR-YYYYMMDD-NNN.md) + CR process
└── meetings/                      ← meeting notes
```

| Folder | Contains | Written by skill |
|---|---|---|
| [_shared/](docs/_shared/) | Shared glossary (read before running a skill) and document history | Glossary: updated when new terms appear; history: written by hook |
| [_product/](docs/_product/) | Product-level documents covering all 4 modules: project-profile, product-scope, feature-list, diagrams, SRS | `/feature-discovery`, `/product-scope` (update project-profile), `/feature-list`, `/diagram-context`, `/diagram-usecase`, `/diagram-bpmn`, `/diagram-erd`, `/srs` |
| `{feature}/` (e.g. [expense-tracking/](docs/expense-tracking/)) | Detailed documents for one feature, one subfolder per step | `/feature-discovery`, diagram skills (4c–4h), `/wireframe`, `/user-story`, `/frd`, `/test-cases` |
| [cr/](docs/cr/) | Change requests after documents are baselined | Written by hand following [cr/README.en.md](docs/cr/README.en.md) |
| [meetings/](docs/meetings/) | Meeting notes | Written by hand |

### 2.4 Root files & `_scripts/`

| File | Role |
|---|---|
| [CHANGELOG.en.md](CHANGELOG.en.md) | Version milestones of the document set (by hand, with git tag `docs-vX.Y.Z`) |
| [LICENSE](LICENSE) · [summary](LICENSE.en.md) | CC BY-NC 4.0 license |
| [check-before-push.sh](_scripts/check-before-push.sh) | Pre-push scan: no third-party copyrighted content or personal email leaks |
| [render-diagrams.js](_scripts/render-diagrams.js) | Checks Mermaid / PlantUML / BPMN diagrams in a `.md` file and generates an `.html` file to view in a browser: `node _scripts/render-diagrams.js <file.md \| folder>` |
| [render-testcases.js](_scripts/render-testcases.js) | Checks test cases (duplicate codes, step count, messages matching the SRS) and generates an `.html` page for BA review: `node _scripts/render-testcases.js <testcases folder>` |

## 3. Controlling AI output quality

- **Ask before writing** — the AI describes what it will create/edit; it writes only after I approve.
- **No fabrication** — missing information → open question `Q-xx`; assumptions labelled as such; research must cite sources.
- **Catch contradictions** — new information conflicting with a decision → the AI stops, asks, logs `DEC-xx`.
- **Traceability** — `BR / MSG / Q / DEC` codes stay unchanged across all documents; answered questions are marked resolved, never deleted.
- **Limited permissions** — the AI may only edit freely inside `docs/`.
- **Self-check before asking for approval** — every flow has numbered steps, every limit has a number, every message is exact wording.
- **Automatic history + Git** — every change can be reviewed / reverted.

## 4. Tools & license

**Tools:** Claude Code (VS Code extension) · Git + GitHub Desktop · Markdown · Mermaid + PlantUML + BPMN (diagrams, viewed as HTML).

**Reusable starter kit:** this repo's skills, rules and hooks are packaged as the template repo [ba-ai-workspace-starter](https://github.com/nguyenthailananh/ba-ai-workspace-starter) for use in other projects.

**License:** [CC BY-NC 4.0](LICENSE.en.md) — © 2026 nguyenthailananh. Reuse and adaptation are allowed with **attribution** (nguyenthailananh) and for **non-commercial purposes only**.
