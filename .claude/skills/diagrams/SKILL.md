---
name: diagrams
description: Vẽ sơ đồ nghiệp vụ (context, use case, luồng module, activity, swimlane, sequence, state, screen flow, mindmap, data model) — tự chọn loại sơ đồ hợp nội dung, viết bằng Mermaid hoặc PlantUML, kiểm tra lỗi và sinh HTML để xem. Dùng `/diagrams [loại sơ đồ] [feature]`; các skill khác gọi skill này mỗi khi cần vẽ hình.
user-invocable: true
argument-hint: "[loại sơ đồ] [feature | _product]"
---

# /diagrams

Một chỗ duy nhất quyết định **vẽ sơ đồ gì, bằng công cụ nào, viết thế nào cho khỏi lỗi, xem ở đâu**. Nguyên tắc: **"Đề xuất trước, hỏi sau"** — AI chọn loại sơ đồ và vẽ nháp, BA chỉ cần sửa.

## Hai chế độ

| Chế độ | Khi nào | Kết quả |
|---|---|---|
| **Chạy riêng** | BA gõ `/diagrams …` (bước Diagrams của workflow) | File sơ đồ trong `docs/_product/diagrams/` hoặc `docs/{feature}/diagrams/` + HTML |
| **Nhúng** | Skill khác cần một hình (luồng trong Discovery Note, luồng tổng trong Product Scope, cây chức năng, screen flow…) | Khối sơ đồ chèn thẳng vào tài liệu của skill đó + HTML cạnh tài liệu |

Hai chế độ dùng chung: bảng chọn (`diagram-selection.md`), quy tắc viết, cách xem nháp, cách kiểm tra.

## Vị trí trong quy trình

`/feature-list` → **`/diagrams`** → `/srs` → … (và được gọi nhúng từ `/feature-discovery`, `/product-scope`, `/feature-list`, `/srs`, `/wireframe`, `/frd`)

## Đầu vào

| Nguồn | Dùng để |
|---|---|
| `docs/_product/product-scope.md` | Module, luồng tổng, dịch vụ ngoài |
| `docs/_product/feature-list.md` | Mã chức năng `F` gắn vào sơ đồ |
| `docs/*/discovery/*-discovery.md` | Luồng (bước đánh số), BR, MSG, trạng thái, dịch vụ ngoài |
| `docs/_shared/glossary.md` | Tên vai trò / thuật ngữ VI ↔ EN cho nhãn |
| `docs/**/diagrams/*.md` (nếu đã có) | Chế độ cập nhật |
| `diagram-selection.md` (thư mục skill này) | Chọn loại sơ đồ + công cụ |

## Đầu ra

- **Chạy riêng:** `docs/_product/diagrams/{product}-{loại}.md` hoặc `docs/{feature}/diagrams/{feature}-{chủ đề}-{loại}.md` (vd `expense-tracking-add-transaction-flow.md`), theo `diagram-template.md`; kèm `.en.md`, `.html`, `.en.html`.
- **Nhúng:** khối ```` ```mermaid ```` / ```` ```plantuml ```` trong tài liệu của skill gọi; kèm `.html` + `.en.html` cạnh tài liệu đó.
- HTML sinh bằng `node _scripts/render-diagrams.js <file.md>` — **không viết HTML tay**.

## Mã định danh sinh ra

— (dùng lại `F`, `BR`, `MSG`, `DEC`, `Q`; ghi mã ngay trên nhãn bước / nhánh khi có)

## Trước khi bắt đầu

1. Đọc `CLAUDE.md`, `.claude/rules/working-agreement.md`, `.claude/rules/bilingual-docs.md`, `diagram-selection.md`.
2. Đọc các nguồn ở bảng Đầu vào. Chưa có Discovery Note cho feature cần vẽ → dừng, gợi ý `/feature-discovery` trước.
3. Chế độ chạy riêng: xác định **Tạo mới** hay **Cập nhật** (đã có file sơ đồ → so với nguồn, liệt kê điểm lệch, chỉ vẽ lại sơ đồ có thay đổi).

## Các bước — chạy riêng

Mỗi vòng là **1 tin nhắn**, mở đầu bằng **"Đã chốt: … · Cần bạn quyết: …"**.

