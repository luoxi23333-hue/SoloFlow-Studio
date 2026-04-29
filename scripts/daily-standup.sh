#!/bin/bash
# ============================================================
# 每日晨会脚本 — 一键获取今日所需信息
# 运行: ./scripts/daily-standup.sh | hermes chat -q "$(cat)"
# ============================================================

VAULT="${OBSIDIAN_VAULT_PATH:-$HOME/Documents/Obsidian Vault}"
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
DATA_DIR="$PROJECT_DIR/data"
IP_FILE="$PROJECT_DIR/IP_PROFILE.md"

echo "🌅 一人公司 · 每日晨会报告"
echo "=============================="
echo ""

# 1. 检查 IP 档案
if [ -f "$IP_FILE" ]; then
    echo "✅ IP 档案已就绪"
else
    echo "⚠️  IP 档案未找到 — 请先创建 IP_PROFILE.md"
fi
echo ""

# 2. 检查内容日历
if [ -f "$DATA_DIR/content-calendar.md" ]; then
    echo "📋 内容日历概览:"
    grep "^|" "$DATA_DIR/content-calendar.md" | head -10
else
    echo "📋 暂无内容日历"
fi
echo ""

# 3. 待处理灵感
PENDING_COUNT=$(find "$DATA_DIR/idea-board/pending" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')
if [ "$PENDING_COUNT" -gt 0 ]; then
    echo "💡 待处理灵感数: $PENDING_COUNT"
    echo "  最近灵感:"
    ls -t "$DATA_DIR/idea-board/pending/"*.md 2>/dev/null | head -5 | while read f; do
        echo "   - $(basename "$f" .md)"
    done
else
    echo "💡 暂无待处理灵感"
fi
echo ""

# 4. 检查 Obsidian 连通性
if [ -d "$VAULT/灵感库" ]; then
    echo "🔗 Obsidian 灵感库: ✅ 已连接 ($VAULT/灵感库)"
else
    echo "🔗 Obsidian 灵感库: ⏳ 未找到 (不强制，使用本地文件)"
fi
echo ""

# 5. 近期发布检查
if [ -f "$DATA_DIR/content-calendar.md" ]; then
    UPCOMING=$(grep "📋\|✍️\|🎬\|🎞️" "$DATA_DIR/content-calendar.md" | head -5)
    if [ -n "$UPCOMING" ]; then
        echo "🎯 近期待完成:"
        echo "$UPCOMING"
    fi
fi
echo ""
echo "=============================="
echo "💬 今天要做什么？"
echo "  A) 开始新的内容管线"
echo "  B) 数据复盘"
echo "  C) 灵感碰撞"
echo "  D) 趋势扫描"
echo "  E) 查看/修改内容日历"
echo "  F) 自定义"
