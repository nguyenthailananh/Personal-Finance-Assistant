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
 History / Versions
```

`[overview diagrams]` = 4a use case, 4b BPMN, 4c ERD — the product-level diagrams the SRS needs (IEEE 29148), run on their own or called by `/srs` (the BA picks which diagrams to draw). `4g` user flow is drawn after the SRS, before wireframes. `[flow diagrams]` = 4d–4f, drawn per function while writing the FRD. Chosen via [diagram-selection.md](.claude/rules/diagram-selection.md).

Each step is a skill; each skill reads the outputs of earlier steps as its source. `BR / MSG / Q / DEC / F / FR / SCR / US / TC` codes stay unchanged throughout for traceability.

| # | Skill (spec) | Usage | What it does | Inputs | Output saved in | Status |
|---|---|---|---|---|---|---|
| 1 | [/feature-discovery](.claude/skills/feature-discovery/SKILL.md) | `/feature-discovery <feature or idea>` | Digs into a module's idea before writing requirements: who uses it, what problem, how competitors do it, which rules, what is still unclear. The AI proposes first, the BA corrects over 6 rounds | Idea, project-profile, glossary | [{feature}/discovery/](docs/expense-tracking/discovery/) | Complete |
| 2 | [/product-scope](.claude/skills/product-scope/SKILL.md) | `/product-scope` | Looks at the whole product: how many modules, what each does / does not do, how modules connect | Discovery Notes, project-profile | [_product/product-scope.md](docs/_product/product-scope.en.md) | Complete |
| 3 | [/feature-list](.claude/skills/feature-list/SKILL.md) | `/feature-list` | Splits each module into coded functions (F1.01…), ranks them Must / Should / Could, records dependencies, tracks which documents each function has | Product Scope, MoSCoW in Discovery | [_product/feature-list.md](docs/_product/feature-list.en.md) | Complete |
| 4a | [/diagram-usecase](.claude/skills/diagram-usecase/SKILL.md) | `/diagram-usecase` | Who can do what with the product | Product Scope, Feature List, Discovery flows | [_product/diagrams/](docs/_product/diagrams/) | Complete |
| 4b | [/diagram-bpmn](.claude/skills/diagram-bpmn/SKILL.md) | `/diagram-bpmn` | Business process in BPMN 2.0: lanes per role, each external service its own pool linked by message flows, steps, decision points; downloadable .bpmn file opens in Camunda / Bizagi | Product Scope, project-profile, Discovery flows | [_product/diagrams/](docs/_product/diagrams/) | Complete |
| 4c | [/diagram-erd](.claude/skills/diagram-erd/SKILL.md) | `/diagram-erd` | Which groups of information the product stores and how they relate (one user has many transactions…) — one shared diagram | SRS Data requirements section, all Discovery Notes, Product Scope | [_product/diagrams/](docs/_product/diagrams/) | Complete |
| 4d | [/diagram-activity](.claude/skills/diagram-activity/SKILL.md) | `/diagram-activity <feature>` | Flow of one function with branches, UML notation (● start, ◉ end, diamonds for decision / merge); who does each step is in the table | Product Scope, Feature List, Discovery flows | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Complete |
| 4e | [/diagram-sequence](.claude/skills/diagram-sequence/SKILL.md) | `/diagram-sequence <feature>` | Exchanges over time between the app and an external service: what is sent, how long to wait, what happens on timeout / error | Product Scope, Feature List, Discovery flows | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Complete |
| 4f | [/diagram-state](.claude/skills/diagram-state/SKILL.md) | `/diagram-state <feature>` | An object's states and which transitions are allowed / forbidden (e.g. a recurring occurrence: Awaiting confirmation → Recorded / Skipped / Cancelled) | Product Scope, Feature List, Discovery flows | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Complete |
| 4g | [/diagram-userflow](.claude/skills/diagram-userflow/SKILL.md) | `/diagram-userflow <feature>` | A module's screens and how users move between them, including on errors; pre-split into flows for wireframing; start in green, end in red, numbered steps | Product Scope, Feature List, Discovery flows | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Complete |
| 5 | [/srs](.claude/skills/srs/SKILL.md) | `/srs [module]` | Requirements spec for the whole product: what the system must do (FR), how well (NFR), rules, errors, messages. Asks first which module to detail; when done, asks which product-level diagrams to draw | Product Scope, Feature List, Discovery, diagrams, glossary | [_product/srs/](docs/_product/srs/) | Complete |
| 6 | [/wireframe](.claude/skills/wireframe/SKILL.md) | `/wireframe <feature> [flow number]` | Draws each screen's layout following the user flow's flows — numbered ASCII sketch, element table (fields, buttons, validation, navigation, MSG errors), screen states; also draws on Figma when connected. `/preview` and `/export` show each screen's Figma frame image (drawn from the ASCII when there is none) | User flow, SRS | [{feature}/wireframes/](docs/expense-tracking/wireframes/) | Complete |
| 7 | [/user-story](.claude/skills/user-story/SKILL.md) | `/user-story <feature>` | Requirements from the user's view: "As a user, I want… so that…", with acceptance criteria Given / When / Then — the conditions for "done right" | SRS, User flow, Wireframe | [{feature}/userstories/](docs/expense-tracking/userstories/) | Complete |
| 8 | [/frd](.claude/skills/frd/SKILL.md) | `/frd <feature>` | Specifies each function in detail: what the user taps, what the app does step by step, where each error branches, data fields, messages; when done, asks which flow diagrams to draw (4d–4f) | SRS, User Story, User flow, ERD | [{feature}/frd/](docs/expense-tracking/frd/) | Complete |
| 9 | [/test-cases](.claude/skills/test-cases/SKILL.md) | `/test-cases <feature>` | Turns the FRD + user stories into test scripts for QA: what to do, with which data, what counts as a pass; covers main flow, errors, boundary values, states. Gaps are marked "Need BA input", never invented. Comes with a review HTML page | FRD, acceptance criteria, BR, MSG | [{feature}/test/testcases/](docs/expense-tracking/test/testcases/) | Complete |
| 10 | [/preview](.claude/skills/preview/SKILL.md) | `/preview` · `/preview <feature>` | Gathers documents into one HTML page for easy reading: contents, each document's status, rendered diagrams (click to enlarge), FR / BR / MSG / US / TC codes clickable to jump to their definition. **`/preview`** (nothing after it) → **product-level preview** (product documents only, no feature documents) (full SRS); **`/preview <feature>`** (e.g. `/preview expense-tracking`; slug, module name or code F1–F4 all work) → **that feature only**, with its part of the SRS. Each run deletes that mode's old preview files and generates new ones. Run any time | Any existing `.md` documents | [_product/pfa-preview.html](docs/_product/pfa-preview.html) · [{feature}/{feature}-preview.html](docs/expense-tracking/expense-tracking-preview.html) | Complete |
| 11 | [/export](.claude/skills/export/SKILL.md) | `/export` · `/export <feature>` | Exports the document package as an A4 **PDF** to print / send to stakeholders: cover page (product name, scope, export date, document status), contents, the same content as the preview with real rendered diagrams, VI + EN versions. **`/export`** (nothing after it) → product level (no feature documents); **`/export <feature>`** → that feature only. Needs Edge or Chrome | Any existing `.md` documents | `docs/exports/{date}-{product}-package.pdf` · `docs/exports/{date}-{feature}-package.pdf` (not committed) | Complete |

- Type the command in Claude Code (VS Code). The AI drafts each round, the BA replies "agree" or corrects it; the AI asks for approval before writing files, and every document is written in Vietnamese + English.
- Click a skill name to read its full spec (`SKILL.md`): steps, rules, document template.
- `{feature}` is each feature's folder; links in the table point to the Expense Tracking folder as an example.
- **Skeleton**: inputs, outputs and identifier codes defined; core content in progress.

**Running in the background, not commands:**
- **Document history** — each time the AI creates / edits a document, one line is logged to `docs/_shared/history.md` automatically.
- **Versions** — when a document set is finalised, a milestone goes into `CHANGELOG.md` with a git tag `docs-vX.Y.Z` that keeps the exact finalised version.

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
│   └── diagram-correctness.md     ← how to write + check diagrams
├── hooks/
│   └── doc-history.js             ← auto-logs document history
└── skills/                        ← one folder per skill
    ├── feature-discovery/         ← SKILL.md + discovery-note.md (document template)
    ├── product-scope/             ← SKILL.md + product-scope-template.md
    ├── feature-list/              ← SKILL.md + feature-list-template.md
    ├── diagram-usecase/ diagram-bpmn/ diagram-erd/ diagram-activity/
    │   diagram-sequence/ diagram-state/ diagram-userflow/ ← SKILL.md (one skill per diagram type)
    ├── srs/                       ← SKILL.md + srs-template.md
    ├── user-story/                ← SKILL.md + userstory-template.md
    ├── frd/                       ← SKILL.md + frd-template.md
    ├── test-cases/                ← SKILL.md + testcases-template.md
    ├── preview/                   ← SKILL.md (document viewer page)
    ├── export/                    ← SKILL.md (PDF package for stakeholders)
    └── wireframe/                 ← SKILL.md, wireframe-template.md
```

