#!/bin/bash
# ============================================================
# 灵感库同步到 Obsidian
# 将 data/idea-board/ 下的灵感同步到 Obsidian Vault
# 可设置为 cronjob 定期执行
# ============================================================

VAULT="${OBSIDIAN_VAULT_PATH:-$HOME/Documents/Obsidian Vault}"
PROJECT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
IDEA_DIR="$PROJECT_DIR/data/idea-board"

if [ ! -d "$VAULT" ]; then
    echo "❌ Obsidian Vault 未找到: $VAULT"
    echo "   设置 OBSIDIAN_VAULT_PATH 环境变量"
    exit 1
fi

# 创建 Obsidian 灵感目录结构
mkdir -p "$VAULT/灵感库/待定区"
mkdir -p "$VAULT/灵感库/已采纳"
mkdir -p "$VAULT/灵感库/存档"
mkdir -p "$VAULT/灵感库/参考素材"

# 同步索引
if [ -f "$IDEA_DIR/INDEX.md" ]; then
    cp "$IDEA_DIR/INDEX.md" "$VAULT/灵感库/灵感总索引.md"
    echo "✅ 灵感总索引已同步"
fi

# 同步待定区
if [ -d "$IDEA_DIR/pending" ]; then
    cp -u "$IDEA_DIR/pending/"*.md "$VAULT/灵感库/待定区/" 2>/dev/null
    echo "✅ 待定灵感已同步 ($(ls "$IDEA_DIR/pending"/*.md 2>/dev/null | wc -l) 条)"
fi

# 同步已采纳
if [ -d "$IDEA_DIR/adopted" ]; then
    cp -u "$IDEA_DIR/adopted/"*.md "$VAULT/灵感库/已采纳/" 2>/dev/null
    echo "✅ 已采纳灵感已同步 ($(ls "$IDEA_DIR/adopted"/*.md 2>/dev/null | wc -l) 条)"
fi

# 同步参考素材
if [ -d "$IDEA_DIR/references" ]; then
    cp -u "$IDEA_DIR/references/"*.md "$VAULT/灵感库/参考素材/" 2>/dev/null
    echo "✅ 参考素材已同步"
fi

# 同步关联图谱
if [ -f "$IDEA_DIR/connections.md" ]; then
    cp "$IDEA_DIR/connections.md" "$VAULT/灵感库/关联图谱.md"
    echo "✅ 关联图谱已同步"
fi

echo ""
echo "🎉 同步完成! Obsidian 灵感库已更新"
echo "   📍 $VAULT/灵感库/"
