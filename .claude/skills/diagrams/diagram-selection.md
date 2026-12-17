# Chọn loại sơ đồ — đọc trước khi vẽ bất kỳ hình nào

Nguyên tắc: **sơ đồ để người đọc hiểu nhanh hơn chữ**. Không vẽ cho đủ bộ. Nếu một danh sách bước đánh số đã đủ rõ thì không vẽ.

## 1. Bảng chọn nhanh

Trả lời theo thứ tự, dừng ở câu "có" đầu tiên:

| # | Câu hỏi về nội dung cần thể hiện | Loại sơ đồ | Công cụ | Mã loại (dùng trong tên file) |
|---|---|---|---|---|
| 1 | Cần cho thấy **sản phẩm nằm giữa ai / hệ thống ngoài nào**, trao đổi gì với nhau? | Context | Mermaid `flowchart LR` | `context` |
| 2 | Cần cho thấy **ai làm được việc gì** với hệ thống (phạm vi theo vai trò)? | Use case | PlantUML | `usecase` |
| 3 | Cần cho thấy **các module nối với nhau** thế nào (luồng tổng cấp sản phẩm)? | Luồng module | Mermaid `flowchart LR` | `module-flow` |
| 4 | Một **đối tượng có từ 3 trạng thái trở lên** và có quy tắc chuyển trạng thái? | State | Mermaid `stateDiagram-v2` | `state` |
| 5 | Quan trọng là **thứ tự trao đổi theo thời gian** giữa app và dịch vụ ngoài (chờ, hết giờ, trả lời lỗi)? | Sequence | Mermaid `sequenceDiagram` | `sequence` |
| 6 | Quy trình có **từ 3 vai trò trở lên**, hoặc bước **chuyển qua lại** giữa các vai trò nhiều lần? | Activity swimlane | PlantUML activity | `swimlane` |
| 7 | Quy trình **1–2 vai trò**, có rẽ nhánh / lặp lại? | Activity | Mermaid `flowchart TD` | `flow` |
| 8 | Cần cho thấy **màn hình nào dẫn sang màn hình nào**? | Screen flow | Mermaid `flowchart LR` | `screen-flow` |
| 9 | Cần cho thấy **cây phân cấp** (module → nhóm → chức năng)? | Mindmap | Mermaid `mindmap` | `mindmap` |
| 10 | Cần cho thấy **các nhóm thông tin được lưu và liên quan nhau** (1 – nhiều)? | Data model nghiệp vụ | Mermaid `erDiagram` | `data-model` |

Không dùng trong dự án này: **BPMN** (không có quy trình duyệt nhiều phòng ban, không cần đưa vào công cụ BPM) → dùng swimlane PlantUML thay thế.

## 2. Khi nào KHÔNG vẽ

| Loại | Không vẽ khi | Thay bằng |
|---|---|---|
| Activity / swimlane | Luồng thẳng, không rẽ nhánh, ≤ 5 bước | Danh sách bước đánh số |
| State | Chỉ có 2 trạng thái (bật / tắt) | 1 dòng mô tả hoặc bảng |
| Sequence | Chỉ 1 vai trò, không gọi dịch vụ ngoài | Activity |
| Use case | 1 vai trò + 1–2 việc | 1 câu mô tả |
| Data model | Chỉ 1 nhóm thông tin | Bảng trường dữ liệu |
| Swimlane | Chỉ 1–2 vai trò, ít chuyển qua lại | Activity Mermaid (nhẹ, GitHub hiển thị được) |

## 3. Vì sao chọn công cụ này

| Công cụ | Ưu | Nhược | Dùng cho |
|---|---|---|---|
| Mermaid | GitHub / VS Code hiển thị ngay trong file `.md`; viết nhanh | Swimlane (subgraph) dễ lệch hàng khi nhiều vai trò | Context, module, activity 1–2 vai, sequence, state, screen flow, mindmap, data model |
| PlantUML | Swimlane thẳng cột thật; ký hiệu use case chuẩn UML | GitHub không hiển thị; cần server để vẽ ra ảnh | Use case, swimlane ≥ 3 vai trò |

Mọi sơ đồ đều xem được bằng file HTML sinh từ `_scripts/render-diagrams.js` (Mermaid vẽ trong trình duyệt; PlantUML lấy ảnh từ server plantuml.com — nội dung sơ đồ được gửi ra ngoài, chấp nhận được vì repo public).

## 4. Vai trò thường gặp trong sản phẩm này

Dùng thống nhất tên lane / participant (VI → EN theo glossary):

| VI | EN | Ghi chú |
|---|---|---|
| Người dùng | User | |
| App | App | Phần chạy trên điện thoại + phía máy chủ của sản phẩm, gộp làm một khi mô tả nghiệp vụ |
| Dịch vụ AI | AI service | Dịch vụ ngoài phân loại / trò chuyện |
| Hệ thống (lịch tự động) | System (scheduler) | Việc tự chạy theo giờ, vd ghi giao dịch định kỳ |

Chỉ tách "App" thành nhiều phần khi BA yêu cầu — tài liệu BA mô tả nghiệp vụ, không mô tả kiến trúc.

## 5. Gợi ý bộ sơ đồ theo cấp

| Cấp | Bộ sơ đồ thường cần |
|---|---|
| Sản phẩm (`docs/_product/diagrams/`) | Context · Use case · Luồng module |
| Feature có dịch vụ AI | Activity hoặc swimlane cho luồng chính · Sequence cho lần gọi dịch vụ AI · State nếu có đối tượng ≥ 3 trạng thái |
| Feature thuần nhập liệu | Activity cho luồng có rẽ nhánh · State nếu có |
| Wireframe | Screen flow |
