---
type: diagram
feature: {feature | _product}
diagram: {context | usecase | module-flow | flow | swimlane | sequence | state | screen-flow | mindmap | data-model}
status: draft
updated: {YYYY-MM-DD}
sources:
  - {docs/... tài liệu nguồn}
---

# {Tên sơ đồ}

> Xem dạng hình: [{tên file}.html]({tên file}.html) · Sinh lại: `node _scripts/render-diagrams.js {đường dẫn file này}`

## 1. Mục đích

- **Thể hiện:** {sơ đồ trả lời câu hỏi gì}
- **Loại sơ đồ:** {loại} — chọn vì {lý do theo `diagram-selection.md`}
- **Phạm vi:** {bắt đầu từ … kết thúc ở …; không gồm …}
- **Liên quan:** {F1.01, BR-xx, DEC-xx, sơ đồ khác}

## 2. Sơ đồ

```mermaid
{mã Mermaid}
```

<!-- hoặc, với use case / swimlane:
```plantuml
@startuml
{mã PlantUML}
@enduml
```
-->

## 3. Diễn giải

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|
| 1 | {…} | {…} | {BR-xx / MSG-xx / F1.01} |

## 4. Giả định & câu hỏi mở

- {… (**giả định**)}
- [ ] Q-xx: …
