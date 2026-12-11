# Ocean Stack

Plugin chứa skill cá nhân của Duong Nguyen (`thehunzter`). Dùng lại trên các project của anh, không phải Fashion-AI.

Khi đã quen workflow của mình, chạy `/automate-me` hoặc thêm skill vào `skills/` khi học được thói quen mới.

Nguồn sự thật: `skills/<name>/SKILL.md`. Sửa ở đó, rồi chạy `scripts/sync-github-skills.sh` trước khi commit (làm mới symlink ở `.github/skills/` và `.agents/skills/`).

## Cursor

Test local: copy (hoặc clone) repo này vào `~/.cursor/plugins/local/ocean-stack`. Reload (`Developer: Reload Window`), mở **Customize**, kiểm tra **Ocean Stack**.

Project mới: **Customize** → **Import** / **Add plugin** từ `https://github.com/thehunzter/ocean-stack`. Chọn scope project hoặc user. Repo private: Cursor cần quyền GitHub.

Gọi `/ocean-mode` từ menu `/` (lead, tối đa một implementer, không fan-out mặc định). Skill `/architecture`: types và shape. Skill `/clean-architecture-kmp`: layer KMP. Skill `/create-skill`: viết SKILL.md mới. Skill `/build-feature`: một feature.

## Claude Code

Không có Cursor-only tools trong plugin này.

```
/plugin marketplace add thehunzter/ocean-stack
/plugin install ocean-stack@ocean-stack
```

Claude Code thêm prefix plugin, nên `/ocean-mode` thành `/ocean-stack:ocean-mode`. Repo private: cần quyền GitHub.

## GitHub Copilot

Không có Copilot marketplace. Copilot coding agent đọc skill trong repo tại `.github/skills/` (symlink tới `skills/`). Cũng đọc `.claude/skills/` và `.agents/skills/`. Không đọc `.cursor/skills`.

Trong project khác (GitHub CLI 2.90+):

```
gh skill install thehunzter/ocean-stack --all
```

Hoặc copy/symlink từng `skills/<name>` vào `.github/skills/<name>` của project. Gọi skill bằng mô tả hoặc tên, ví dụ ocean-mode.

## Devin

Kết nối repo này với Devin. Skill nằm ở `.agents/skills/` (symlink tới `skills/`). Gọi `@skills:ocean-mode` hoặc `@skills:build-feature`.

`/build-feature` chạy dưới `/goal`, lead dùng SWE-2.1 (`swe`, free trên Devin Desktop/CLI gói Pro, Max, Teams). Việc phụ giao cho subagent `ocean-stack:fast-helper` (`agents/fast-helper.md`, model `sonnet`, tốn quota). Hết quota thì chuyển sang `ocean-stack:free-helper` (`agents/free-helper.md`, model `swe`). Subagent của plugin chỉ load trên Devin Desktop và Devin CLI; `model` trong `agents/` là tên model của Devin.

Muốn bản local cho Devin CLI: copy hoặc symlink vào `.devin/skills/` (trong project) hoặc `~/.config/devin/skills/`.

## Thêm skill mới

Tạo `skills/ten-skill/SKILL.md` (folder name = `name`):

```yaml
---
name: ten-skill
description: Mô tả skill và khi nào dùng.
---
```

Chạy `scripts/sync-github-skills.sh`. Commit, push. Prompt: `skills/create-skill/references/prompting.md`.
