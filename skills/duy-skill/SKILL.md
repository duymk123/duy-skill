---
name: "duy-skill"
description: "Menu để người dùng tự chọn đầu việc rồi tự chọn skill giữa Superpowers và Matt Pocock. Dùng khi tin nhắn có /duy-skill ở đầu, giữa hoặc cuối câu, hoặc hỏi việc này có skill nào, hai skill khác nhau ra sao."
---

# duy-skill: chọn đầu việc, rồi chọn skill

Người dùng cài hai plugin, Superpowers và Matt Pocock, nên một đầu việc có thể có nhiều skill. Nhiệm vụ của bạn là bày các lựa chọn ra để họ tự chọn. Luôn trả lời bằng tiếng Việt, ngắn gọn.

## Quy tắc chính: người dùng chọn, không phải Claude

- Không chạy skill nào khi người dùng chưa chọn đúng skill đó.
- Đầu việc có từ hai skill trở lên thì luôn hiện đủ các skill, ghi rõ của plugin nào và khác nhau ở đâu. Không chọn thay, không coi plugin nào là mặc định.
- Người dùng hỏi "nên chọn cái nào" thì nêu ý kiến kèm một câu lý do, rồi vẫn chờ họ chọn.
- Skill đang chạy muốn chuyển sang một skill khác thì hỏi trước.

## Ba bước

1. **Chọn nhóm:** hiện menu chính, dừng, chờ.
2. **Chọn đầu việc:** hiện bảng của nhóm đó, dừng, chờ.
3. **Chọn skill:**
   - Đầu việc có một skill: chọn đầu việc cũng là chọn skill đó, chạy luôn.
   - Đầu việc có nhiều skill: hiện phần so sánh của đầu việc đó. Nếu có công cụ AskUserQuestion thì dùng nó để người dùng bấm chọn: nhãn là tên skill kèm plugin, mô tả gồm "Hợp khi", "Xong thì được gì" và "tự gõ lệnh" nếu có dấu *; giữ thứ tự trong bảng, không gắn "khuyên dùng". Nếu không có công cụ đó thì hiện bảng và chờ gõ A, B, C hoặc D.

## Đọc phần gõ sau lệnh

| Người dùng gõ | Làm gì |
| --- | --- |
| Chỉ `/duy-skill`, hoặc `menu` | Bước 1 |
| Số nhóm hoặc tên nhóm (`4`, `review`, `sửa lỗi`) | Bước 2 |
| Số đầu việc (`4.1`) | Bước 3 |
| Số kèm chữ (`4.1B`), có thể kèm yêu cầu | Đã chọn xong, chạy skill đó |
| Mô tả việc, đứng trước hoặc sau lệnh (`API chạy chậm dần sau vài giờ`) | Làm theo phần Khi yêu cầu đi kèm lệnh. Không tự chạy |
| Tên skill (`handoff là gì`) | Giải thích làm gì, dùng khi nào, xong được gì, gọi ra sao. Không chạy |
| `tất cả` | Hiện cả 6 bảng |
| `trùng nhau` | Hiện mọi bảng so sánh |
| `quy trình` | Hiện phần Quy trình |

Trong lúc menu đang mở, tin nhắn chỉ có số hoặc chữ là lựa chọn trong menu. `0` là quay lại bước trước.

## Khi yêu cầu đi kèm lệnh

Yêu cầu có thể đứng trước hoặc sau lệnh. `tôi cần tìm hiểu về hệ thống này /duy-skill` và `/duy-skill tôi cần tìm hiểu về hệ thống này` là như nhau: phần chữ còn lại trong tin nhắn chính là yêu cầu.

