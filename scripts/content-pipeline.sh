#!/bin/bash
# ============================================================
# 完整内容生产管线
# 一键生成从选题到发布的完整流程
# ============================================================

PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
IP_FILE="$PROJECT_DIR/IP_PROFILE.md"

echo "🎬 一人公司 · 完整内容生产管线启动"
echo "=============================="

# 检查 IP 档案
if [ ! -f "$IP_FILE" ]; then
    echo "❌ 请先创建 IP_PROFILE.md"
    echo "   cp IP_PROFILE.template.md IP_PROFILE.md"
    exit 1
fi

echo "✅ IP 档案已加载"
echo ""
echo "请选择生产方式:"
echo "  1) 从灵感库选题"
echo "  2) 从热点趋势选题"
echo "  3) 自定义选题"
echo "  4) 从 Obsidian 灵感库选题"
echo ""
read -p "选择 (1-4): " CHOICE

case $CHOICE in
    1)
        echo "📂 打开灵感库中..."
        ls -t "$PROJECT_DIR/data/idea-board/pending/"*.md 2>/dev/null | head -10
        echo ""
        echo "💡 请指定灵感标题（或输入新的选题）"
        ;;
    2)
        echo "📡 建议先加载趋势研究员 skill 扫描热点"
        echo "   hermes -s trend-researcher"
        echo ""
        echo "💡 请指定要做的选题"
        ;;
    3)
        echo "💡 请输入你的选题:"
        read -p "> " TOPIC
        echo "选题: $TOPIC"
        ;;
    4)
        VAULT="${OBSIDIAN_VAULT_PATH:-$HOME/Documents/Obsidian Vault}"
        if [ -d "$VAULT/灵感库/待定区" ]; then
            echo "📂 Obsidian 灵感库中:"
            ls "$VAULT/灵感库/待定区/"*.md 2>/dev/null | head -10
            echo ""
            echo "💡 请指定灵感标题"
        else
            echo "❌ Obsidian 灵感库未找到"
            exit 1
        fi
        ;;
    *)
        echo "无效选择"
        exit 1
        ;;
esac

echo ""
echo "=============================="
echo "生产管线将依次执行:"
echo "  Step 1: 📡 趋势研究员 — 分析选题背景"
echo "  Step 2: 📋 内容策略官 — 评估与规划"
echo "  Step 3: 🎬 编导/故事板 — 分镜头脚本"
echo "  Step 4: ✍️ 文案 — 口播稿与标题"
echo "  Step 5: 🎞️ 剪辑师/后期 — 剪辑与封面"
echo "  Step 6: 🚀 增长运营 — 发布计划"
echo ""
echo "加载中: hermes -s one-person-creator-studio/ceo-orchestrator"
echo "=============================="
