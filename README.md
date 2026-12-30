# duy-skill

Một lệnh duy nhất, `/duy-skill`, để chọn đúng skill cho việc đang làm trong Claude Code.

Bạn chọn đầu việc, xem các skill làm được việc đó của hai plugin **Superpowers** và **Matt Pocock**, rồi tự quyết định dùng cái nào. Claude không chọn thay.

## Về tôi

Chào, mình là Duy. Mình làm về dữ liệu và phân tích, hằng ngày dùng BigQuery, Google Cloud và Python. Ngoài công việc, mình tự làm các dự án AI và robotics, như mô phỏng cánh tay robot và trợ lý AI chạy trên thiết bị.

`duy-skill` sinh ra từ một chuyện rất đời thường: cài nhiều skill quá thì không nhớ nổi.

## Vì sao có skill này

Superpowers và Matt Pocock cộng lại có hơn 40 skill. Dùng cả hai thì gặp ba vấn đề:

- **Không nhớ tên.** Biết mình cần review code, nhưng không nhớ gõ lệnh gì.
- **Trùng việc.** Có 7 đầu việc mà cả hai plugin đều có skill, mỗi bên làm một kiểu.
- **Claude tự chọn.** Claude có thể tự gọi một skill mà bạn không biết còn lựa chọn khác.

`duy-skill` gom 40 skill vào 6 nhóm việc, đặt hai plugin cạnh nhau, ghi rõ mỗi skill hợp khi nào và xong thì được gì.

## Cài đặt