| Vòng | Chủ đề | AI chuẩn bị sẵn |
|---|---|---|
| 1 | **Danh mục sơ đồ** | Bảng: sơ đồ đề xuất · loại · công cụ · lý do chọn (trích câu hỏi ở `diagram-selection.md` mục 1) · nguồn. Kèm danh sách luồng **không** vẽ và lý do (mục 2). BA thêm / bớt |
| 2…n | **Từng sơ đồ** | Vẽ nháp → xem nháp (mục dưới) → BA sửa → vẽ lại, tối đa 3 lần; quá 3 lần ghi chỗ vướng thành `Q-xx` |
| cuối | **Tổng hợp & ghi file** | Theo mục "Ghi file" |

## Các bước — nhúng (skill khác gọi)

1. Skill gọi nói rõ: cần thể hiện gì, nguồn, tài liệu đích, mục đích.
2. Chọn loại theo `diagram-selection.md`; nói 1 dòng cho BA: "Vẽ bằng {loại} ({công cụ}) vì {lý do}". Thuộc trường hợp "không vẽ" → đề xuất danh sách bước thay vì hình.
3. Vẽ nháp + xem nháp như chế độ chạy riêng (tối đa 3 lần).
4. Khi skill gọi ghi file: chèn khối sơ đồ vào đúng mục, thêm dòng link HTML ngay dưới tiêu đề mục: `> Xem dạng hình: [{file}.html]({file}.html)`, rồi chạy script cho cả bản VI và EN.

## Xem nháp

1. Ghi nháp vào `_preview/{chủ đề}.md` (thư mục này không commit) — đủ các sơ đồ của vòng đó, có tiêu đề `#` và `##` cho từng hình.
2. Chạy `node _scripts/render-diagrams.js _preview/{chủ đề}.md`.
3. Còn lỗi ❌ → tự sửa và chạy lại **trước** khi đưa BA xem. Cảnh báo ⚠️ → sửa nếu đúng; nếu cố ý giữ, nói lý do.
4. Gửi BA: đường dẫn `_preview/{chủ đề}.html` để mở bằng trình duyệt + mã sơ đồ trong chat + 2–4 điểm cần BA quyết (nhánh nào, ai làm bước nào, nhãn nào).

## Quy tắc viết

### Chung

- **Nhãn bằng từ nghiệp vụ**, ngắn (≤ 6 từ / dòng, xuống dòng bằng `<br/>`). Giải thích dài để ở mục Diễn giải, không nhồi vào hình.
- **Gắn mã** lên bước / nhánh khi có: `"Báo lỗi MSG-01"`, `"Lưu (BR-03)"`, `"F1.01 Thêm giao dịch"`.
- **Nhánh quyết định** luôn có nhãn cho mọi nhánh (`Có / Không`, `Hợp lệ / Sai`), đủ cả nhánh lỗi đã nêu trong Discovery Note.
- **Chưa có căn cứ** → nhãn có `[giả định]` hoặc `(Q-xx)`.
- **Tên vai trò** thống nhất theo `diagram-selection.md` mục 4.
- **Song ngữ:** bản EN cùng mã nút / id, chỉ dịch nhãn theo glossary; mã `BR/MSG/F/Q/DEC` giữ nguyên. Câu thông báo trên app trong nhãn: bản EN giữ câu tiếng Việt.

### Mermaid — ĐÚNG / SAI

| | ĐÚNG | SAI (vỡ trên GitHub / VS Code) |
|---|---|---|
| Nhãn nút | `B["Nhập số tiền, ngày"]` — **luôn** bọc `"…"` | `B[Nhập số tiền/ngày]` |
| Nhãn mũi tên | `C -->|"Không"| D` | `C -->|≥ 3 lần| D` · `C -- Không --> D` |
| Nhấn mạnh | `A["<b>Bắt buộc</b>"]` | `A["nói "hi""]` (ngoặc kép lồng) |
| Ký tự & < > | viết chữ "và", "nhỏ hơn" | `&amp;` `&lt;` |
| Xuống dòng | `<br/>` | `\n` |
| Nhãn chuyển trạng thái | `A --> B : User tạm dừng` | `A --> B : tạm dừng; hết hạn` (dấu `;`) |
| Tin nhắn sequence | `A->>B: Lưu, rồi gửi AI` | `A->>B: Lưu; rồi gửi AI` |
| Mindmap | `f1["F1.01 Thêm giao dịch"]` | `F1.01 Thêm giao dịch (Must)` |
| Sequence | khai báo `participant AI as Dịch vụ AI` ở đầu | dùng tên chưa khai báo |
| ERD | `A ||--o{ B : "có nhiều"` | `A ||--o{ B : có nhiều` |

