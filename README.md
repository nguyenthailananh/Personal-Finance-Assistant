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
 Lịch sử / Phiên bản
```

`[sơ đồ tổng]` = 4a use case, 4b BPMN, 4c ERD — sơ đồ cấp sản phẩm mà SRS cần (IEEE 29148), gọi lẻ hoặc do `/srs` gọi (BA chọn vẽ sơ đồ nào). `4g` user flow vẽ sau SRS, trước wireframe. `[sơ đồ luồng]` = 4d–4f, vẽ cho từng chức năng khi viết FRD. Mọi sơ đồ vẽ đúng chuẩn chung (UML 2.5, BPMN 2.0, crow's foot); mỗi sơ đồ chỉ có 1 bản gốc, tài liệu khác chỉ đặt link. Chọn theo [diagram-selection.md](.claude/rules/diagram-selection.md).

Mỗi bước là một skill; skill sau đọc đầu ra của các bước trước làm nguồn. Mã `BR / MSG / Q / DEC / F / FR / SCR / US / TC` giữ nguyên xuyên suốt để truy vết.

| # | Skill (mô tả) | Cách dùng | Làm gì | Đầu vào | Đầu ra lưu tại | Trạng thái |
|---|---|---|---|---|---|---|
| 1 | [/feature-discovery](.claude/skills/feature-discovery/SKILL.md) | `/feature-discovery <feature hoặc ý tưởng>` | Đào sâu ý tưởng một module trước khi viết yêu cầu: ai dùng, vấn đề gì, đối thủ làm sao, quy tắc nào, điều gì chưa rõ. AI đề xuất trước, BA sửa qua 6 vòng | Ý tưởng, project-profile, glossary | [{feature}/discovery/](docs/expense-tracking/discovery/) | Hoàn thiện |
| 2 | [/product-scope](.claude/skills/product-scope/SKILL.md) | `/product-scope` | Nhìn cả sản phẩm: có mấy module, mỗi module làm gì / không làm gì, các module nối nhau thế nào | Discovery Note, project-profile | [_product/product-scope.md](docs/_product/product-scope.md) | Hoàn thiện |
| 3 | [/feature-list](.claude/skills/feature-list/SKILL.md) | `/feature-list` | Chia từng module thành chức năng có mã (F1.01…), xếp ưu tiên Must / Should / Could, ghi phụ thuộc, theo dõi chức năng nào đã có tài liệu gì | Product Scope, MoSCoW trong Discovery | [_product/feature-list.md](docs/_product/feature-list.md) | Hoàn thiện |
| 4a | [/diagram-usecase](.claude/skills/diagram-usecase/SKILL.md) | `/diagram-usecase` | Ai làm được việc gì với sản phẩm | Product Scope, Feature List, luồng Discovery | [_product/diagrams/](docs/_product/diagrams/) | Hoàn thiện |
| 4b | [/diagram-bpmn](.claude/skills/diagram-bpmn/SKILL.md) | `/diagram-bpmn` | Quy trình nghiệp vụ chuẩn BPMN 2.0: làn theo vai trò, mỗi dịch vụ ngoài 1 khung riêng nối bằng mũi tên tin nhắn, bước, chỗ rẽ nhánh; tải được file .bpmn mở bằng Camunda / Bizagi | Product Scope, project-profile, luồng Discovery | [_product/diagrams/](docs/_product/diagrams/) | Hoàn thiện |
| 4c | [/diagram-erd](.claude/skills/diagram-erd/SKILL.md) | `/diagram-erd` | Sản phẩm lưu những nhóm thông tin nào, liên quan nhau ra sao (1 người dùng có nhiều giao dịch…) — 1 sơ đồ chung | SRS mục Yêu cầu dữ liệu, mọi Discovery Note, Product Scope | [_product/diagrams/](docs/_product/diagrams/) | Hoàn thiện |
| 4d | [/diagram-activity](.claude/skills/diagram-activity/SKILL.md) | `/diagram-activity <feature>` | Luồng một chức năng có rẽ nhánh, chuẩn UML (● bắt đầu, ◉ kết thúc, hình thoi quyết định / gộp); ai làm bước nào ghi ở bảng | Product Scope, Feature List, luồng Discovery | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Hoàn thiện |
| 4e | [/diagram-sequence](.claude/skills/diagram-sequence/SKILL.md) | `/diagram-sequence <feature>` | Trao đổi theo thời gian giữa app và dịch vụ ngoài: gửi gì, chờ bao lâu, hết giờ / lỗi thì sao | Product Scope, Feature List, luồng Discovery | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Hoàn thiện |
| 4f | [/diagram-state](.claude/skills/diagram-state/SKILL.md) | `/diagram-state <feature>` | Các trạng thái của một đối tượng và chuyển nào được / bị cấm (vd lần định kỳ: Chờ xác nhận → Đã ghi / Bỏ qua / Đã huỷ) | Product Scope, Feature List, luồng Discovery | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Hoàn thiện |
| 4g | [/diagram-userflow](.claude/skills/diagram-userflow/SKILL.md) | `/diagram-userflow <feature>` | Các màn hình của một module và cách chuyển giữa chúng, kể cả khi lỗi; chia sẵn từng flow để vẽ wireframe; điểm bắt đầu tô xanh, kết thúc tô đỏ, bước đánh số | Product Scope, Feature List, luồng Discovery | [{feature}/diagrams/](docs/expense-tracking/diagrams/) | Hoàn thiện |
| 5 | [/srs](.claude/skills/srs/SKILL.md) | `/srs [module]` | Đặc tả yêu cầu chung cho cả sản phẩm: hệ thống phải làm gì (FR), chạy tốt cỡ nào (NFR), quy tắc, lỗi, câu thông báo. Đầu buổi hỏi module nào viết chi tiết; viết xong hỏi muốn vẽ sơ đồ tổng nào | Product Scope, Feature List, Discovery, sơ đồ, glossary | [_product/srs/](docs/_product/srs/) | Hoàn thiện |
| 6 | [/wireframe](.claude/skills/wireframe/SKILL.md) | `/wireframe <feature> [số flow]` | Vẽ khung từng màn hình theo các flow ở user flow — hình ASCII đánh số phần tử, bảng phần tử (ô, nút, kiểm tra, điều hướng, lỗi MSG), trạng thái màn; vẽ thêm lên Figma nếu đã kết nối. `/preview`, `/export` hiện ảnh frame Figma của từng màn (chưa có ảnh thì vẽ từ ASCII) | User flow, SRS | [{feature}/wireframes/](docs/expense-tracking/wireframes/) | Hoàn thiện |
| 7 | [/user-story](.claude/skills/user-story/SKILL.md) | `/user-story <feature>` | Yêu cầu theo góc nhìn người dùng: "Là người dùng, tôi muốn… để…", kèm tiêu chí chấp nhận Given / When / Then — điều kiện để coi là làm đúng | SRS, User flow, Wireframe | [{feature}/userstories/](docs/expense-tracking/userstories/) | Hoàn thiện |
| 8 | [/frd](.claude/skills/frd/SKILL.md) | `/frd <feature>` | Đặc tả từng chức năng thật chi tiết: bấm gì, app làm gì từng bước, lỗi ở bước nào rẽ đi đâu, trường dữ liệu, câu thông báo; viết xong hỏi muốn vẽ sơ đồ luồng nào (4d–4f) | SRS, User Story, User flow, ERD | [{feature}/frd/](docs/expense-tracking/frd/) | Hoàn thiện |
| 9 | [/test-cases](.claude/skills/test-cases/SKILL.md) | `/test-cases <feature>` | Biến FRD + user story thành kịch bản kiểm thử cho QA: làm gì, dữ liệu nào, thấy gì thì đạt; phủ luồng chính, lỗi, giá trị biên, trạng thái. Chỗ thiếu căn cứ ghi "Cần BA cấp", không bịa. Kèm trang HTML để review | FRD, tiêu chí chấp nhận, BR, MSG | [{feature}/test/testcases/](docs/expense-tracking/test/testcases/) | Hoàn thiện |
| 10 | [/preview](.claude/skills/preview/SKILL.md) | `/preview` · `/preview <feature>` | Gom tài liệu thành 1 trang HTML để đọc liền mạch: mục lục, trạng thái từng tài liệu, sơ đồ vẽ sẵn (bấm để phóng to), mã FR / BR / MSG / US / TC bấm được để nhảy tới chỗ định nghĩa. **`/preview`** (không ghi gì) → **preview cấp sản phẩm** (chỉ tài liệu sản phẩm, không gồm tài liệu feature) (SRS đầy đủ); **`/preview <feature>`** (vd `/preview expense-tracking`, ghi slug, tên module hay mã F1–F4 đều được) → **chỉ feature đó** kèm phần SRS của nó. Mỗi lần chạy xoá file preview cũ của chế độ đó rồi sinh mới. Chạy lúc nào cũng được | Mọi tài liệu `.md` đã có | [_product/pfa-preview.html](docs/_product/pfa-preview.html) · [{feature}/{feature}-preview.html](docs/expense-tracking/expense-tracking-preview.html) | Hoàn thiện |
| 11 | [/export](.claude/skills/export/SKILL.md) | `/export` · `/export <feature>` | Xuất gói tài liệu ra **PDF** khổ A4 để in / gửi stakeholder: trang bìa (tên sản phẩm, phạm vi, ngày xuất, trạng thái tài liệu), mục lục, nội dung như preview với sơ đồ vẽ thật, bản VI + EN. **`/export`** (không ghi gì) → cấp sản phẩm (không gồm tài liệu feature); **`/export <feature>`** → chỉ feature đó. Cần Edge hoặc Chrome | Mọi tài liệu `.md` đã có | `docs/exports/{ngày}-{product}-package.pdf` · `docs/exports/{ngày}-{feature}-package.pdf` (không commit) | Hoàn thiện |

- Gõ lệnh trong Claude Code (VS Code). AI đưa bản nháp từng vòng, BA trả lời "đồng ý" hoặc sửa; AI xin duyệt trước khi ghi file, mỗi tài liệu ghi 2 bản Việt + Anh.
- Bấm tên skill để đọc mô tả đầy đủ (`SKILL.md`): các bước, quy tắc, khung tài liệu.
- `{feature}` là thư mục của từng feature; link trong bảng dẫn tới thư mục Expense Tracking làm ví dụ.
- **Khung**: đã định nghĩa đầu vào, đầu ra, mã định danh; nội dung lõi đang xây dựng.

**Chạy ngầm, không phải lệnh:**
- **Lịch sử tài liệu** — mỗi lần AI tạo / sửa tài liệu, máy tự ghi 1 dòng vào `docs/_shared/history.md`.
- **Phiên bản** — chốt một bộ tài liệu thì ghi mốc vào `CHANGELOG.md` và gắn git tag `docs-vX.Y.Z` để giữ đúng bản đã chốt.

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
│   └── diagram-correctness.md     ← cách viết + kiểm tra sơ đồ
├── hooks/
│   └── doc-history.js             ← tự ghi lịch sử tài liệu
└── skills/                        ← mỗi skill 1 thư mục
    ├── feature-discovery/         ← SKILL.md + discovery-note.md (khung tài liệu)
    ├── product-scope/             ← SKILL.md + product-scope-template.md
    ├── feature-list/              ← SKILL.md + feature-list-template.md
    ├── diagram-usecase/ diagram-bpmn/ diagram-erd/ diagram-activity/
    │   diagram-sequence/ diagram-state/ diagram-userflow/ ← SKILL.md (mỗi loại sơ đồ 1 skill)
    ├── srs/                       ← SKILL.md + srs-template.md
    ├── user-story/                ← SKILL.md + userstory-template.md
    ├── frd/                       ← SKILL.md + frd-template.md
    ├── test-cases/                ← SKILL.md + testcases-template.md
    ├── preview/                   ← SKILL.md (trang xem tài liệu)
    ├── export/                    ← SKILL.md (xuất gói PDF gửi stakeholder)
    └── wireframe/                 ← SKILL.md, wireframe-template.md
```