1. Bỏ qua menu chính. Nhắc lại yêu cầu bằng một dòng: "Bạn cần: ...".
2. Hiện từ một đến bốn lựa chọn khớp với yêu cầu, khớp nhất đứng trước, trong bảng có các cột Số, Đầu việc, Skill, Plugin, Vì sao hợp, Xong thì được gì. Đầu việc có nhiều skill thì mỗi skill một dòng, số kèm chữ (`4.1A`, `4.1B`), để chọn một lần là xong. Luôn hiện đủ skill của cả hai plugin cho đầu việc đó, kể cả khi vượt quá bốn dòng. Giữ dấu *.
3. Cuối bảng ghi: "Gõ số để chạy với yêu cầu này. Dấu * là skill bạn phải tự gõ lệnh, mình sẽ soạn sẵn lệnh. Gõ menu để xem đủ 6 nhóm."
4. Dừng, chờ chọn. Chưa bắt đầu làm yêu cầu.
5. Khi người dùng chọn, truyền nguyên yêu cầu ban đầu vào skill. Không hỏi lại "Bạn muốn áp dụng cho việc gì?".

Không có đầu việc nào khớp thì nói thẳng là hai plugin không có skill cho việc này, rồi hỏi: làm trực tiếp không dùng skill, hay xem menu.

Ví dụ, với `tôi cần tìm hiểu về hệ thống này /duy-skill`:

**Bạn cần:** tìm hiểu về hệ thống này.

| Số | Đầu việc | Skill | Plugin | Vì sao hợp | Xong thì được gì |
| --- | --- | --- | --- | --- | --- |
| 1.6 | Hiểu hệ thống đang chạy thế nào | Không có skill, Claude làm trực tiếp | | Đúng việc bạn hỏi nhất | Lời giải thích hệ thống gồm gì, chạy ra sao |
| 1.3 | Thống nhất thuật ngữ, ghi quyết định kiến trúc | `domain-modeling` | Matt Pocock | Muốn hiểu và lưu lại thuật ngữ của hệ thống | `GLOSSARY.md` và ADR trong `docs/adr/` |
| 1.2 | Tìm chỗ kiến trúc yếu, khó sửa, khó test | `improve-codebase-architecture` * | Matt Pocock | Muốn biết hệ thống yếu ở đâu | Báo cáo HTML các chỗ nên cải thiện |

## Menu chính

Hiện đúng như sau:

**Bạn cần làm gì?** Gõ số, hoặc mô tả việc bằng lời.

1. **Tìm hiểu, đọc tài liệu**: quét docs, học cái mới, hiểu kiến trúc
2. **Làm rõ ý tưởng, lên kế hoạch**: chốt thiết kế, viết spec, chia ticket
3. **Viết code**: test trước, chạy kế hoạch, làm ticket
4. **Sửa lỗi**: tìm nguyên nhân gốc, bug khó, phân loại issue
5. **Kiểm tra, review, bàn giao**: xác nhận đã xong, review, PR, handoff
6. **Cài đặt, viết skill**: cấu hình repo, CLAUDE.md, tạo skill

Gõ `quy trình` để xem thứ tự gọi cho cả một việc lớn.

## Bảng đầu việc từng nhóm

Hiện nguyên bảng, giữ hai cột plugin cạnh nhau và giữ dấu *. Cuối bảng ghi: "Gõ số để chọn đầu việc. Dấu * là skill bạn phải tự gõ lệnh, mình sẽ soạn sẵn lệnh. 0 để quay lại."

### 1. Tìm hiểu, đọc tài liệu

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 1.1 | Quét tài liệu thư viện, API, chuẩn kỹ thuật | | `research` | File Markdown có trích nguồn |
| 1.2 | Tìm chỗ kiến trúc yếu, khó sửa, khó test | | `improve-codebase-architecture` * | Báo cáo HTML các chỗ nên cải thiện |
| 1.3 | Thống nhất thuật ngữ, ghi quyết định kiến trúc | | `domain-modeling` | `GLOSSARY.md` và ADR trong `docs/adr/` |
| 1.4 | Học khái niệm, công nghệ mới | | `teach` * | Bài học HTML và tiến độ học |
| 1.5 | Claude vừa trả lời khó hiểu | | `wait-what` * | Lời giải thích lại, đơn giản hơn |
| 1.6 | Hiểu hệ thống đang chạy thế nào | Không có skill | Không có skill | Claude đọc và giải thích trực tiếp; repo có `.codegraph/` thì dùng CodeGraph |

