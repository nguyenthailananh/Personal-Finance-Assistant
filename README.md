# Personal Finance Assistant — AI-assisted BA Workspace

> 🇻🇳 Tiếng Việt · [🇬🇧 English](README.en.md)

Bộ tài liệu Business Analysis cho một app mobile **trợ lý tài chính cá nhân**, được làm với AI (Claude Code) như một trợ lý BA — kèm toàn bộ cấu hình AI tôi tự thiết kế: skill, quy tắc làm việc, hook.

---

# A. Dự án

## Mô tả dự án

**Personal Finance Assistant** là app mobile giúp người dùng cá nhân ghi lại thu chi hằng ngày, được AI tự đề xuất danh mục, xem báo cáo tài chính và hỏi đáp về tình hình tài chính của mình bằng chatbot tiếng Việt.

- **Vấn đề:** người dùng không biết cuối tháng tiền đã đi đâu; ghi chép thủ công dễ bỏ dở, phân loại từng khoản chi bằng tay gây ngại.
- **Người dùng:** cá nhân đi làm, có thu nhập hằng tháng, chi tiêu lặt vặt hằng ngày.
- **Nền tảng & ràng buộc:** app mobile, thị trường Việt Nam, chỉ VND, bắt buộc đăng nhập, chỉ dùng khi có mạng.

## Tính năng

| # | Module | Mô tả | Tiến độ tài liệu |
|---|---|---|---|
| F1 | Expense Tracking | Ghi, xem, sửa, xoá giao dịch thu/chi; giao dịch định kỳ; quản lý danh mục | Discovery ✅ · Feature List ✅ |
| F2 | AI Categorization | AI đề xuất danh mục khi người dùng nhập giao dịch | Feature List ✅ |
| F3 | Finance Analytics | Báo cáo thu/chi theo kỳ, theo danh mục; xuất dữ liệu | Feature List ✅ |
| F4 | AI Chatbot | Hỏi đáp tài chính bằng ngôn ngữ tự nhiên | Feature List ✅ |

## Tài liệu dự án

| Tài liệu | Nội dung | Bản Việt | Bản Anh |
|---|---|---|---|
| Project Profile | Tổng quan sản phẩm, người dùng mục tiêu, điểm khác biệt, ràng buộc chung, 7 app đối thủ, bảng theo dõi câu hỏi mở | [project-profile.md](docs/_product/project-profile.md) | [.en.md](docs/_product/project-profile.en.md) |
| Product Scope | 4 module, phụ thuộc giữa các module, luồng tổng | [product-scope.md](docs/_product/product-scope.md) | [.en.md](docs/_product/product-scope.en.md) |
| Feature List | 24 chức năng (mã F1.01…), ưu tiên MoSCoW, phụ thuộc, tiến độ tài liệu, hành trình người dùng | [feature-list.md](docs/_product/feature-list.md) | [.en.md](docs/_product/feature-list.en.md) |
| SRS | Đặc tả yêu cầu phần mềm cho cả sản phẩm | | |