| File / thư mục | Vai trò |
|---|---|
| [CLAUDE.md](CLAUDE.md) (ở gốc repo) | AI tự đọc mỗi phiên: sản phẩm, quy trình, nơi lưu, quy ước đặt tên |
| [settings.json](.claude/settings.json) | AI chỉ được tự sửa trong `docs/`; gắn hook ghi lịch sử |
| [working-agreement.md](.claude/rules/working-agreement.md) | BA quyết – AI đề xuất; xin phép trước khi ghi; không bịa; bắt mâu thuẫn; bảng mã định danh |
| [bilingual-docs.md](.claude/rules/bilingual-docs.md) | Mọi tài liệu có bản Việt + Anh, cùng cấu trúc |
| [diagram-selection.md](.claude/rules/diagram-selection.md) · [diagram-correctness.md](.claude/rules/diagram-correctness.md) | Chọn loại sơ đồ và skill vẽ; cách viết Mermaid / PlantUML khỏi lỗi, kiểm tra tách 4 mức |
| [doc-history.js](.claude/hooks/doc-history.js) | Mỗi lần AI tạo/sửa tài liệu trong `docs/` → tự ghi 1 dòng vào lịch sử (2 bản) |
| [skills/](.claude/skills/) | `SKILL.md` = các bước AI làm; file khung = hình dạng tài liệu đầu ra |