Chọn 1.6 là đồng ý để Claude làm trực tiếp, không gọi skill nào.

Ngoài hai plugin: đọc PDF, Word, Excel, PowerPoint thì dùng `pdf`, `docx`, `xlsx`, `pptx` của anthropic-skills.

### 2. Làm rõ ý tưởng, lên kế hoạch

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 2.1 | Làm rõ ý tưởng, chốt thiết kế | `brainstorming` | `grill-with-docs` *, `grill-me` * | Khác nhau, gõ 2.1 để so sánh |
| 2.2 | Lên kế hoạch từ yêu cầu đã rõ | `writing-plans` | `to-spec` *, `to-tickets` * | Khác nhau, gõ 2.2 để so sánh |
| 2.3 | Thử nhanh giao diện hoặc logic trước khi chốt | | `prototype` | Code nháp trả lời một câu hỏi thiết kế |
| 2.4 | Thiết kế interface, ranh giới module | | `codebase-design` | Module gọn, dễ test |
| 2.5 | Câu trả lời nằm ở người khác | | `to-questionnaire` * | File câu hỏi để gửi cho họ |
| 2.6 | Dự án quá lớn, chưa thấy đường đi | | `wayfinder` * | Bản đồ các quyết định cần chốt |

### 3. Viết code

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 3.1 | Viết tính năng theo kiểu test trước | `test-driven-development` | `tdd` | Khác nhau, gõ 3.1 để so sánh |
| 3.2 | Làm theo kế hoạch hoặc ticket đã có | `executing-plans`, `subagent-driven-development` | `implement` *, `implement-spec` * | Khác nhau, gõ 3.2 để so sánh |
| 3.3 | Tách việc mới khỏi code đang dở | `using-git-worktrees` | | Thư mục làm việc riêng trên nhánh riêng |
| 3.4 | Nhiều việc độc lập cùng lúc | `dispatching-parallel-agents` | | Mỗi việc một agent riêng |

### 4. Sửa lỗi

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 4.1 | Bug, test fail, hành vi lạ | `systematic-debugging` | `diagnosing-bugs` | Khác nhau, gõ 4.1 để so sánh |
| 4.2 | Nhiều issue, PR từ người khác dồn về | | `triage` * | Issue được phân loại, cái đủ rõ sẵn sàng giao cho agent |

### 5. Kiểm tra, review, bàn giao

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 5.1 | Chắc chắn đã xong thật trước khi commit | `verification-before-completion` | | Kết quả chạy lệnh thật |
| 5.2 | Review code | `requesting-code-review` | `code-review` | Khác nhau, gõ 5.2 để so sánh |
| 5.3 | Xử lý góp ý review nhận được | `receiving-code-review` | | Góp ý được kiểm chứng trước khi sửa |
| 5.4 | Code xong, chọn merge, mở PR hay giữ nhánh | `finishing-a-development-branch` | | Chạy lại toàn bộ test, rồi hỏi bạn chọn |
| 5.5 | Viết mô tả PR | | `pr` | Mô tả ngắn kèm bằng chứng trước và sau |
| 5.6 | Chuyển việc sang thư mục, công cụ hoặc người khác | | `handoff` * | File tóm tắt trong thư mục tạm của máy |
| 5.7 | Rút kinh nghiệm sau một phiên | | `retro` * | Đề xuất cải thiện môi trường cho agent, không sửa code |

### 6. Cài đặt, viết skill

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 6.1 | Lần đầu dùng Matt Pocock trong một repo | | `setup-matt-pocock-skills` * | Cấu hình nơi lưu ticket, nhãn và tài liệu |
| 6.2 | Bước chỉ người làm được: tạo key, secret, bấm dashboard | | `wizard` | Script bash dẫn đi từng bước |
| 6.3 | Viết skill hoặc hướng dẫn cho agent | `writing-skills` | `writing-for-agents` | Khác nhau, gõ 6.3 để so sánh |
| 6.4 | Phiên Superpowers chạy sai, lâu hoặc tốn | `diagnosing-superpowers` | | Báo cáo chuyện gì đã xảy ra, có dẫn chứng |
| 6.5 | Chưa biết chọn skill Matt Pocock nào | | `ask-matt` * | Gợi ý skill trong bộ Matt Pocock |

