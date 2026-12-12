# Agent Skills & Rules Sync

用于在不同电脑之间同步 Antigravity / Agent 的全局 Skills 与自定义规则插件（已自动解引用软链接，且已排除本地密钥与缓存）。

## 包含内容

- `gemini-config-skills/` -> `~/.gemini/config/skills/`
- `gemini-skills/` -> `~/.gemini/skills/`
- `agents-skills/` -> `~/.agents/skills/`
- `plugins/core-collaboration-principles/` -> `~/.gemini/config/plugins/core-collaboration-principles/`

## 在新电脑上还原

```bash
git clone <你的仓库地址> agent-skills-sync
cd agent-skills-sync
bash install.sh
```

> 官方市场插件（如 Chrome DevTools、Google Drive/Docs/Slides、Gemini API 等）与 MCP 本地密钥请在新电脑的 Antigravity Plugins Manager 中重新安装和授权。