### 2.3 `docs/` — tài liệu BA

```
docs/
├── _shared/                       ← dùng chung: thuật ngữ, lịch sử
│   ├── glossary.md                ← thuật ngữ Việt ↔ Anh, mã định danh
│   ├── screen-patterns.md         ← trạng thái màn hình dùng chung cho wireframe
│   └── history.md                 ← lịch sử từng tài liệu (hook tự ghi)
├── _product/                      ← cấp sản phẩm
│   ├── project-profile.md         ← bối cảnh, người dùng, đối thủ, bảng theo dõi câu hỏi
│   ├── product-scope.md           ← module, luồng tổng
│   ├── feature-list.md            ← cây chức năng, mã F, tiến độ tài liệu
│   ├── diagrams/                  ← usecase, bpmn, erd (.md + .html)
│   └── srs/                       ← SRS chung cả sản phẩm
├── {feature}/                     ← expense-tracking, ai-categorization, finance-analytics, ai-chatbot
│   ├── discovery/                 ← {feature}-discovery.md
│   ├── diagrams/                  ← activity, sequence, state, userflow (.md + .html)
│   ├── wireframes/
│   ├── userstories/
│   ├── frd/
│   └── test/testcases/
└── meetings/                      ← biên bản họp
```

| Thư mục | Chứa gì | Skill ghi vào |
|---|---|---|
| [_shared/](docs/_shared/) | Thuật ngữ dùng chung (đọc trước khi chạy skill) và lịch sử tài liệu | Glossary: cập nhật khi có thuật ngữ mới; history: hook tự ghi |
| [_product/](docs/_product/) | Tài liệu cấp sản phẩm, bao trùm cả 4 module: project-profile, product-scope, feature-list, diagrams, SRS | `/feature-discovery`, `/product-scope` (cập nhật project-profile), `/feature-list`, `/diagram-usecase`, `/diagram-bpmn`, `/diagram-erd`, `/srs` |
| `{feature}/` (vd [expense-tracking/](docs/expense-tracking/)) | Tài liệu chi tiết của một feature, mỗi bước một thư mục con | `/feature-discovery`, các skill sơ đồ (4d–4g), `/wireframe`, `/user-story`, `/frd`, `/test-cases` |
| [meetings/](docs/meetings/) | Biên bản họp | Ghi tay |