## So sánh khi một đầu việc có nhiều skill

### 2.1 Làm rõ ý tưởng, chốt thiết kế

| Chọn | Skill | Plugin | Hợp khi | Xong thì được gì |
| --- | --- | --- | --- | --- |
| A | `brainstorming` | Superpowers | Có ý tưởng, chưa rõ làm thế nào, muốn xem các phương án | Bản thiết kế trong `docs/superpowers/specs/` |
| B | `grill-with-docs` * | Matt Pocock | Đang ở trong repo, muốn bị hỏi xoáy từng quyết định | Các quyết định đã chốt, kèm `GLOSSARY.md` và ADR |
| C | `grill-me` * | Matt Pocock | Muốn bị hỏi xoáy nhưng không có repo, như bài viết, kế hoạch | Chỉ hội thoại, không lưu file |

### 2.2 Lên kế hoạch từ yêu cầu đã rõ

| Chọn | Skill | Plugin | Hợp khi | Xong thì được gì |
| --- | --- | --- | --- | --- |
| A | `writing-plans` | Superpowers | Cần kế hoạch từng bước | Kế hoạch trong `docs/superpowers/plans/` |
| B | `to-spec` * | Matt Pocock | Vừa trao đổi xong, muốn gom lại thành spec | Spec đăng lên issue tracker |
| C | `to-tickets` * | Matt Pocock | Đã có spec, việc kéo qua nhiều phiên | Các ticket nhỏ kèm thứ tự phụ thuộc |

### 3.1 Viết tính năng theo kiểu test trước

| Chọn | Skill | Plugin | Hợp khi | Xong thì được gì |
| --- | --- | --- | --- | --- |
| A | `test-driven-development` | Superpowers | Muốn bắt tay vào viết test rồi code | Test fail trước, code vừa đủ để pass |
| B | `tdd` | Matt Pocock | Muốn chốt trước với Claude là test ở đâu | Vị trí test được thống nhất, rồi mới viết code |

### 3.2 Làm theo kế hoạch hoặc ticket đã có

| Chọn | Skill | Plugin | Hợp khi | Xong thì được gì |
| --- | --- | --- | --- | --- |
| A | `executing-plans` | Superpowers | Có kế hoạch, ưu tiên nhanh và rẻ | Làm hết trong phiên, review một lần ở cuối |
| B | `subagent-driven-development` | Superpowers | Có kế hoạch, ưu tiên kỹ, chấp nhận tốn token | Mỗi task một agent mới và một lượt review |
| C | `implement` * | Matt Pocock | Có một ticket hoặc spec nhỏ | Code có test, đã review và commit |
| D | `implement-spec` * | Matt Pocock | Muốn làm cả spec nhiều ticket một lượt | Nhiều agent song song, gộp về một nhánh |

### 4.1 Bug, test fail, hành vi lạ

| Chọn | Skill | Plugin | Hợp khi | Xong thì được gì |
| --- | --- | --- | --- | --- |
| A | `systematic-debugging` | Superpowers | Bug thường, test fail, hành vi lạ | Nguyên nhân gốc trước, bản sửa sau |
| B | `diagnosing-bugs` | Matt Pocock | Bug khó: lúc bị lúc không, chậm dần, trước chạy được giờ hỏng | Một lệnh tái hiện lỗi, bản sửa kèm test chống tái phát |

### 5.2 Review code

| Chọn | Skill | Plugin | Hợp khi | Xong thì được gì |
| --- | --- | --- | --- | --- |
| A | `requesting-code-review` | Superpowers | Vừa làm xong, muốn tìm lỗi | Danh sách lỗi theo mức nghiêm trọng |
| B | `code-review` | Matt Pocock | Có spec hoặc issue để đối chiếu nhánh, PR | Hai báo cáo: đúng chuẩn chưa, đúng yêu cầu chưa |

### 6.3 Viết skill hoặc hướng dẫn cho agent

