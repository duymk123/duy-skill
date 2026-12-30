<p align="center">
  <img src="assets/banner.png" alt="duy-skill: chọn đầu việc, so skill của hai plugin, rồi tự quyết dùng cái nào" width="100%">
</p>

<p align="center">
  <a href="https://code.claude.com/docs/en/overview"><img src="https://img.shields.io/badge/Claude_Code-skill-1D2433" alt="Skill cho Claude Code"></a>
  <a href="https://github.com/obra/superpowers"><img src="https://img.shields.io/badge/Superpowers-7.0.2-2457C5" alt="Superpowers 7.0.2"></a>
  <a href="https://github.com/mattpocock/skills"><img src="https://img.shields.io/badge/Matt_Pocock-1.3.1-C2362B" alt="Matt Pocock 1.3.1"></a>
  <img src="https://img.shields.io/badge/ngôn_ngữ-Tiếng_Việt-FFC93C" alt="Ngôn ngữ: Tiếng Việt">
</p>

<p align="center">
  <a href="#cài-đặt">Cài đặt</a> ·
  <a href="#cách-dùng">Cách dùng</a> ·
  <a href="#danh-mục-skill">Danh mục skill</a> ·
  <a href="#hai-plugin-trùng-việc-chọn-bên-nào">So sánh</a> ·
  <a href="#quy-trình-gợi-ý">Quy trình</a> ·
  <a href="#hỏi-đáp">Hỏi đáp</a>
</p>

**duy-skill** là menu tiếng Việt cho Claude Code. Gõ `/duy-skill`, bạn thấy ngay việc mình cần làm có những skill nào, của Superpowers hay Matt Pocock, hợp khi nào và xong thì được gì. Chọn cái nào là quyền của bạn, Claude không chọn thay.

## Về tôi

