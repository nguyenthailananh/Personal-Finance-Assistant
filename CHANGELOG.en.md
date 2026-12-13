# Changelog — Document Set Versions

> [🇻🇳 Tiếng Việt](CHANGELOG.md) · 🇬🇧 English

> Records **version milestones** (following [Semantic Versioning](https://semver.org)). Per-document history: `docs/_shared/history.en.md`. Each milestone has a git tag `docs-vX.Y.Z`.

| Type | When |
|---|---|
| MAJOR | Major scope change, new baseline after a big CR |
| MINOR | One workflow step completed or AI process changed |
| PATCH | Small fixes, wording tweaks |

## [Unreleased]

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

### Removed
- BA-Kit's `brainstorm` skill, 8 rules, 2 templates and `auto-changelog` hook.

## [0.1.0] — 2026-12-13

### Added
- Workspace initialized: `docs/` structure for 4 features.
- Trialled the `brainstorm` skill from AI4BA BA-Kit (commercial) with a logging hook.