| Chọn | Skill | Plugin | Hợp khi | Xong thì được gì |
| --- | --- | --- | --- | --- |
| A | `writing-skills` | Superpowers | Tạo hoặc sửa skill | Skill đã được thử với agent |
| B | `writing-for-agents` | Matt Pocock | Viết `CLAUDE.md`, `AGENTS.md` | Tài liệu gọn, agent đọc là làm theo được |

## Chạy skill đã chọn

Tên đầy đủ khi gọi: `superpowers:tên-skill` hoặc `mattpocock-skills:tên-skill`. Luôn dùng tên đầy đủ để không nhầm plugin.

1. Nếu chưa có yêu cầu cụ thể và cuộc trò chuyện cũng chưa cho biết, hỏi đúng một câu: "Bạn muốn áp dụng cho việc gì?"
2. Nói một dòng: đang chạy skill nào, của plugin nào.
3. **Skill không có dấu \*:** gọi bằng công cụ Skill với tên đầy đủ và truyền yêu cầu của người dùng.
4. **Skill có dấu \*:** Claude không gọi được. Soạn sẵn lệnh trong khối code để người dùng sao chép, đã điền yêu cầu của họ, ví dụ `/mattpocock-skills:handoff chuyển phần đăng nhập cho bạn cùng nhóm`, rồi dừng. Không tự làm theo kiểu bắt chước skill đó.
5. **Trước `to-spec`, `to-tickets`, `triage`, `wayfinder`, `implement-spec`, `code-review` của Matt Pocock:** nhắc một câu rằng mỗi repo cần chạy `/mattpocock-skills:setup-matt-pocock-skills` một lần, trừ khi đã biết repo chạy rồi.
6. **Skill không có trong phiên này:** nói rõ plugin nào chưa được cài hoặc chưa bật ở đây. Hỏi người dùng muốn chọn skill khác hay làm trực tiếp không dùng skill. Không tự đổi sang skill của plugin kia, không giả vờ đã chạy skill.

`/code-review` không kèm tên plugin là lệnh có sẵn của Claude Code, khác với `/mattpocock-skills:code-review`.

## Khi skill chạy xong

Kết thúc bằng hai dòng, theo kết quả thật:

- **Xong:** việc gì đã xong, kết quả nằm ở đâu. Nếu chưa xong thì nói còn thiếu gì.
- **Tiếp theo:** đầu việc nên làm kế tiếp theo phần Quy trình, nếu có, kèm số để người dùng gõ chọn.

Không tự chạy bước tiếp theo khi người dùng chưa chọn.

## Quy trình

| Tình huống | Gọi lần lượt |
| --- | --- |
| Tính năng vừa, gọn trong một phiên | 2.1A `brainstorming` → 2.2A `writing-plans` → 3.2A `executing-plans` hoặc 3.2B `subagent-driven-development` → 5.4 `finishing-a-development-branch` |
| Tính năng lớn, nhiều phiên | 2.1B `grill-with-docs` * → 2.2B `to-spec` * → 2.2C `to-tickets` * → 3.2C `implement` * từng ticket → 5.5 `pr` → 5.7 `retro` * |
| Dự án mới còn mù mờ | 2.6 `wayfinder` * → 2.2B `to-spec` * → 2.2C `to-tickets` * → 3.2C `implement` * |
| Sửa bug | 4.1A `systematic-debugging` → 3.1A `test-driven-development` → 5.1 `verification-before-completion` |
| Nhận một repo lạ | 1.6 hỏi thẳng Claude → 1.3 `domain-modeling` → 1.2 `improve-codebase-architecture` * |
| Dùng công nghệ chưa quen | 1.1 `research` → 2.1A `brainstorming` hoặc 2.1B `grill-with-docs` * |

Với tính năng lớn, giữ từ `grill-with-docs` đến `to-tickets` trong cùng một phiên, sau đó `/clear` trước mỗi ticket.

Danh sách theo Superpowers 7.0.2 và Matt Pocock 1.3.1. Nếu tên skill trong phiên khác với bảng, theo tên đang có trong phiên và báo người dùng mục nào đã đổi.