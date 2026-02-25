#!/bin/bash
#===============================================================================
# 脚本名称: install_bash_aliases.sh
# 描述: 安装 .bash_aliases 配置
# 作者: Claude
# 日期: 2026-02-20
#===============================================================================

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SOURCE_FILE="$SCRIPT_DIR/bash_aliases"
TARGET_FILE="$HOME/.bash_aliases"

echo "===== 安装 .bash_aliases ====="

# 检查源文件是否存在
if [ ! -f "$SOURCE_FILE" ]; then
    echo "错误: 源文件不存在: $SOURCE_FILE"
    exit 1
fi

# 复制文件
echo "复制配置文件到 $TARGET_FILE..."
cp "$SOURCE_FILE" "$TARGET_FILE"

# 设置权限
chmod 644 "$TARGET_FILE"

# 检查 .bashrc 是否已包含 .bash_aliases
if ! grep -q "\.bash_aliases" "$HOME/.bashrc" 2>/dev/null; then
    echo "添加 source 到 ~/.bashrc..."
    echo "" >> "$HOME/.bashrc"
    echo "# .bash_aliases" >> "$HOME/.bashrc"
    echo "[ -f ~/.bash_aliases ] && source ~/.bash_aliases" >> "$HOME/.bashrc"
fi

echo ""
echo "===== 安装完成 ====="
echo "配置文件: $TARGET_FILE"
echo ""
echo "使用以下命令生效:"
echo "  source ~/.bash_aliases"