### 2.4 File ở gốc repo & `_scripts/`

| File | Vai trò |
|---|---|
| [CHANGELOG.md](CHANGELOG.md) | Các mốc phiên bản của bộ tài liệu (ghi tay, kèm git tag `docs-vX.Y.Z`) |
| [LICENSE](LICENSE) · [tóm tắt](LICENSE.vi.md) | Giấy phép CC BY-NC 4.0 |
| [check-before-push.sh](_scripts/check-before-push.sh) | Quét trước khi push: không lộ nội dung bản quyền bên thứ ba hay email cá nhân |
| [render-diagrams.js](_scripts/render-diagrams.js) | Kiểm tra sơ đồ Mermaid / PlantUML / BPMN trong file `.md` và sinh file `.html` để xem bằng trình duyệt: `node _scripts/render-diagrams.js <file.md \| thư mục>` |
| [render-testcases.js](_scripts/render-testcases.js) | Kiểm tra test case (mã trùng, số bước, câu thông báo khớp SRS) và sinh trang `.html` để BA review: `node _scripts/render-testcases.js <thư mục testcases>` |
| [render-preview.js](_scripts/render-preview.js) | Sinh trang xem tài liệu cho `/preview`: `node _scripts/render-preview.js [feature]` |
| [render-export.js](_scripts/render-export.js) | Xuất gói tài liệu PDF cho `/export` (dùng Edge / Chrome trên máy): `node _scripts/render-export.js [feature]` |
| [render-wireframes.js](_scripts/render-wireframes.js) | Hình wireframe cho `/preview`, `/export` (ảnh Figma `img/scr-xx.png`, chưa có thì vẽ từ ASCII); kiểm số `(n)` khớp bảng phần tử: `node _scripts/render-wireframes.js docs/{feature}/wireframes` |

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
