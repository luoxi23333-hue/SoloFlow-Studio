#!/bin/bash
# ============================================================
# 一键安装脚本 — 将一人公司系统安装到 Hermes skills
# ============================================================

set -e

HERMES_HOME="${HERMES_HOME:-$HOME/.hermes}"
SKILLS_DIR="$HERMES_HOME/skills/one-person-creator-studio"
PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"

echo "🎬 安装 One-Person Creator Studio → Hermes Skills"
echo "=============================="

# 1. 检查 Hermes 是否已安装
if [ ! -d "$HERMES_HOME" ]; then
    echo "⚠️  Hermes Agent 未安装"
    echo "   请先安装: curl -fsSL https://raw.githubusercontent.com/NousResearch/hermes-agent/main/scripts/install.sh | bash"
    exit 1
fi
echo "✅ Hermes Agent 已安装 ($HERMES_HOME)"

# 2. 创建 skills 目录
mkdir -p "$SKILLS_DIR"
echo "✅ Skills 目录已创建 ($SKILLS_DIR)"

# 3. 复制角色技能
echo ""
echo "📦 正在安装 8 个 AI 员工..."
cp -r "$PROJECT_DIR/roles/trend-researcher" "$SKILLS_DIR/"
cp -r "$PROJECT_DIR/roles/idea-board" "$SKILLS_DIR/"
cp -r "$PROJECT_DIR/roles/content-strategist" "$SKILLS_DIR/"
cp -r "$PROJECT_DIR/roles/director-storyboard" "$SKILLS_DIR/"
cp -r "$PROJECT_DIR/roles/copywriter" "$SKILLS_DIR/"
cp -r "$PROJECT_DIR/roles/editor-post-production" "$SKILLS_DIR/"
cp -r "$PROJECT_DIR/roles/data-analyst" "$SKILLS_DIR/"
cp -r "$PROJECT_DIR/roles/growth-operator" "$SKILLS_DIR/"
cp -r "$PROJECT_DIR/roles/ceo-orchestrator" "$SKILLS_DIR/"
echo "✅ 8 个 AI 员工已安装"

# 4. 创建 data 目录
mkdir -p "$PROJECT_DIR/data/idea-board/pending"
mkdir -p "$PROJECT_DIR/data/idea-board/adopted"
mkdir -p "$PROJECT_DIR/data/idea-board/archived"
mkdir -p "$PROJECT_DIR/data/idea-board/references"

# 5. 初始化灵感库索引
if [ ! -f "$PROJECT_DIR/data/idea-board/INDEX.md" ]; then
    cat > "$PROJECT_DIR/data/idea-board/INDEX.md" << 'INDEX'
# 灵感总索引

## 待定区 (Pending)
| 灵感 | 日期 | 优先级 | 来源 |
|------|------|--------|------|

## 已采纳 (Adopted)
| 灵感 | 日期 | 状态 | 内容链接 |
|------|------|------|---------|

## 存档 (Archived)
| 灵感 | 日期 | 原因 |
|------|------|------|
INDEX
    echo "✅ 灵感库已初始化"
fi

# 6. 初始化内容日历
if [ ! -f "$PROJECT_DIR/data/content-calendar.md" ]; then
    cat > "$PROJECT_DIR/data/content-calendar.md" << 'CALENDAR'
# 内容日历

> 状态: 💡 灵感 → 📋 策划 → ✍️ 写稿 → 🎬 拍摄中 → 🎞️ 剪辑中 → ✅ 已发布
CALENDAR
    echo "✅ 内容日历已初始化"
fi

# 7. 复制 IP_PROFILE 模板（如果不存在）
if [ ! -f "$PROJECT_DIR/IP_PROFILE.md" ]; then
    cp "$PROJECT_DIR/IP_PROFILE.template.md" "$PROJECT_DIR/IP_PROFILE.md"
    echo ""
    echo "📝 IP_PROFILE.md 模板已创建"
    echo "   请编辑: $PROJECT_DIR/IP_PROFILE.md"
fi

# 8. 给脚本加执行权限
chmod +x "$PROJECT_DIR/scripts/"*.sh
echo "✅ 脚本执行权限已设置"

echo ""
echo "=============================="
echo "🎉 安装完成!"
echo ""
echo "下一步:"
echo "  1. 编辑 IP_PROFILE.md:  vim $PROJECT_DIR/IP_PROFILE.md"
echo "  2. 启动: hermes -s one-person-creator-studio/ceo-orchestrator"
echo ""
echo "或加载单个员工:"
echo "  hermes -s one-person-creator-studio/trend-researcher"
echo "  hermes -s one-person-creator-studio/copywriter"
echo "  hermes -s one-person-creator-studio/idea-board"
echo ""
echo "脚本工具:"
echo "  ./scripts/daily-standup.sh     — 每日晨会"
echo "  ./scripts/content-pipeline.sh  — 内容生产管线"
echo "  ./scripts/sync-to-obsidian.sh  — 同步到 Obsidian"