| File / folder | Role |
|---|---|
| [CLAUDE.md](CLAUDE.md) (repo root) | Read by the AI every session: product, workflow, locations, naming conventions |
| [settings.json](.claude/settings.json) | The AI may only edit freely inside `docs/`; registers the history hook |
| [working-agreement.md](.claude/rules/working-agreement.md) | BA decides – AI proposes; ask before writing; no fabrication; catch contradictions; identifier code table |
| [bilingual-docs.md](.claude/rules/bilingual-docs.md) | Every document in Vietnamese + English, same structure |
| [diagram-selection.md](.claude/rules/diagram-selection.md) · [diagram-correctness.md](.claude/rules/diagram-correctness.md) | Which diagram type and skill; how to write Mermaid / PlantUML without errors, 4-level checks |
| [doc-history.js](.claude/hooks/doc-history.js) | Each AI create/edit of a document in `docs/` → automatically logs 1 row in the history (both languages) |
| [skills/](.claude/skills/) | `SKILL.md` = the steps the AI follows; template file = shape of the output document |

### 2.3 `docs/` — BA documents

```
docs/
├── _shared/                       ← shared: glossary, history
│   ├── glossary.md                ← VI ↔ EN terms, identifier codes
│   ├── screen-patterns.md         ← shared screen states for wireframes
│   └── history.md                 ← per-document history (written by hook)
├── _product/                      ← product level
│   ├── project-profile.md         ← context, users, competitors, open-question tracker
│   ├── product-scope.md           ← modules, end-to-end flow
│   ├── feature-list.md            ← function tree, F codes, documentation progress
│   ├── diagrams/                  ← usecase, bpmn, erd (.md + .html)
│   └── srs/                       ← shared product SRS
├── {feature}/                     ← expense-tracking, ai-categorization, finance-analytics, ai-chatbot
│   ├── discovery/                 ← {feature}-discovery.md
│   ├── diagrams/                  ← activity, sequence, state, userflow (.md + .html)
│   ├── wireframes/
│   ├── userstories/
│   ├── frd/
│   └── test/testcases/
└── meetings/                      ← meeting notes
```