Tài liệu chi tiết của từng feature (Discovery Note, Wireframe, User Story, FRD, Test case) nằm trong thư mục của feature — xem [B.1](#1-quy-trình-ba--skill) và [B.2](#2-cấu-trúc-thư-mục).

---

# B. Ứng dụng AI

## 1. Quy trình BA & skill

```
 /feature-discovery ──► /product-scope ──► /feature-list ──► [sơ đồ tổng] ──► /srs
   (từng feature)         (cả sản phẩm)      (cả sản phẩm)    (cả sản phẩm)    │
       ┌───────────────────────────────────────────────────────────────────────┘
       ▼
 /diagram-userflow ──► /wireframe ──► /user-story ──► /frd + [sơ đồ luồng] ──► /test-cases
 (từng feature)                                        (từng chức năng)         │
       ┌────────────────────────────────────────────────────────────────────────┘
       ▼
 CR ──► Lịch sử / Phiên bản
```

`[sơ đồ tổng]` = 4a context, 4b use case, 4i BPMN, 4g ERD — sơ đồ cấp sản phẩm mà SRS cần (IEEE 29148), gọi lẻ hoặc do `/srs` gọi (BA chọn vẽ sơ đồ nào). `4h` user flow vẽ sau SRS, trước wireframe. `[sơ đồ luồng]` = 4c–4f, vẽ cho từng chức năng khi viết FRD. Chọn theo [diagram-selection.md](.claude/rules/diagram-selection.md).

Mỗi bước là một skill; skill sau đọc đầu ra của các bước trước làm nguồn. Mã `BR / MSG / Q / DEC / F / FR / SCR / US / TC` giữ nguyên xuyên suốt để truy vết.

| # | Skill (mô tả) | Cách dùng | Làm gì | Đầu vào | Đầu ra lưu tại | Trạng thái |
|---|---|---|---|---|---|---|
| 1 | [/feature-discovery](.claude/skills/feature-discovery/SKILL.md) | `/feature-discovery <feature hoặc ý tưởng>` | Làm rõ một feature qua 6 vòng "đề xuất trước, hỏi sau" | Ý tưởng, project-profile, glossary | [{feature}/discovery/](docs/expense-tracking/discovery/) | Hoàn thiện |
| 2 | [/product-scope](.claude/skills/product-scope/SKILL.md) | `/product-scope` | Tổng hợp các Discovery Note thành module, phạm vi, luồng tổng cấp sản phẩm | Discovery Note, project-profile | [_product/product-scope.md](docs/_product/product-scope.md) | Hoàn thiện |
| 3 | [/feature-list](.claude/skills/feature-list/SKILL.md) | `/feature-list` | Cây Module → Nhóm → Chức năng (mã F1.01), ưu tiên, phụ thuộc, tiến độ tài liệu, hành trình người dùng | Product Scope, MoSCoW trong Discovery | [_product/feature-list.md](docs/_product/feature-list.md) | Hoàn thiện |
| 4a | [/diagram-context](.claude/skills/diagram-context/SKILL.md) | `/diagram-context` | Bối cảnh sản phẩm + luồng giữa các module (Mermaid) | Product Scope, Feature List, luồng Discovery | [_product/diagrams/](docs/_product/diagrams/) | Hoàn thiện |
| 4b | [/diagram-usecase](.claude/skills/diagram-usecase/SKILL.md) | `/diagram-usecase` | Ai làm được việc gì, include / extend (PlantUML) | Product Scope, Feature List, luồng Discovery | [_product/diagrams/](docs/_product/diagrams/) | Hoàn thiện |
| 4c | [/diagram-activity](.claude/skills/diagram-activity/SKILL.md) | `/diagram-activity <feature>` | Luồng 1–2 vai trò có rẽ nhánh (Mermaid) | Product Scope, Feature List, luồng Discovery | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Hoàn thiện |
| 4d | [/diagram-swimlane](.claude/skills/diagram-swimlane/SKILL.md) | `/diagram-swimlane <feature>` | Luồng ≥ 3 vai trò, mỗi vai trò 1 cột (PlantUML) | Product Scope, Feature List, luồng Discovery | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Hoàn thiện |
| 4e | [/diagram-sequence](.claude/skills/diagram-sequence/SKILL.md) | `/diagram-sequence <feature>` | Trao đổi theo thời gian với dịch vụ ngoài (Mermaid) | Product Scope, Feature List, luồng Discovery | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Hoàn thiện |
| 4f | [/diagram-state](.claude/skills/diagram-state/SKILL.md) | `/diagram-state <feature>` | Vòng đời trạng thái của một đối tượng (Mermaid) | Product Scope, Feature List, luồng Discovery | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Hoàn thiện |
| 4g | [/diagram-erd](.claude/skills/diagram-erd/SKILL.md) | `/diagram-erd` | Nhóm thông tin cả sản phẩm lưu và quan hệ (Mermaid) — 1 ERD chung | SRS mục Yêu cầu dữ liệu, mọi Discovery Note, Product Scope | [_product/diagrams/](docs/_product/diagrams/) | Hoàn thiện |
| 4h | [/diagram-userflow](.claude/skills/diagram-userflow/SKILL.md) | `/diagram-userflow <feature>` | Màn hình, chuyển màn, chia flow cho wireframe (Mermaid) | Product Scope, Feature List, luồng Discovery | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Hoàn thiện |
| 4i | [/diagram-bpmn](.claude/skills/diagram-bpmn/SKILL.md) | `/diagram-bpmn` | Quy trình nghiệp vụ tổng qua các vai trò, chuẩn BPMN 2.0, tải được file .bpmn | Product Scope, project-profile, luồng Discovery | [_product/diagrams/](docs/_product/diagrams/) | Hoàn thiện |
| 5 | [/srs](.claude/skills/srs/SKILL.md) | `/srs [module]` | Đặc tả yêu cầu chung cho cả sản phẩm (IEEE 29148): FR theo mẫu "Khi / Nếu", NFR đo được, lỗi & ngoại lệ, truy vết. Đầu buổi hỏi module nào viết chi tiết; ghi SRS xong hỏi muốn tạo sơ đồ tổng nào rồi gọi skill tương ứng, nhúng bản ASCII + link HTML | Product Scope, Feature List, Discovery, sơ đồ, glossary | [_product/srs/](docs/_product/srs/) | Hoàn thiện |
| 6 | [/wireframe](.claude/skills/wireframe/SKILL.md) | `/wireframe <feature>` | Wireframe từng màn hình, theo các flow đã chia ở user flow | User flow, SRS | [{feature}/wireframes/](docs/expense-tracking/wireframes/) | Khung |
| 7 | [/user-story](.claude/skills/user-story/SKILL.md) | `/user-story <feature>` | User story + tiêu chí chấp nhận (Given/When/Then) | SRS, User flow, Wireframe | [{feature}/userstories/](docs/expense-tracking/userstories/) | Hoàn thiện |
| 8 | [/frd](.claude/skills/frd/SKILL.md) | `/frd <feature>` | Đặc tả từng chức năng (luồng chính, rẽ nhánh / ngoại lệ), trường dữ liệu, thông báo, truy vết; sơ đồ luồng / trạng thái / sequence (4c–4f) | SRS, User Story, User flow, ERD | [{feature}/frd/](docs/expense-tracking/frd/) | Hoàn thiện |
| 9 | [/test-cases](.claude/skills/test-cases/SKILL.md) | `/test-cases <feature>` | Test case + ma trận truy vết FR → US → TC | FRD, tiêu chí chấp nhận, BR, MSG | [{feature}/test/testcases/](docs/expense-tracking/test/testcases/) | Hoàn thiện |

- Gõ lệnh trong Claude Code (VS Code). AI đưa bản nháp từng vòng, BA trả lời "đồng ý" hoặc sửa; AI xin duyệt trước khi ghi file, mỗi tài liệu ghi 2 bản Việt + Anh.
- Bấm tên skill để đọc mô tả đầy đủ (`SKILL.md`): các bước, quy tắc, khung tài liệu.
- `{feature}` là thư mục của từng feature; link trong bảng dẫn tới thư mục Expense Tracking làm ví dụ.
- **Khung**: đã định nghĩa đầu vào, đầu ra, mã định danh; nội dung lõi đang xây dựng.

### Giải thích dễ hiểu từng skill

Mỗi skill là một **lệnh**: gõ lệnh, AI làm theo một cách làm cố định cho bước đó — đọc tài liệu bước trước, đề xuất bản nháp, hỏi chỗ thiếu, xin duyệt rồi mới ghi.

**Hiểu sản phẩm**

| Lệnh | Làm gì | Ra file gì |
|---|---|---|
| `/feature-discovery` | Đào sâu ý tưởng một module trước khi viết yêu cầu: ai dùng, vấn đề gì, đối thủ làm sao, quy tắc nào, điều gì chưa rõ. AI đề xuất trước, BA sửa qua nhiều vòng | Discovery Note của module |
| `/product-scope` | Nhìn cả sản phẩm: có mấy module, mỗi module làm gì / không làm gì, các module nối nhau thế nào | Phạm vi sản phẩm |
| `/feature-list` | Chia từng module thành chức năng có mã (F1.01…), xếp ưu tiên Must / Should / Could, ghi phụ thuộc, theo dõi chức năng nào đã có tài liệu gì | Feature List |

**Yêu cầu cấp sản phẩm**

| Lệnh | Làm gì | Ra file gì |
|---|---|---|
| `/srs` | Đặc tả yêu cầu chung cho cả sản phẩm: hệ thống phải làm gì (FR), chạy tốt cỡ nào (NFR), quy tắc, lỗi, câu thông báo. Viết xong hỏi muốn vẽ sơ đồ tổng nào | SRS |
| `/diagram-context` | Sản phẩm ở giữa, xung quanh là người dùng và dịch vụ ngoài; mũi tên ghi trao đổi gì | Sơ đồ bối cảnh |
| `/diagram-usecase` | Ai làm được việc gì với sản phẩm | Sơ đồ use case |
| `/diagram-bpmn` | Quy trình nghiệp vụ chuẩn BPMN: làn theo vai trò, bước, chỗ rẽ nhánh; mở được bằng Camunda / Bizagi | Sơ đồ quy trình |
| `/diagram-erd` | Sản phẩm lưu những nhóm thông tin nào, liên quan nhau ra sao (1 người dùng có nhiều giao dịch…) | Sơ đồ dữ liệu |

**Màn hình**

| Lệnh | Làm gì | Ra file gì |
|---|---|---|
| `/diagram-userflow` | Các màn hình của một module và cách chuyển giữa chúng, kể cả khi lỗi; chia sẵn từng flow để vẽ wireframe | User flow |
| `/wireframe` | Vẽ khung từng màn hình — **đang tạm dừng**, gọi chỉ báo chưa làm | Wireframe |

**Yêu cầu chi tiết từng module**

| Lệnh | Làm gì | Ra file gì |
|---|---|---|
| `/user-story` | Yêu cầu theo góc nhìn người dùng: "Là người dùng, tôi muốn… để…", kèm tiêu chí chấp nhận Given / When / Then — điều kiện để coi là làm đúng | User story |
| `/frd` | Đặc tả từng chức năng thật chi tiết: bấm gì, app làm gì từng bước, lỗi ở bước nào rẽ đi đâu, trường dữ liệu, câu thông báo. Viết xong hỏi muốn vẽ sơ đồ luồng nào | FRD |
| `/diagram-activity` | Luồng một chức năng có rẽ nhánh (1–2 vai trò) | Sơ đồ luồng |
| `/diagram-swimlane` | Luồng chia làn khi có từ 3 bên tham gia (người dùng, app, dịch vụ ngoài, lịch tự động) | Sơ đồ luồng |
| `/diagram-sequence` | Trao đổi theo thời gian giữa app và dịch vụ ngoài: gửi gì, chờ bao lâu, hết giờ / lỗi thì sao | Sơ đồ luồng |
| `/diagram-state` | Các trạng thái của một đối tượng và chuyển nào được / bị cấm (vd lần định kỳ: Chờ xác nhận → Đã ghi / Bỏ qua / Đã huỷ) | Sơ đồ trạng thái |

**Kiểm thử**

| Lệnh | Làm gì | Ra file gì |
|---|---|---|
| `/test-cases` | Biến FRD + user story thành kịch bản kiểm thử cho QA: làm gì, dữ liệu nào, thấy gì thì đạt; phủ luồng chính, lỗi, giá trị biên, trạng thái. Chỗ thiếu căn cứ ghi "Cần BA cấp", không tự bịa | Test case + trang HTML để review |

**Chạy ngầm, không phải lệnh**

- **Change Request** — tài liệu đã `approved` không sửa thẳng; phải lập CR ghi đổi gì, vì sao, ảnh hưởng tới đâu. Máy tự chặn nếu sửa khi chưa có CR.
- **Lịch sử tài liệu** — mỗi lần AI tạo / sửa tài liệu, máy tự ghi 1 dòng vào `docs/_shared/history.md`.
- **Song ngữ** — mọi tài liệu luôn có bản Việt + Anh, ghi cùng lúc.
- **Phiên bản** — chốt một bộ tài liệu thì ghi mốc vào `CHANGELOG.md` và gắn git tag `docs-vX.Y.Z` để giữ đúng bản đã chốt.

Tóm lại: hiểu sản phẩm → SRS → màn hình → user story / FRD → test case. Mỗi lệnh đọc kết quả bước trước; các mã (FR, BR, MSG, US, TC…) giữ nguyên xuyên suốt để lần ngược từ test case về yêu cầu gốc.

## 2. Cấu trúc thư mục

### 2.1 Tổng quát

```
Personal-Finance-Assistant/
├── README, CLAUDE, CHANGELOG (.md + .en.md), LICENSE   ← giới thiệu, bối cảnh cho AI, phiên bản, giấy phép
├── .claude/        ← cấu hình AI: skill, quy tắc, hook, quyền
├── _scripts/       ← script hỗ trợ
└── docs/           ← toàn bộ tài liệu BA (mỗi file có bản .md tiếng Việt + .en.md tiếng Anh)
```

### 2.2 `.claude/` — cấu hình AI

```
.claude/
├── settings.json                  ← quyền của AI + khai báo hook
├── rules/
│   ├── working-agreement.md       ← cách AI làm việc với BA
│   ├── bilingual-docs.md          ← quy tắc song ngữ
│   ├── diagram-selection.md       ← chọn loại sơ đồ → skill nào
│   ├── diagram-correctness.md     ← cách viết + kiểm tra sơ đồ
│   └── change-request.md          ← sửa tài liệu đã approved qua CR
├── hooks/
│   ├── doc-history.js             ← tự ghi lịch sử tài liệu
│   └── approved-guard.js          ← chặn sửa tài liệu approved khi chưa có CR
└── skills/                        ← mỗi skill 1 thư mục
    ├── feature-discovery/         ← SKILL.md + discovery-note.md (khung tài liệu)
    ├── product-scope/             ← SKILL.md + product-scope-template.md
    ├── feature-list/              ← SKILL.md + feature-list-template.md
    ├── context-diagram/ usecase-diagram/ activity/ activity-swimlane/
    │   sequence/ state/ erd/ user-flow/ bpmn/ ← SKILL.md (mỗi loại sơ đồ 1 skill)
    ├── srs/                       ← SKILL.md + srs-template.md
    ├── user-story/                ← SKILL.md + userstory-template.md
    ├── frd/                       ← SKILL.md + frd-template.md
    ├── test-cases/                ← SKILL.md + testcases-template.md
    └── wireframe/                 ← SKILL.md (khung)
```

| File / thư mục | Vai trò |
|---|---|
| [CLAUDE.md](CLAUDE.md) (ở gốc repo) | AI tự đọc mỗi phiên: sản phẩm, quy trình, nơi lưu, quy ước đặt tên |
| [settings.json](.claude/settings.json) | AI chỉ được tự sửa trong `docs/`; gắn hook ghi lịch sử |
| [working-agreement.md](.claude/rules/working-agreement.md) | BA quyết – AI đề xuất; xin phép trước khi ghi; không bịa; bắt mâu thuẫn; bảng mã định danh |
| [bilingual-docs.md](.claude/rules/bilingual-docs.md) | Mọi tài liệu có bản Việt + Anh, cùng cấu trúc |
| [diagram-selection.md](.claude/rules/diagram-selection.md) · [diagram-correctness.md](.claude/rules/diagram-correctness.md) | Chọn loại sơ đồ và skill vẽ; cách viết Mermaid / PlantUML khỏi lỗi, kiểm tra tách 4 mức |
| [doc-history.js](.claude/hooks/doc-history.js) | Mỗi lần AI tạo/sửa tài liệu trong `docs/` → tự ghi 1 dòng vào lịch sử (2 bản) |
| [change-request.md](.claude/rules/change-request.md) · [approved-guard.js](.claude/hooks/approved-guard.js) | Tài liệu đã `approved` chỉ sửa qua Change Request (`docs/cr/`); hook chặn sửa thẳng |
| [skills/](.claude/skills/) | `SKILL.md` = các bước AI làm; file khung = hình dạng tài liệu đầu ra |

### 2.3 `docs/` — tài liệu BA

```
docs/
├── _shared/                       ← dùng chung: thuật ngữ, lịch sử
│   ├── glossary.md                ← thuật ngữ Việt ↔ Anh, mã định danh
│   └── history.md                 ← lịch sử từng tài liệu (hook tự ghi)
├── _product/                      ← cấp sản phẩm
│   ├── project-profile.md         ← bối cảnh, người dùng, đối thủ, bảng theo dõi câu hỏi
│   ├── product-scope.md           ← module, luồng tổng
│   ├── feature-list.md            ← cây chức năng, mã F, tiến độ tài liệu
│   ├── diagrams/                  ← context + luồng module, use case (.md + .html)
│   └── srs/                       ← SRS chung cả sản phẩm
├── {feature}/                     ← expense-tracking, ai-categorization, finance-analytics, ai-chatbot
│   ├── discovery/                 ← {feature}-discovery.md
│   ├── diagrams/                  ← flows, states, userflow (.md + .html)
│   ├── wireframes/
│   ├── userstories/
│   ├── frd/
│   └── test/testcases/
├── cr/                            ← Change Request (CR-YYYYMMDD-NNN.md) + quy trình CR
└── meetings/                      ← biên bản họp
```

| Thư mục | Chứa gì | Skill ghi vào |
|---|---|---|
| [_shared/](docs/_shared/) | Thuật ngữ dùng chung (đọc trước khi chạy skill) và lịch sử tài liệu | Glossary: cập nhật khi có thuật ngữ mới; history: hook tự ghi |
| [_product/](docs/_product/) | Tài liệu cấp sản phẩm, bao trùm cả 4 module: project-profile, product-scope, feature-list, diagrams, SRS | `/feature-discovery`, `/product-scope` (cập nhật project-profile), `/feature-list`, `/diagram-context`, `/diagram-usecase`, `/diagram-bpmn`, `/diagram-erd`, `/srs` |
| `{feature}/` (vd [expense-tracking/](docs/expense-tracking/)) | Tài liệu chi tiết của một feature, mỗi bước một thư mục con | `/feature-discovery`, các skill sơ đồ (4c–4h), `/wireframe`, `/user-story`, `/frd`, `/test-cases` |
| [cr/](docs/cr/) | Yêu cầu thay đổi sau khi tài liệu đã chốt | Ghi tay theo quy trình trong [cr/README.md](docs/cr/README.md) |
| [meetings/](docs/meetings/) | Biên bản họp | Ghi tay |

### 2.4 File ở gốc repo & `_scripts/`

| File | Vai trò |
|---|---|
| [CHANGELOG.md](CHANGELOG.md) | Các mốc phiên bản của bộ tài liệu (ghi tay, kèm git tag `docs-vX.Y.Z`) |
| [LICENSE](LICENSE) · [tóm tắt](LICENSE.vi.md) | Giấy phép CC BY-NC 4.0 |
| [check-before-push.sh](_scripts/check-before-push.sh) | Quét trước khi push: không lộ nội dung bản quyền bên thứ ba hay email cá nhân |
| [render-diagrams.js](_scripts/render-diagrams.js) | Kiểm tra sơ đồ Mermaid / PlantUML / BPMN trong file `.md` và sinh file `.html` để xem bằng trình duyệt: `node _scripts/render-diagrams.js <file.md \| thư mục>` |
| [render-testcases.js](_scripts/render-testcases.js) | Kiểm tra test case (mã trùng, số bước, câu thông báo khớp SRS) và sinh trang `.html` để BA review: `node _scripts/render-testcases.js <thư mục testcases>` |

## 3. Kiểm soát chất lượng output của AI

- **Xin phép trước khi ghi** — AI mô tả sẽ tạo/sửa gì, tôi duyệt mới ghi.
- **Không bịa** — thiếu thông tin → câu hỏi mở `Q-xx`; giả định ghi rõ là giả định; tra cứu phải có nguồn.
- **Bắt mâu thuẫn** — thông tin mới trái điều đã chốt → AI dừng, hỏi lại, ghi `DEC-xx`.
- **Truy vết** — mã `BR / MSG / Q / DEC` giữ nguyên qua mọi tài liệu; câu hỏi đã trả lời không xoá mà đánh dấu đã chốt.
- **Giới hạn quyền** — AI chỉ được tự sửa trong `docs/`.
- **Tự kiểm trước khi xin duyệt** — mỗi luồng có bước đánh số, mọi giới hạn có con số, mọi thông báo là câu nguyên văn.
- **Lịch sử tự động + Git** — mọi thay đổi đều xem lại / quay lại được.

## 4. Công cụ & giấy phép

**Công cụ:** Claude Code (VS Code extension) · Git + GitHub Desktop · Markdown · Mermaid + PlantUML + BPMN (sơ đồ, xem bằng HTML).

**Bộ khung dùng lại:** skill, rule, hook của repo này được tách thành repo mẫu [ba-ai-workspace-starter](https://github.com/nguyenthailananh/ba-ai-workspace-starter) để dùng cho dự án khác.

**Giấy phép:** [CC BY-NC 4.0](LICENSE.vi.md) — © 2026 nguyenthailananh. Được dùng lại và chỉnh sửa nếu **ghi tên tác giả** (nguyenthailananh) và **không dùng cho mục đích thương mại**.
