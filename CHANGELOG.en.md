# Changelog — Document Set Versions

> [🇻🇳 Tiếng Việt](CHANGELOG.md) · 🇬🇧 English

> Records **version milestones** (following [Semantic Versioning](https://semver.org)). Per-document history: `docs/_shared/history.en.md`. Each milestone has a git tag `docs-vX.Y.Z`.

| Type | When |
|---|---|
| MAJOR | Major scope change, new baseline after a big CR |
| MINOR | One workflow step completed or AI process changed |
| PATCH | Small fixes, wording tweaks |

## [Unreleased]

## [1.0.0] — 2026-12-21 — Approved expense-tracking baseline

### Added
- Self-designed skill `/feature-discovery` + Discovery Note template: 6 "propose first, ask second" rounds, market benchmark round, MoSCoW, BR / MSG / Q / DEC codes, decision log.
- Rule `working-agreement`: BA decides – AI proposes, ask before writing, no fabrication, catch contradictions.
- Rule `bilingual-docs`: every document has a Vietnamese (`.md`) + English (`.en.md`) version.
- Hook `doc-history.js`: auto-writes bilingual history `docs/_shared/history.md` + `.en.md`.
- `AI-WORKFLOW.md` + `.en.md`: case study on using AI in the BA process.
- Expense Tracking Discovery Note (VI + EN): 17 rules, 18 messages, 11 decisions, 1 open question; 6 competitor apps benchmarked.
- Script `_scripts/check-before-push.sh`: checks that no copyrighted content / email leaks before pushing.
- CC BY-NC 4.0 license: `LICENSE` (official full text) + summaries `LICENSE.vi.md` / `LICENSE.en.md`.
- Product scope + end-to-end flow of the 4 modules (`docs/_product/product-scope.md`); Q-05..06.
- Rewrote `project-profile` (VI/EN): 9 sections, added Sổ Thu Chi MISA, monetization of 7 competitor apps with sources; Q-07.
- Repo made **public**; git history reset (1 clean commit) so no BA-Kit content remains in history.
- `/product-scope` skill (complete) + template; skeletons of 7 skills `/feature-list`, `/diagrams`, `/srs`, `/wireframe`, `/user-story`, `/frd`, `/test-cases`; `diagrams/` folders.
- `/feature-list` skill (complete) + template; glossary adds function code `F{m}.{nn}`.
- Feature List (VI/EN): 24 functions F1.01–F4.03, priority, dependencies, documentation progress, user journey.
- Script `_scripts/sync-to-starter.sh`: syncs skills, rules and hooks to the `ba-ai-workspace-starter` template repo.
- A separate skill per diagram type: `/diagram-context`, `/diagram-usecase`, `/diagram-bpmn`, `/diagram-erd`, `/diagram-activity`, `/diagram-swimlane`, `/diagram-sequence`, `/diagram-state`, `/diagram-userflow`; rules `diagram-selection`, `diagram-correctness`; script `render-diagrams.js` generates HTML (Mermaid 13).
- Completed skills `/srs`, `/user-story`, `/frd`, `/test-cases`; script `render-testcases.js` checks test cases and generates a review HTML.
- Change Request rule + hook `approved-guard.js` blocking edits to `approved` documents without a CR.
- Working agreement: added "Ripple check after editing" — trace related documents by trace codes.
- SRS `pfa` (F1 detailed, F2–F4 overview) + 4 product-level diagrams: context, BPMN, use case, ERD.
- Expense-tracking: user flow (9 screens, 6 flows), user stories US-01 → US-17, FRD F1.01 → F1.11 + F2.01 with flow / state / sequence diagrams, test cases TC-001 → TC-149.
- Resolved Q-20 (editing recurring cycle / mode / start date), Q-21 (empty month), Q-22 (recurring template created after 8:00), and the first occurrence of a recurring template starting in the past is the next period after today (TC-117).
- Figma MCP configuration for `/wireframe` (skill on hold).

### Changed
- README: added a link to the `ba-ai-workspace-starter` template repo.
- Skills made reusable for other projects: removed hard-coded module names in `/feature-list`; SRS file name uses the product slug `{product}-srs.md` (declared in `CLAUDE.md`).
- Moved `project-profile` from `docs/_shared/` to `docs/_product/` (product-level document); all related paths updated.
- README rewritten in 2 parts: A. Project (description, features, project documents) and B. Applying AI (workflow + how to use each skill, detailed folder structure, quality control, tools & license).
- 9-step workflow, one skill per step (Wireframe before User Story); README adds a skill details table linking each spec and output location.
- Workflow gains a **Product Scope** step after Discovery, before SRS; `/feature-discovery` suggests it.
- Merged `AI-WORKFLOW` content (goals, AI setup, quality control) into `README`; removed `AI-WORKFLOW.md` + `.en.md`.
- SRS becomes one shared product document in `docs/_product/srs/` (per-feature `srs/` folders removed).
- Replaced all skills / rules / templates / hooks taken from AI4BA BA-Kit with my own design.
- Renamed folders `brainstorms/` → `discovery/`, `ascii-wireframe/` → `wireframes/`; log `changelog.md` → `history.md`.
- **Baseline:** the SRS and all expense-tracking documents (user flow, user stories, FRD, diagrams, test cases) moved to `approved`; from this milestone, changes go through a Change Request.
- Removed the `/diagrams` skill, replaced by the separate diagram skills.

### Removed
- BA-Kit's `brainstorm` skill, 8 rules, 2 templates and `auto-changelog` hook.

### Still open
- 7 test cases not ready: TC-019, TC-030, TC-061, TC-062, TC-063, TC-078, TC-086.
- Q-01 (login), Q-23 (test environment).

## [0.1.0] — 2026-12-13

### Added
- Workspace initialized: `docs/` structure for 4 features.
- Trialled the `brainstorm` skill from AI4BA BA-Kit (commercial) with a logging hook.