| Folder | Contains | Written by skill |
|---|---|---|
| [_shared/](docs/_shared/) | Shared glossary (read before running a skill) and document history | Glossary: updated when new terms appear; history: written by hook |
| [_product/](docs/_product/) | Product-level documents covering all 4 modules: project-profile, product-scope, feature-list, diagrams, SRS | `/feature-discovery`, `/product-scope` (update project-profile), `/feature-list`, `/diagram-usecase`, `/diagram-bpmn`, `/diagram-erd`, `/srs` |
| `{feature}/` (e.g. [expense-tracking/](docs/expense-tracking/)) | Detailed documents for one feature, one subfolder per step | `/feature-discovery`, diagram skills (4d–4g), `/wireframe`, `/user-story`, `/frd`, `/test-cases` |
| [meetings/](docs/meetings/) | Meeting notes | Written by hand |

### 2.4 Root files & `_scripts/`

| File | Role |
|---|---|
| [CHANGELOG.en.md](CHANGELOG.en.md) | Version milestones of the document set (by hand, with git tag `docs-vX.Y.Z`) |
| [LICENSE](LICENSE) · [summary](LICENSE.en.md) | CC BY-NC 4.0 license |
| [check-before-push.sh](_scripts/check-before-push.sh) | Pre-push scan: no third-party copyrighted content or personal email leaks |
| [render-diagrams.js](_scripts/render-diagrams.js) | Checks Mermaid / PlantUML / BPMN diagrams in a `.md` file and generates an `.html` file to view in a browser: `node _scripts/render-diagrams.js <file.md \| folder>` |
| [render-testcases.js](_scripts/render-testcases.js) | Checks test cases (duplicate codes, step count, messages matching the SRS) and generates an `.html` page for BA review: `node _scripts/render-testcases.js <testcases folder>` |
| [render-preview.js](_scripts/render-preview.js) | Generates the document viewer page for `/preview`: `node _scripts/render-preview.js [feature]` |
| [render-export.js](_scripts/render-export.js) | Exports the PDF document package for `/export` (uses Edge / Chrome on the machine): `node _scripts/render-export.js [feature]` |
| [render-wireframes.js](_scripts/render-wireframes.js) | Wireframe pictures for `/preview` and `/export` (Figma image `img/scr-xx.png`, otherwise drawn from the ASCII); checks `(n)` numbers match the element table: `node _scripts/render-wireframes.js docs/{feature}/wireframes` |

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