Chào, mình là Duy ([@duymk123](https://github.com/duymk123)), developer.

Mình viết code cùng Claude Code và cài song song hai bộ skill Superpowers và Matt Pocock. Bộ nào cũng hay, nhưng cộng lại có hơn 40 skill: muốn review code hay sửa một con bug là phải mở danh sách ra tra, mà tra xong lại thấy hai bên có hai skill cùng làm một việc.

Mình muốn gõ đúng một lệnh, nhìn thấy các lựa chọn cạnh nhau rồi tự quyết. `duy-skill` ra đời từ đó, và repo này để mình đổi máy cũng không phải làm lại từ đầu.

## Skill này giúp gì

| Khi chưa có | Khi có `duy-skill` |
| --- | --- |
| Phải nhớ hơn 40 tên, như `/mattpocock-skills:improve-codebase-architecture` | Chỉ nhớ `/duy-skill` |
| Hai plugin cùng có skill cho một việc, không biết khác nhau ở đâu | Bảy việc trùng được so sánh sẵn: hợp khi nào, xong được gì |
| Claude tự gọi skill, bạn không biết còn lựa chọn khác | Claude bày đủ lựa chọn rồi chờ bạn |
| Skill chạy xong, không biết nên làm gì tiếp | Claude báo việc gì đã xong và gợi ý bước kế tiếp |

## Cài đặt

Cần có sẵn [Claude Code](https://code.claude.com/docs/en/setup) và [Git](https://git-scm.com/downloads).

**Windows (PowerShell)**

```powershell
git clone https://github.com/duymk123/duy-skill.git
cd duy-skill
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

**macOS, Linux**

```bash
git clone https://github.com/duymk123/duy-skill.git
cd duy-skill
bash install.sh
```

Mở một phiên Claude Code mới rồi gõ `/duy-skill`.

> [!NOTE]
> Script cài cả Superpowers và Matt Pocock nếu máy chưa có, bỏ qua plugin đã cài, và lưu bản `duy-skill` cũ thành file `.bak` trước khi thay. Chạy lại nhiều lần cũng không sao.

<details>
<summary>Cài bằng tay, không dùng script</summary>
<br>

Gõ trong Claude Code:

```
/plugin marketplace add anthropics/claude-plugins-official
/plugin install superpowers@claude-plugins-official
/plugin install mattpocock-skills@claude-plugins-official
```

Sau đó chép thư mục `skills/duy-skill` vào `~/.claude/skills/` (trên Windows là `%USERPROFILE%\.claude\skills\`).

</details>

## Cách dùng

### Mở menu, chọn dần

<p align="center">
  <img src="assets/steps.png" alt="Ba bước: chọn nhóm Sửa lỗi, chọn đầu việc 4.1, rồi chọn giữa systematic-debugging và diagnosing-bugs" width="100%">
</p>

Đầu việc chỉ có một skill thì chọn việc là chạy luôn. Đầu việc có nhiều skill thì Claude hiện bảng so sánh và chờ bạn.

### Nói luôn việc cần làm

```
/duy-skill API lúc lỗi lúc không
```

Claude bỏ qua menu, chỉ hiện những skill hợp với yêu cầu:

| Số | Skill | Plugin | Vì sao hợp | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 4.1B | `diagnosing-bugs` | Matt Pocock | Lỗi chập chờn, khó tái hiện | Một lệnh tái hiện lỗi, bản sửa kèm test chống tái phát |
| 4.1A | `systematic-debugging` | Superpowers | Cần tìm nguyên nhân gốc trước khi sửa | Nguyên nhân gốc trước, bản sửa sau |

Gõ `4.1B`, skill chạy với đúng yêu cầu ban đầu, bạn không phải viết lại.

### Gõ tắt khi đã quen

| Gõ | Kết quả |
| --- | --- |
| `/duy-skill 4` hoặc `/duy-skill sửa lỗi` | Mở thẳng nhóm Sửa lỗi |
| `/duy-skill 4.1B API lúc lỗi lúc không` | Chạy thẳng skill đã chọn |
| `/duy-skill handoff là gì` | Giải thích một skill, không chạy |
| `/duy-skill trùng nhau` | Xem mọi việc mà hai plugin cùng làm được |
| `/duy-skill quy trình` | Xem thứ tự gọi skill cho cả một việc lớn |
| `/duy-skill tất cả` | Xem cả sáu nhóm |

Khi menu đang mở, `0` là quay lại, `menu` là về đầu.

> [!TIP]
> Đặt `/duy-skill` ở đầu tin nhắn để chắc chắn menu hiện ra. Viết ở cuối câu thì Claude đọc câu rồi mới quyết định có mở menu hay không.

## Danh mục skill

40 skill, chia theo việc bạn cần làm. Bấm vào từng nhóm để xem.

<details>
<summary><b>1. Tìm hiểu, đọc tài liệu</b> · 6 đầu việc</summary>
<br>

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 1.1 | Quét tài liệu thư viện, API, chuẩn kỹ thuật | | `research` | File Markdown có trích nguồn |
| 1.2 | Tìm chỗ kiến trúc yếu, khó sửa, khó test | | `improve-codebase-architecture` \* | Báo cáo HTML các chỗ nên cải thiện |
| 1.3 | Thống nhất thuật ngữ, ghi quyết định kiến trúc | | `domain-modeling` | `GLOSSARY.md` và ADR trong `docs/adr/` |
| 1.4 | Học khái niệm, công nghệ mới | | `teach` \* | Bài học HTML và tiến độ học |
| 1.5 | Claude vừa trả lời khó hiểu | | `wait-what` \* | Lời giải thích lại, đơn giản hơn |
| 1.6 | Hiểu hệ thống đang chạy thế nào | | | Không cần skill: Claude đọc và giải thích trực tiếp; repo có `.codegraph/` thì dùng CodeGraph |

</details>

<details>
<summary><b>2. Làm rõ ý tưởng, lên kế hoạch</b> · 6 đầu việc</summary>
<br>

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 2.1 | Làm rõ ý tưởng, chốt thiết kế | `brainstorming` | `grill-with-docs` \*, `grill-me` \* | Xem bảng so sánh, hoặc gõ 2.1 |
| 2.2 | Lên kế hoạch từ yêu cầu đã rõ | `writing-plans` | `to-spec` \*, `to-tickets` \* | Xem bảng so sánh, hoặc gõ 2.2 |
| 2.3 | Thử nhanh giao diện hoặc logic trước khi chốt | | `prototype` | Code nháp trả lời một câu hỏi thiết kế |
| 2.4 | Thiết kế interface, ranh giới module | | `codebase-design` | Module gọn, dễ test |
| 2.5 | Câu trả lời nằm ở người khác | | `to-questionnaire` \* | File câu hỏi để gửi cho họ |
| 2.6 | Dự án quá lớn, chưa thấy đường đi | | `wayfinder` \* | Bản đồ các quyết định cần chốt |

</details>

<details>
<summary><b>3. Viết code</b> · 4 đầu việc</summary>
<br>

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 3.1 | Viết tính năng theo kiểu test trước | `test-driven-development` | `tdd` | Xem bảng so sánh, hoặc gõ 3.1 |
| 3.2 | Làm theo kế hoạch hoặc ticket đã có | `executing-plans`, `subagent-driven-development` | `implement` \*, `implement-spec` \* | Xem bảng so sánh, hoặc gõ 3.2 |
| 3.3 | Tách việc mới khỏi code đang dở | `using-git-worktrees` | | Thư mục làm việc riêng trên nhánh riêng |
| 3.4 | Nhiều việc độc lập cùng lúc | `dispatching-parallel-agents` | | Mỗi việc một agent riêng |

</details>

<details>
<summary><b>4. Sửa lỗi</b> · 2 đầu việc</summary>
<br>

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 4.1 | Bug, test fail, hành vi lạ | `systematic-debugging` | `diagnosing-bugs` | Xem bảng so sánh, hoặc gõ 4.1 |
| 4.2 | Nhiều issue, PR từ người khác dồn về | | `triage` \* | Issue được phân loại, cái đủ rõ sẵn sàng giao cho agent |

</details>

<details>
<summary><b>5. Kiểm tra, review, bàn giao</b> · 7 đầu việc</summary>
<br>

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 5.1 | Chắc chắn đã xong thật trước khi commit | `verification-before-completion` | | Kết quả chạy lệnh thật |
| 5.2 | Review code | `requesting-code-review` | `code-review` | Xem bảng so sánh, hoặc gõ 5.2 |
| 5.3 | Xử lý góp ý review nhận được | `receiving-code-review` | | Góp ý được kiểm chứng trước khi sửa |
| 5.4 | Code xong, chọn merge, mở PR hay giữ nhánh | `finishing-a-development-branch` | | Chạy lại toàn bộ test, rồi hỏi bạn chọn |
| 5.5 | Viết mô tả PR | | `pr` | Mô tả ngắn kèm bằng chứng trước và sau |
| 5.6 | Chuyển việc sang thư mục, công cụ hoặc người khác | | `handoff` \* | File tóm tắt trong thư mục tạm của máy |
| 5.7 | Rút kinh nghiệm sau một phiên | | `retro` \* | Đề xuất cải thiện môi trường cho agent, không sửa code |

</details>

<details>
<summary><b>6. Cài đặt, viết skill</b> · 5 đầu việc</summary>
<br>

| Số | Đầu việc | Superpowers | Matt Pocock | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 6.1 | Lần đầu dùng Matt Pocock trong một repo | | `setup-matt-pocock-skills` \* | Cấu hình nơi lưu ticket, nhãn và tài liệu |
| 6.2 | Bước chỉ người làm được: tạo key, secret, bấm dashboard | | `wizard` | Script bash dẫn đi từng bước |
| 6.3 | Viết skill hoặc hướng dẫn cho agent | `writing-skills` | `writing-for-agents` | Xem bảng so sánh, hoặc gõ 6.3 |
| 6.4 | Phiên Superpowers chạy sai, lâu hoặc tốn | `diagnosing-superpowers` | | Báo cáo chuyện gì đã xảy ra, có dẫn chứng |
| 6.5 | Chưa biết chọn skill Matt Pocock nào | | `ask-matt` \* | Gợi ý skill trong bộ Matt Pocock |

</details>

**Dấu \*** là skill chỉ người dùng gọi được, Claude không gọi thay. Khi bạn chọn skill này, Claude soạn sẵn lệnh để bạn sao chép và gửi.

## Hai plugin trùng việc, chọn bên nào

| Việc | Chọn Superpowers khi | Chọn Matt Pocock khi |
| --- | --- | --- |
| **2.1** Làm rõ ý tưởng | Chưa rõ làm thế nào, muốn xem các phương án<br>`brainstorming` | Muốn bị hỏi xoáy từng quyết định<br>`grill-with-docs` \* khi có repo, `grill-me` \* khi không có |
| **2.2** Lên kế hoạch | Cần kế hoạch từng bước<br>`writing-plans` | Việc kéo qua nhiều phiên, cần spec và ticket<br>`to-spec` \*, `to-tickets` \* |
| **3.1** Viết test trước | Muốn bắt tay vào viết test rồi code<br>`test-driven-development` | Muốn chốt trước là test ở đâu<br>`tdd` |
| **3.2** Làm theo kế hoạch hoặc ticket | Đã có kế hoạch<br>`executing-plans` nhanh và rẻ, `subagent-driven-development` kỹ hơn | Đã có ticket hoặc spec<br>`implement` \* cho một ticket, `implement-spec` \* cho cả spec |
| **4.1** Sửa bug | Bug thường, test fail, hành vi lạ<br>`systematic-debugging` | Lúc bị lúc không, chậm dần, trước chạy được giờ hỏng<br>`diagnosing-bugs` |
| **5.2** Review code | Vừa làm xong, muốn tìm lỗi<br>`requesting-code-review` | Có spec hoặc issue để đối chiếu<br>`code-review` |
| **6.3** Viết cho agent | Tạo hoặc sửa skill<br>`writing-skills` | Viết `CLAUDE.md`, `AGENTS.md`<br>`writing-for-agents` |

## Quy trình gợi ý

| Tình huống | Gọi lần lượt |
| --- | --- |
| **Tính năng vừa**, gọn trong một phiên | `brainstorming` → `writing-plans` → `executing-plans` → `finishing-a-development-branch` |
| **Tính năng lớn**, nhiều phiên | `grill-with-docs` \* → `to-spec` \* → `to-tickets` \* → `implement` \* từng ticket → `pr` → `retro` \* |
| **Dự án mới** còn mù mờ | `wayfinder` \* → `to-spec` \* → `to-tickets` \* → `implement` \* |
| **Sửa bug** | `systematic-debugging` → `test-driven-development` → `verification-before-completion` |
| **Nhận một repo lạ** | Hỏi thẳng Claude → `domain-modeling` → `improve-codebase-architecture` \* |
| **Dùng công nghệ chưa quen** | `research` → `brainstorming` hoặc `grill-with-docs` \* |

## Hỏi đáp

<details>
<summary><b>Đổi máy thì có phải làm lại không?</b></summary>
<br>

Không. Clone repo này về máy mới rồi chạy script cài, bạn có lại cả hai plugin và `/duy-skill`.

</details>

<details>
<summary><b>Gõ <code>/duy-skill</code> mà không thấy lệnh?</b></summary>
<br>

Mở một phiên Claude Code mới. Nếu vẫn không thấy, kiểm tra xem đã có file `~/.claude/skills/duy-skill/SKILL.md` chưa, rồi chạy lại script cài.

</details>

<details>
<summary><b>Chỉ cài một trong hai plugin có dùng được không?</b></summary>
<br>

Được. Menu vẫn hiện đủ. Nếu bạn chọn skill của plugin chưa cài, Claude sẽ nói rõ và hỏi bạn muốn chọn skill khác hay làm trực tiếp.

</details>

<details>
<summary><b>Cài xong thì Claude có còn tự gọi skill không?</b></summary>
<br>

Còn, khi bạn chat bình thường. `duy-skill` chỉ bắt Claude chờ bạn chọn từ lúc bạn gõ lệnh.

</details>

<details>
<summary><b>Skill của Matt Pocock báo thiếu cấu hình?</b></summary>
<br>

Một số skill như `to-spec`, `to-tickets`, `triage` cần biết bạn lưu ticket và tài liệu ở đâu. Chạy `/mattpocock-skills:setup-matt-pocock-skills` một lần trong mỗi repo.

</details>

<details>
<summary><b>Plugin ra bản mới, đổi tên skill thì sao?</b></summary>
<br>

Danh mục đã được đối chiếu với Superpowers 7.0.2, 7.1.0 và Matt Pocock 1.3.1, 1.3.2. Bản mới hơn nếu đổi tên thì sửa bảng trong `skills/duy-skill/SKILL.md`.

</details>

## Cập nhật và gỡ cài đặt

**Cập nhật:** chạy `git pull` trong thư mục repo, rồi chạy lại script cài.

**Gỡ:** xóa thư mục `~/.claude/skills/duy-skill`. Hai plugin vẫn giữ nguyên; muốn gỡ luôn thì gõ `/plugin` trong Claude Code.

## Cấu trúc repo

```
duy-skill/
├── README.md
├── install.ps1                  cài trên Windows
├── install.sh                   cài trên macOS, Linux
├── assets/                      ảnh trong README
└── skills/duy-skill/SKILL.md    toàn bộ nội dung skill
```

## Ghi công

`duy-skill` chỉ là menu, không chứa mã của hai plugin. Các skill là công sức của:

- **[Superpowers](https://github.com/obra/superpowers)**, tác giả Jesse Vincent
- **[Matt Pocock's Skills](https://github.com/mattpocock/skills)**, tác giả Matt Pocock

Thấy menu thiếu hoặc sai chỗ nào, bạn mở [issue](https://github.com/duymk123/duy-skill/issues) giúp mình nhé.
