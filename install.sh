#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

mkdir -p "$HOME/.gemini/config/skills"
mkdir -p "$HOME/.gemini/config/plugins"
mkdir -p "$HOME/.gemini/skills"
mkdir -p "$HOME/.agents/skills"

echo "同步 ~/.gemini/config/skills/ ..."
rsync -a "$REPO_DIR/gemini-config-skills/" "$HOME/.gemini/config/skills/"

echo "同步 ~/.gemini/skills/ ..."
rsync -a "$REPO_DIR/gemini-skills/" "$HOME/.gemini/skills/"

echo "同步 ~/.agents/skills/ ..."
rsync -a "$REPO_DIR/agents-skills/" "$HOME/.agents/skills/"

echo "同步自定义插件 core-collaboration-principles ..."
rsync -a "$REPO_DIR/plugins/core-collaboration-principles/" "$HOME/.gemini/config/plugins/core-collaboration-principles/"

echo "完成！请重启 Antigravity 以加载最新配置。"