### PlantUML — ĐÚNG / SAI

| | ĐÚNG | SAI |
|---|---|---|
| Khung | `@startuml` … `@enduml` | thiếu một trong hai |
| Swimlane | `|Người dùng|` đặt **trước** `start`; mỗi bước sau lane của vai trò làm bước đó | bước nằm ngoài lane |
| Bước | `:Nhập số tiền;` (kết thúc bằng `;`) | `:Nhập số tiền` |
| Rẽ nhánh | `if (Hợp lệ?) then (Có)` … `else (Không)` … `endif` | `then` không nhãn, thiếu `endif` |
| Kết thúc | có `stop` ở mọi điểm dừng | thiếu `stop` |
| Use case: actor ↔ việc | `U -- UC1` (đường thẳng, không mũi tên) | `U --> UC1 : <<include>>` |
| Use case: include / extend | `UC1 ..> UC2 : <<include>>` (nét đứt) | `UC1 --> UC2 : <<include>>` |

Quy tắc bắt được bằng máy (bảng trên) đã có trong `_scripts/render-diagrams.js`; quy tắc ở mục "Chung" chỉ người / AI tự soi.

## Kiểm tra — báo tách 4 mức

Báo kết quả theo đúng 4 mức, **không gộp thành một chữ "OK"**:

| Mức | Kiểm gì | Ai kiểm |
|---|---|---|
| 1. Cú pháp | Vẽ ra được không | Trình duyệt khi mở HTML (khung đỏ / ảnh có chữ "Syntax Error"). Script **không** kiểm mức này |
| 2. Nhãn an toàn | Ký tự dễ làm vỡ hình trên GitHub / VS Code | Script |
| 3. Cấu trúc | Nút quyết định đủ nhánh, có nhãn; trạng thái có lối vào / ra; `if`/`endif` khớp; `start`/`stop`; include/extend đúng nét | Script |
| 4. Nghiệp vụ | Đủ bước, đủ nhánh lỗi, đúng vai trò, khớp BR / MSG / DEC trong tài liệu nguồn | **Máy không kiểm** — AI tự đối chiếu, liệt kê điểm đã đối chiếu, BA xác nhận |

Có ảnh hiện ra **không** có nghĩa là sơ đồ đúng: hình sai nghiệp vụ vẫn hiện đẹp.

## Ghi file (chạy riêng)

1. **Tự kiểm**: script không còn ❌; mọi sơ đồ có mục Mục đích (loại + lý do chọn) và Diễn giải; mọi nhánh lỗi trong Discovery Note có trên hình; bản EN cùng số sơ đồ, cùng id nút.
2. **Xin duyệt** bằng lời văn ngắn: tạo / sửa những file nào (mỗi sơ đồ: `.md` + `.en.md`, HTML sinh tự động), câu hỏi mới. Chờ BA trả lời `Y`.
3. **Ghi** `.md` + `.en.md` theo `diagram-template.md`, rồi chạy `node _scripts/render-diagrams.js docs/…/diagrams/` để sinh HTML.
4. **Báo kết quả**: danh sách file + đường dẫn HTML, kết quả 4 mức, số `Q-xx` còn mở, gợi ý bước tiếp (`/srs`).

## Sau khi ghi

- Sửa sơ đồ sau này: sửa `.md` (VI + EN) rồi chạy lại script — không sửa HTML tay.
- Xoá file trong `_preview/` khi đã ghi xong.
- Không tự chạy bước tiếp theo của workflow.

## Ghi nguồn

Ý tưởng bảng chọn sơ đồ theo tình huống (kèm "khi nào không dùng"), dùng PlantUML cho swimlane nhiều vai trò, quy tắc nhãn an toàn cho Mermaid và báo kiểm tra tách theo mức có tham khảo rule `diagram-selection` / `diagram-correctness` của bộ AI4BA BA-Kit (bản thương mại). Nội dung skill, bảng chọn và script kiểm tra viết mới, không sao chép từ bộ kit.
