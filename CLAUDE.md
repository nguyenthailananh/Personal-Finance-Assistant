# Personal Finance Assistant — BA Workspace

> 🇻🇳 Tiếng Việt · [🇬🇧 English](CLAUDE.en.md) — Claude Code chỉ tự nạp file này (bản VI); bản EN để người đọc.

Workspace tài liệu BA (không phải code). AI trao đổi bằng **tiếng Việt**. Người dùng là IT BA — dùng ngôn ngữ nghiệp vụ, không hỏi chi tiết kỹ thuật.

**Luôn tuân theo:** `.claude/rules/working-agreement.md` (cách làm việc) và `.claude/rules/bilingual-docs.md` (song ngữ).

## Sản phẩm

App mobile trợ lý tài chính cá nhân, 4 feature (slug = tên thư mục trong `docs/`):
`expense-tracking`, `ai-categorization`, `finance-analytics`, `ai-chatbot`.

## Workflow

Discovery → Product Scope → SRS → User Story → Wireframe → FRD → Test case → CR → Lịch sử / Phiên bản.
Mỗi bước đọc output bước trước làm nguồn; mã `BR / MSG / Q / DEC` giữ nguyên xuyên suốt để truy vết.

## Nơi lưu

| Loại | Path |
|---|---|
| Bối cảnh dự án, đối thủ | `docs/_shared/project-profile.md` |
| Thuật ngữ VI ↔ EN | `docs/_shared/glossary.md` |
| Lịch sử tài liệu (hook ghi, không sửa tay) | `docs/_shared/history.md` |
| Phạm vi sản phẩm, luồng tổng | `docs/_product/product-scope.md` |
| Discovery Note | `docs/{feature}/discovery/{feature}-discovery.md` |
| SRS (một bản chung cho cả 4 module) | `docs/_product/srs/` |
| User story | `docs/{feature}/userstories/` |
| Wireframe | `docs/{feature}/wireframes/` |
| FRD | `docs/{feature}/frd/` |
| Test case | `docs/{feature}/test/testcases/` |
| Change Request | `docs/cr/CR-YYYYMMDD-NNN.md` |
| Biên bản họp | `docs/meetings/` |
| Phiên bản bộ tài liệu | `CHANGELOG.md` + git tag `docs-vX.Y.Z` |

Đặt tên: kebab-case ASCII; file cố định của feature có prefix `{feature}-`.
Frontmatter mọi tài liệu: `type`, `feature`, `status` (`draft → in-review → approved`), `updated`, `sources`.

## Skill

| Lệnh | Mục đích | File |
|---|---|---|
| `/feature-discovery` | Làm rõ feature mới → Discovery Note song ngữ | `.claude/skills/feature-discovery/` |

## Lịch sử & phiên bản

- Hook `.claude/hooks/doc-history.js` tự ghi 1 dòng vào `docs/_shared/history.md` + `.en.md` sau mỗi lần AI tạo/sửa file `docs/**/*.md` (bỏ qua `*.en.md`). Ghi chú qua biến `DOC_NOTE` / `DOC_NOTE_EN`.
- Mốc phiên bản ghi tay vào `CHANGELOG.md` + `.en.md`, gắn git tag `docs-vX.Y.Z`.

## Git (repo PUBLIC)

- Repo này là **public** — mọi file commit vào đều ai cũng xem được.
- User tự push/pull bằng GitHub Desktop. AI chỉ commit trên máy, và chạy `bash _scripts/check-before-push.sh` trước khi báo "sẵn sàng push".
- **Không bao giờ** đưa vào repo: nội dung skill/rule/template của bên thứ ba có bản quyền (vd AI4BA BA-Kit), email/thông tin cá nhân, file `.env`, token.
