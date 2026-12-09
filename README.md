# Ocean Stack

Plugin Cursor / Grok Build chứa skill cá nhân của Duong Nguyen (`thehunzter`). Dùng lại trên các project của anh, không phải Fashion-AI.

Khi đã quen workflow của mình, chạy `/automate-me` hoặc thêm skill vào `skills/` khi học được thói quen mới.

## 1. Test local

Copy (hoặc clone) repo này vào:

```
~/.cursor/plugins/local/ocean-stack
```

Cần có:

```
~/.cursor/plugins/local/ocean-stack/
  .cursor-plugin/plugin.json
  skills/ocean-mode/SKILL.md
  README.md
```

Reload Cursor (`Developer: Reload Window`), rồi mở **Customize** và kiểm tra plugin **Ocean Stack** cùng skill `/ocean-mode`.

## 2. Cài vào project mới từ GitHub

1. Mở project trong Cursor.
2. Mở **Customize** trên sidebar.
3. **Import** / **Add plugin** từ repo: `https://github.com/thehunzter/ocean-stack`
4. Chọn scope project (hoặc user) rồi Install.

Repo private: Cursor cần quyền GitHub tới `thehunzter/ocean-stack`.

## 3. Gọi `/ocean-mode`

Trong chat, chọn `/ocean-mode` từ menu `/` rồi gõ task. Skill `/architecture`: thiết kế types, signatures, module boundaries trước khi viết code. Skill `/clean-architecture-kmp`: đặt code KMP vào domain / data / presentation. Skill `/create-skill`: viết SKILL.md mới theo house style Ocean Stack.

## 4. Thêm skill mới

Tạo thư mục dưới `skills/`:

```
skills/ten-skill/SKILL.md
```

Frontmatter bắt buộc:

```yaml
---
name: ten-skill
description: Mô tả skill và khi nào dùng.
---
```

Commit, push. Reload plugin (hoặc refresh marketplace) để skill mới hiện trong `/`. Cách viết prompt: `skills/create-skill/references/prompting.md`.
