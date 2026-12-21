# Changelog — Phiên bản bộ tài liệu

> 🇻🇳 Tiếng Việt · [🇬🇧 English](CHANGELOG.en.md)

> Ghi các **mốc phiên bản** (theo [Semantic Versioning](https://semver.org)). Lịch sử từng tài liệu: `docs/_shared/history.md`. Mỗi mốc có git tag `docs-vX.Y.Z`.

| Loại | Khi nào |
|---|---|
| MAJOR | Đổi scope lớn, baseline mới sau CR lớn |
| MINOR | Hoàn thành 1 bước workflow hoặc đổi quy trình AI |
| PATCH | Sửa nhỏ, chỉnh câu chữ |

## [Unreleased]

## [1.0.0] — 2026-12-21 — Baseline expense-tracking đã duyệt

### Added
- Skill tự thiết kế `/feature-discovery` + khung Discovery Note: 6 vòng "đề xuất trước, hỏi sau", vòng tham khảo thị trường, MoSCoW, mã BR / MSG / Q / DEC, nhật ký quyết định.
- Rule `working-agreement`: BA quyết – AI đề xuất, xin phép trước khi ghi, không bịa, bắt mâu thuẫn.
- Rule `bilingual-docs`: mọi tài liệu có bản Việt (`.md`) + Anh (`.en.md`).
- Hook `doc-history.js`: tự ghi lịch sử song ngữ `docs/_shared/history.md` + `.en.md`.
- `AI-WORKFLOW.md` + `.en.md`: case study cách dùng AI trong quy trình BA.
- Discovery Note Expense Tracking (VI + EN): 17 quy tắc, 18 thông báo, 11 quyết định, 1 câu hỏi mở; tham khảo 6 app đối thủ.
- Script `_scripts/check-before-push.sh`: kiểm tra không lộ nội dung bản quyền / email trước khi push.
- Giấy phép CC BY-NC 4.0: `LICENSE` (toàn văn chính thức) + tóm tắt `LICENSE.vi.md` / `LICENSE.en.md`.
- Phạm vi sản phẩm + luồng tổng 4 module (`docs/_product/product-scope.md`); Q-05..06.
- Viết lại `project-profile` (VI/EN): 9 mục, thêm Sổ Thu Chi MISA, mô hình thu phí 7 app đối thủ có nguồn; Q-07.
- Chuyển repo sang **public**; làm mới lịch sử git (1 commit sạch) để không còn nội dung BA-Kit trong lịch sử.
- Skill `/product-scope` (hoàn thiện) + khung tài liệu; khung 7 skill `/feature-list`, `/diagrams`, `/srs`, `/wireframe`, `/user-story`, `/frd`, `/test-cases`; thư mục `diagrams/`.
- Skill `/feature-list` (hoàn thiện) + khung tài liệu; glossary thêm mã chức năng `F{m}.{nn}`.
- Feature List (VI/EN): 24 chức năng F1.01–F4.03, ưu tiên, phụ thuộc, tiến độ tài liệu, hành trình người dùng.
- Script `_scripts/sync-to-starter.sh`: đồng bộ skill, rule, hook sang repo mẫu `ba-ai-workspace-starter`.
- Skill sơ đồ riêng cho từng loại: `/diagram-context`, `/diagram-usecase`, `/diagram-bpmn`, `/diagram-erd`, `/diagram-activity`, `/diagram-swimlane`, `/diagram-sequence`, `/diagram-state`, `/diagram-userflow`; rule `diagram-selection`, `diagram-correctness`; script `render-diagrams.js` sinh HTML (Mermaid 13).
- Hoàn thiện skill `/srs`, `/user-story`, `/frd`, `/test-cases`; script `render-testcases.js` kiểm test case và sinh HTML review.
- Rule Change Request + hook `approved-guard.js` chặn sửa tài liệu `approved` khi chưa có CR.
- Working agreement: thêm "Dò lan sau khi sửa" — dò tài liệu liên quan theo mã truy vết.
- SRS `pfa` (F1 chi tiết, F2–F4 tổng quan) + 4 sơ đồ tổng: context, BPMN, use case, ERD.
- Expense-tracking: user flow (9 màn, 6 flow), user story US-01 → US-17, FRD F1.01 → F1.11 + F2.01 kèm sơ đồ luồng / trạng thái / sequence, test case TC-001 → TC-149.
- Chốt Q-20 (sửa chu kỳ / chế độ / ngày bắt đầu mẫu định kỳ), Q-21 (tháng trống), Q-22 (mẫu định kỳ tạo sau 8:00), lần đầu của mẫu định kỳ bắt đầu ở quá khứ là kỳ sau hôm nay (TC-117).
- Cấu hình MCP Figma cho `/wireframe` (skill đang tạm dừng).

### Changed
- README: thêm link sang repo mẫu `ba-ai-workspace-starter`.
- Skill dùng chung được cho dự án khác: bỏ tên module ghi cứng trong `/feature-list`; tên file SRS dùng slug sản phẩm `{product}-srs.md` (khai báo trong `CLAUDE.md`).
- Chuyển `project-profile` từ `docs/_shared/` sang `docs/_product/` (tài liệu cấp sản phẩm); cập nhật mọi đường dẫn liên quan.
- Viết lại README theo 2 phần: A. Dự án (mô tả, tính năng, tài liệu dự án) và B. Ứng dụng AI (quy trình + cách dùng từng skill, cấu trúc thư mục chi tiết, kiểm soát chất lượng, công cụ & giấy phép).
- Quy trình 9 bước, mỗi bước một skill (Wireframe trước User Story); README thêm bảng chi tiết skill có link mô tả và nơi lưu đầu ra.
- Quy trình thêm bước **Product Scope** sau Discovery, trước SRS; skill `/feature-discovery` gợi ý bước này.
- Gộp nội dung `AI-WORKFLOW` (mục tiêu, cấu hình AI, kiểm soát chất lượng) vào `README`; xoá file `AI-WORKFLOW.md` + `.en.md`.
- SRS chuyển thành một bản chung cho cả sản phẩm tại `docs/_product/srs/` (bỏ `srs/` trong từng feature).
- Thay toàn bộ skill / rule / template / hook lấy từ AI4BA BA-Kit bằng thiết kế riêng.
- Đổi thư mục `brainstorms/` → `discovery/`, `ascii-wireframe/` → `wireframes/`; log `changelog.md` → `history.md`.
- **Baseline:** SRS và toàn bộ tài liệu expense-tracking (user flow, user story, FRD, sơ đồ, test case) chuyển `approved`; từ mốc này sửa phải qua Change Request.
- Bỏ skill `/diagrams`, thay bằng các skill sơ đồ riêng.

### Removed
- Skill `brainstorm`, 8 rule, 2 template và hook `auto-changelog` của BA-Kit.

### Còn mở
- 7 TC chưa sẵn sàng: TC-019, TC-030, TC-061, TC-062, TC-063, TC-078, TC-086.
- Q-01 (đăng nhập), Q-23 (môi trường test).

## [0.1.0] — 2026-12-13

### Added
- Khởi tạo workspace: cấu trúc `docs/` cho 4 feature.
- Dùng thử skill `brainstorm` từ AI4BA BA-Kit (bản thương mại) kèm hook ghi log.
