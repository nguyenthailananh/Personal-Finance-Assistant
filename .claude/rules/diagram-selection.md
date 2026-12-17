---
paths:
  - ".claude/skills/context-diagram/**"
  - ".claude/skills/usecase-diagram/**"
  - ".claude/skills/activity/**"
  - ".claude/skills/activity-swimlane/**"
  - ".claude/skills/sequence/**"
  - ".claude/skills/state/**"
  - ".claude/skills/erd/**"
  - ".claude/skills/user-flow/**"
  - "docs/**/diagrams/*.md"
---

# Diagram Selection — chọn loại sơ đồ và skill vẽ

Áp dụng ở bước Diagrams của workflow, khi chạy `/srs`, `/wireframe`, `/frd`, hoặc khi BA hỏi "vẽ sơ đồ cho X". Mỗi loại sơ đồ có **một skill riêng**; file này chỉ giúp chọn đúng skill. Cách viết và cách kiểm tra: `diagram-correctness.md`.

Nguyên tắc: **sơ đồ để người đọc hiểu nhanh hơn chữ**. Không vẽ cho đủ bộ.

## 1. Bảng chọn

Trả lời theo thứ tự, dừng ở câu "có" đầu tiên:

| # | Nội dung cần thể hiện | Loại sơ đồ | Skill | Công cụ | File đầu ra (cố định, mỗi sơ đồ 1 mục) |
|---|---|---|---|---|---|
| 1 | Sản phẩm nằm giữa ai / hệ thống ngoài nào; các module nối nhau thế nào | Context + luồng module | `/context-diagram` | Mermaid `flowchart LR` | `docs/_product/diagrams/{product}-context.md` |
| 2 | Ai làm được việc gì với hệ thống | Use case | `/usecase-diagram` | PlantUML | `docs/_product/diagrams/{product}-usecase.md` |
| 3 | Một đối tượng có ≥ 3 trạng thái và quy tắc chuyển trạng thái | State | `/state` | Mermaid `stateDiagram-v2` | `docs/{feature}/diagrams/{feature}-states.md` |
| 4 | Thứ tự trao đổi theo thời gian giữa app và dịch vụ ngoài (chờ, hết giờ, lỗi) | Sequence | `/sequence` | Mermaid `sequenceDiagram` | `docs/{feature}/diagrams/{feature}-flows.md` |
| 5 | Quy trình ≥ 3 vai trò, hoặc chuyển qua lại giữa các vai trò nhiều lần | Activity swimlane | `/activity-swimlane` | PlantUML activity | `docs/{feature}/diagrams/{feature}-flows.md` |
| 6 | Quy trình 1–2 vai trò, có rẽ nhánh / lặp | Activity | `/activity` | Mermaid `flowchart TD` | `docs/{feature}/diagrams/{feature}-flows.md` |
| 7 | Các nhóm thông tin được lưu và liên quan nhau (1 – nhiều) | Data model nghiệp vụ | `/erd` | Mermaid `erDiagram` | `docs/{feature}/diagrams/{feature}-erd.md` |
| 8 | Màn hình nào dẫn sang màn hình nào, chia flow cho wireframe | User flow | `/user-flow` | Mermaid `flowchart TD` | `docs/{feature}/diagrams/{feature}-userflow.md` |

Không dùng trong dự án này: **BPMN** (không có quy trình duyệt nhiều phòng ban, không cần đưa vào công cụ BPM) → dùng `/activity-swimlane`.

## 2. Khi nào KHÔNG vẽ

| Loại | Không vẽ khi | Thay bằng |
|---|---|---|
| Activity / swimlane | Luồng thẳng, không rẽ nhánh, ≤ 5 bước | Danh sách bước đánh số |
| Swimlane | Chỉ 1–2 vai trò, ít chuyển qua lại | `/activity` (nhẹ, GitHub hiển thị được) |
| State | Chỉ 2 trạng thái | 1 dòng mô tả hoặc bảng |
| Sequence | Chỉ 1 vai trò, không gọi dịch vụ ngoài | `/activity` |
| Use case | 1 vai trò + 1–2 việc | 1 câu mô tả |
| ERD | Chỉ 1 nhóm thông tin | Bảng trường dữ liệu |

## 3. Giai đoạn nào vẽ gì

| Giai đoạn | Cách vẽ | Lý do |
|---|---|---|
| `/feature-discovery`, `/product-scope`, `/feature-list` | **ASCII** trong tài liệu, BA sửa tối đa 3 lần ngay trong chat | Luồng còn đổi nhiều; ASCII sửa nhanh, đọc được ngay trong chat |
| Bước Diagrams | BA gọi lẻ từng skill theo bộ sơ đồ ở mục 5; khi `/srs` hoàn thiện, tầng sơ đồ của `/srs` gọi **chuỗi**: ghi bản đầu → kiểm tra bằng script → BA xem HTML | Nội dung đã chốt ở các bước trước, chỉ cần chuyển thành sơ đồ chuẩn |
| `/wireframe` | Cần `{feature}-userflow.md` từ `/user-flow` trước | Biết flow gồm màn nào mới vẽ wireframe đúng phạm vi |
| `/frd` | Gọi lẻ `/activity`, `/sequence`, `/state` khi một chức năng cần hình riêng | |
| Sửa một sơ đồ đã có | Gọi **lẻ** skill của loại đó | Sửa tài liệu nguồn không tự vẽ lại sơ đồ |

## 4. Mức trừu tượng — không trộn

- Use case (bản chữ trong SRS / FRD) mô tả nghiệp vụ, **không** chứa sequence / state. Sơ đồ nằm ở file `flows` / `states` riêng và ghi ngược "Liên quan: F…, FR…".
- Ngoại lệ duy nhất: activity được nhúng vào mô tả chức năng khi quy trình có ≥ 3 điểm rẽ nhánh.

## 5. Bộ sơ đồ thường cần

| Phạm vi | Bộ sơ đồ |
|---|---|
| Cả sản phẩm | `/context-diagram` · `/usecase-diagram` |
| Feature có dịch vụ AI (ai-categorization, ai-chatbot) | `/activity` hoặc `/activity-swimlane` cho luồng chính · `/sequence` cho lần gọi dịch vụ AI · `/state` nếu có |
| Feature nhập liệu (expense-tracking) | `/activity` cho luồng có rẽ nhánh · `/state` (vd giao dịch định kỳ) · `/erd` |
| Feature báo cáo (finance-analytics) | `/activity` nếu có rẽ nhánh; thường không cần state |
| Trước wireframe của mọi feature | `/user-flow` |

## 6. Vai trò dùng thống nhất (lane / participant)

| VI | EN | Ghi chú |
|---|---|---|
| Người dùng | User | |
| App | App | Phần trên điện thoại + phía máy chủ của sản phẩm, gộp làm một khi mô tả nghiệp vụ |
| Dịch vụ AI | AI service | Dịch vụ ngoài phân loại / trò chuyện |
| Hệ thống (lịch tự động) | System (scheduler) | Việc tự chạy theo giờ, vd ghi giao dịch định kỳ |

Chỉ tách "App" thành nhiều phần khi BA yêu cầu — tài liệu BA mô tả nghiệp vụ, không mô tả kiến trúc.

## Tóm tắt 1 dòng

> Bối cảnh → `/context-diagram` · Ai làm gì → `/usecase-diagram` · Trạng thái → `/state` · Theo thời gian → `/sequence` · Nhiều vai trò → `/activity-swimlane` · 1–2 vai trò → `/activity` · Dữ liệu → `/erd` · Màn hình → `/user-flow`.