Cần có sẵn [Claude Code](https://code.claude.com/docs/en/setup) và Git.

Bấm nút **Code** ở đầu trang repo này, sao chép link, rồi thay vào chỗ `<link-repo>` bên dưới.

**Windows (PowerShell)**

```powershell
git clone <link-repo> duy-skill
cd duy-skill
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

**macOS, Linux**

```bash
git clone <link-repo> duy-skill
cd duy-skill
bash install.sh
```

Script làm ba việc, chạy lại nhiều lần cũng không sao:

1. Cài Superpowers và Matt Pocock từ marketplace `claude-plugins-official`, bỏ qua plugin đã có.
2. Chép skill vào `~/.claude/skills/duy-skill/`.
3. Nếu máy đã có bản `duy-skill` khác, lưu bản cũ thành file `.bak` trước khi thay.

Mở phiên Claude Code mới, gõ `/duy-skill` là dùng được.

<details>
<summary>Cài bằng tay, không dùng script</summary>

Trong Claude Code:

```
/plugin marketplace add anthropics/claude-plugins-official
/plugin install superpowers@claude-plugins-official
/plugin install mattpocock-skills@claude-plugins-official
```

Sau đó chép thư mục `skills/duy-skill` vào `~/.claude/skills/`.

</details>

## Cách dùng

### Mở menu rồi chọn dần

```
/duy-skill
```

1. **Chọn nhóm**, ví dụ `4` là Sửa lỗi.
2. **Chọn đầu việc**, ví dụ `4.1`. Hai plugin nằm ở hai cột cạnh nhau.
3. **Chọn skill.** Việc có nhiều skill thì Claude hiện bảng so sánh và chờ bạn. Việc chỉ có một skill thì chạy luôn.

### Nói luôn việc cần làm

```
/duy-skill API lúc lỗi lúc không
```

Claude bỏ qua menu và chỉ hiện các skill hợp với yêu cầu đó:

| Số | Skill | Plugin | Hợp khi | Xong thì được gì |
| --- | --- | --- | --- | --- |
| 4.1A | `systematic-debugging` | Superpowers | Bug thường, test fail, hành vi lạ | Nguyên nhân gốc trước, bản sửa sau |
| 4.1B | `diagnosing-bugs` | Matt Pocock | Bug khó: lúc bị lúc không, chậm dần | Một lệnh tái hiện lỗi, bản sửa kèm test chống tái phát |

Gõ `4.1B` là chạy với đúng yêu cầu ban đầu, không phải viết lại.

### Gõ tắt khi đã quen

| Gõ | Kết quả |
| --- | --- |
| `/duy-skill 4` hoặc `/duy-skill sửa lỗi` | Mở thẳng nhóm Sửa lỗi |
| `/duy-skill 4.1B API lúc lỗi lúc không` | Chạy thẳng skill đã chọn |
| `/duy-skill handoff là gì` | Giải thích skill, không chạy |
| `/duy-skill trùng nhau` | Xem mọi đầu việc có skill ở cả hai plugin |
| `/duy-skill quy trình` | Xem thứ tự gọi skill cho một việc lớn |
| `/duy-skill tất cả` | Xem cả 6 bảng |

Trong menu, `0` là quay lại, `menu` là về đầu.

> **Mẹo:** đặt `/duy-skill` ở đầu tin nhắn để chắc chắn menu hiện ra. Viết ở cuối câu, như `tôi cần tìm hiểu hệ thống này /duy-skill`, thì Claude đọc câu rồi mới quyết định có mở menu hay không.

## Có gì trong menu

| Nhóm | Superpowers | Matt Pocock |
| --- | --- | --- |
| 1. Tìm hiểu, đọc tài liệu | | `research`, `improve-codebase-architecture` \*, `domain-modeling`, `teach` \*, `wait-what` \* |
| 2. Làm rõ ý tưởng, lên kế hoạch | `brainstorming`, `writing-plans` | `grill-with-docs` \*, `grill-me` \*, `to-spec` \*, `to-tickets` \*, `prototype`, `codebase-design`, `to-questionnaire` \*, `wayfinder` \* |
| 3. Viết code | `test-driven-development`, `executing-plans`, `subagent-driven-development`, `using-git-worktrees`, `dispatching-parallel-agents` | `tdd`, `implement` \*, `implement-spec` \* |
| 4. Sửa lỗi | `systematic-debugging` | `diagnosing-bugs`, `triage` \* |
| 5. Kiểm tra, review, bàn giao | `verification-before-completion`, `requesting-code-review`, `receiving-code-review`, `finishing-a-development-branch` | `code-review`, `pr`, `handoff` \*, `retro` \* |
| 6. Cài đặt, viết skill | `writing-skills`, `diagnosing-superpowers` | `setup-matt-pocock-skills` \*, `wizard`, `writing-for-agents`, `ask-matt` \* |

**Dấu \*** là skill chỉ người dùng gọi được. Chọn skill này thì Claude soạn sẵn lệnh, bạn sao chép và gửi.

### Bảy đầu việc trùng nhau

| Đầu việc | Superpowers | Matt Pocock |
| --- | --- | --- |
| 2.1 Làm rõ ý tưởng | `brainstorming` | `grill-with-docs` \*, `grill-me` \* |
| 2.2 Lên kế hoạch | `writing-plans` | `to-spec` \*, `to-tickets` \* |
| 3.1 Viết test trước | `test-driven-development` | `tdd` |
| 3.2 Làm theo kế hoạch hoặc ticket | `executing-plans`, `subagent-driven-development` | `implement` \*, `implement-spec` \* |
| 4.1 Sửa bug | `systematic-debugging` | `diagnosing-bugs` |
| 5.2 Review code | `requesting-code-review` | `code-review` |
| 6.3 Viết skill, hướng dẫn cho agent | `writing-skills` | `writing-for-agents` |

## Cần biết

- **Lần đầu dùng Matt Pocock trong một repo**, chạy `/mattpocock-skills:setup-matt-pocock-skills` một lần để khai báo nơi lưu ticket và tài liệu.
- **Ngoài `/duy-skill`**, Claude vẫn có thể tự gọi các skill không có dấu \*. Skill này chỉ bắt Claude chờ bạn chọn từ lúc bạn gõ lệnh.
- **Phiên bản đã đối chiếu:** Superpowers 7.0.2 và 7.1.0, Matt Pocock 1.3.1 và 1.3.2. Bản mới hơn có thể đổi tên skill; khi đó sửa bảng trong `skills/duy-skill/SKILL.md`.

## Cập nhật

```
git pull
```

rồi chạy lại script cài đặt.

## Cấu trúc repo

```
duy-skill/
├── README.md
├── install.ps1                  cài trên Windows
├── install.sh                   cài trên macOS, Linux
└── skills/duy-skill/SKILL.md    toàn bộ nội dung skill
```

## Ghi công

`duy-skill` chỉ là menu, không chứa mã của hai plugin. Các skill thuộc về tác giả của chúng:

- [Superpowers](https://github.com/obra/superpowers) của Jesse Vincent
- [Matt Pocock's Skills](https://github.com/mattpocock/skills) của Matt Pocock

Nội dung menu do Duy đặt yêu cầu và viết cùng Claude.
