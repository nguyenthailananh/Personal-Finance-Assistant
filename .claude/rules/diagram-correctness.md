# Diagram Correctness — vẽ đúng, không chỉ vẽ ra hình

Rule chung cho **mọi skill sơ đồ**: `/diagram-context`, `/diagram-usecase`, `/diagram-activity`, `/diagram-swimlane`, `/diagram-sequence`, `/diagram-state`, `/diagram-erd`, `/diagram-userflow`. Mỗi `SKILL.md` của các skill đó trỏ về file này; quy tắc riêng của từng loại nằm trong `SKILL.md` của loại đó.

## 1. Cấu trúc file sơ đồ

Mỗi file cố định (xem cột "File đầu ra" ở `diagram-selection.md`) chứa **nhiều mục, mỗi mục 1 sơ đồ**. Skill thêm mục mới hoặc sửa mục cũ, không tạo file mới cho từng sơ đồ.

````markdown
---
type: diagram-{flows | states | erd | userflow | context | usecase}
feature: {feature | _product}
status: draft
updated: {YYYY-MM-DD}
sources:
  - {tài liệu nguồn}
---

# {Feature} — {Flows | States | …}

> Xem dạng hình: [{tên file}.html]({tên file}.html)

## 1. {Tên sơ đồ}

- **Loại:** {activity | swimlane | sequence | …} — {lý do chọn, theo diagram-selection.md}
- **Phạm vi:** {bắt đầu … kết thúc …}
- **Liên quan:** {F1.01, BR-xx, MSG-xx, DEC-xx}

```mermaid   ← hoặc ```plantuml
…
```

| # | Bước / thành phần | Mô tả | Mã liên quan |
|---|---|---|---|

## 2. {Tên sơ đồ tiếp theo}
…

## Câu hỏi mở
- [ ] Q-xx: …
````

- Bản EN `{tên file}.en.md`: cùng số mục, cùng id nút; chỉ dịch nhãn theo glossary; mã `F/BR/MSG/Q/DEC` giữ nguyên; câu thông báo trên app giữ tiếng Việt.
- HTML (`.html`, `.en.html`) **sinh bằng script**, không viết tay: `node _scripts/render-diagrams.js <file.md>`.

## 2. Quy tắc nhãn chung (Mermaid)

Trình hiển thị của GitHub / VS Code khắt khe hơn nhiều so với công cụ thử trên mạng. Quy tắc số 1: **đặt mọi nhãn trong ngoặc kép**, kể cả khi trông vô hại.

| | ĐÚNG | SAI |
|---|---|---|
| Nhãn nút | `B["Nhập số tiền, ngày"]` | `B[Nhập số tiền/ngày]` |
| Nhãn mũi tên | `C -->|"Không"| D` | `C -->|≥ 3 lần| D` · `C -- Không --> D` |
| Nhấn mạnh | `A["<b>Bắt buộc</b>"]` | `A["nói "hi""]` (ngoặc kép lồng) |
| Ký tự & < > | chữ "và", "nhỏ hơn" | `&amp;` `&lt;` `&quot;` |
| Xuống dòng | `<br/>` | `\n` |

Nội dung chung:
- Nhãn bằng từ nghiệp vụ, ≤ 6 từ / dòng. Giải thích dài để ở bảng dưới sơ đồ.
- Gắn mã lên bước / nhánh khi có: `"Báo lỗi MSG-01"`, `"Lưu (BR-03)"`.
- Chưa có căn cứ → nhãn có `[giả định]` hoặc `(Q-xx)`.
- Tên vai trò theo `diagram-selection.md` mục 6.

## 3. Hai cách chạy

| | Gọi lẻ (`/diagram-activity …`) | Chạy chuỗi (skill khác gọi, vd tầng sơ đồ của `/srs`) |
|---|---|---|
| Hỏi làm rõ | Có — tối đa 5 câu / vòng, bằng từ nghiệp vụ, chưa rõ thì ghi `Q-xx` | Không hỏi lại điều đã có trong tài liệu nguồn; thiếu thì ghi `Q-xx` |
| Xin duyệt trước khi ghi | Mô tả các mục sẽ thêm / sửa → chờ `Y` | Skill gọi gộp mọi file của cả chuỗi vào **1 bảng** → chờ `Y` một lần |
| Sau khi ghi | Kiểm tra (mục 4) → BA xem HTML → sửa, tối đa 3 lần; quá 3 lần ghi `Q-xx` | Kiểm tra (mục 4) → BA xem HTML; muốn sửa sơ đồ nào thì gọi lẻ skill đó |
| Tài liệu nguồn đổi sau này | Không tự vẽ lại — BA gọi lẻ skill để cập nhật | |

Không vẽ sơ đồ trong chat để BA duyệt — chat không hiển thị Mermaid / PlantUML. BA xem bằng file HTML.

## 4. Kiểm tra — bắt buộc ngay sau khi ghi

1. Chạy `node _scripts/render-diagrams.js <file.md> <file.en.md>`.
2. Có ❌ → tự sửa theo gợi ý "→ sửa:" và chạy lại, **tối đa 2 lần**. Vẫn lỗi → báo BA, chỉ rõ dòng.
3. Có ⚠️ → sửa nếu đúng; cố ý giữ thì nói lý do.
4. Báo kết quả **tách 4 mức**, không gộp thành một chữ "OK":

| Mức | Kiểm gì | Ai kiểm |
|---|---|---|
| 1. Cú pháp | Vẽ ra được không | Trình duyệt khi mở HTML (khung đỏ / ảnh có chữ "Syntax Error"). Script **không** kiểm mức này |
| 2. Nhãn an toàn | Ký tự làm vỡ hình trên GitHub / VS Code | Script |
| 3. Cấu trúc | Đúng luật của loại sơ đồ (xem bảng ĐÚNG/SAI của từng skill) | Script |
| 4. Nghiệp vụ | Đủ bước, đủ nhánh lỗi, đúng vai trò, khớp BR / MSG / DEC trong nguồn | **Máy không kiểm** — AI tự đối chiếu theo mục "Tự kiểm nghiệp vụ" của từng skill, BA xác nhận |

Có ảnh hiện ra **không** có nghĩa là sơ đồ đúng: sơ đồ sai nghiệp vụ vẫn hiện đẹp.

Quy tắc nào trong bảng ĐÚNG/SAI của các skill **có** trong script thì ghi "(script bắt)"; quy tắc không ghi thế là AI tự soi. Thêm quy tắc mới mà muốn máy chặn → sửa `_scripts/render-diagrams.js`, đừng chỉ viết thêm chữ.

## 5. Xem HTML

- Mermaid vẽ trong trình duyệt (cần Internet để tải thư viện).
- PlantUML lấy ảnh từ server plantuml.com — nội dung sơ đồ được gửi ra ngoài; chấp nhận được vì repo public.
- Lỗi chỉ thấy ở chỗ hiển thị (vd `<br/>` hiện thành chữ) mà script báo sạch → lỗi nằm ở chỗ hiển thị, **không** sửa file sơ đồ cho "né lỗi".

## Ghi nguồn

Ý tưởng tách mỗi loại sơ đồ thành một skill, chạy chuỗi rồi kiểm bằng script, báo kiểm tra tách 4 mức và bảng ĐÚNG/SAI cạnh nhau có tham khảo rule `diagram-selection` / `diagram-correctness` của bộ AI4BA BA-Kit (bản thương mại). Nội dung viết mới, không sao chép từ bộ kit.
