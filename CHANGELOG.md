# Changelog — Phiên bản bộ tài liệu

> 🇻🇳 Tiếng Việt · [🇬🇧 English](CHANGELOG.en.md)

> Ghi các **mốc phiên bản** (theo [Semantic Versioning](https://semver.org)). Lịch sử từng tài liệu: `docs/_shared/history.md`. Mỗi mốc có git tag `docs-vX.Y.Z`.

| Loại | Khi nào |
|---|---|
| MAJOR | Đổi scope lớn, baseline mới sau CR lớn |
| MINOR | Hoàn thành 1 bước workflow hoặc đổi quy trình AI |
| PATCH | Sửa nhỏ, chỉnh câu chữ |

## [Unreleased]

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

### Removed
- Skill `brainstorm`, 8 rule, 2 template và hook `auto-changelog` của BA-Kit.

## [0.1.0] — 2026-12-13

### Added
- Khởi tạo workspace: cấu trúc `docs/` cho 4 feature.
- Dùng thử skill `brainstorm` từ AI4BA BA-Kit (bản thương mại) kèm hook ghi log.
