#!/bin/bash
#===============================================================================
# 脚本名称: install_tmux.sh
# 描述: 安装并配置 tmux
# 作者: Claude
# 日期: 2026-02-20
#===============================================================================

set -e

echo "===== 安装并配置 tmux ====="

# 检查 tmux 是否已安装
if command -v tmux &> /dev/null; then
    echo "tmux 已安装: $(tmux -V)"
else
    echo "正在安装 tmux..."
    sudo yum install -y tmux
    echo "tmux 安装完成: $(tmux -V)"
fi

# 配置文件路径
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TMUX_CONF_SOURCE="$SCRIPT_DIR/tmux.conf"
TMUX_CONF_TARGET="$HOME/.tmux.conf"

# 检查源文件是否存在
if [ ! -f "$TMUX_CONF_SOURCE" ]; then
    echo "错误: 配置文件不存在: $TMUX_CONF_SOURCE"
    exit 1
fi

# 复制配置文件
echo "正在复制配置文件..."
cp "$TMUX_CONF_SOURCE" "$TMUX_CONF_TARGET"

# 设置权限
chmod 644 "$TMUX_CONF_TARGET"

# 重新加载配置
echo "重新加载 tmux 配置..."
tmux source-file "$TMUX_CONF_TARGET" 2>/dev/null || echo "tmux 未运行，配置将在下次启动时生效"

echo ""
echo "===== 安装配置完成 ====="
echo "配置文件: $TMUX_CONF_TARGET"
echo ""
echo "常用快捷键:"
echo "  Ctrl-a     - prefix 键"
echo "  prefix r   - 重新加载配置"
echo "  prefix |   - 水平分屏"
echo "  prefix -   - 垂直分屏"
echo "  prefix h/j/k/l - vi 风格切换面板"
echo "  prefix H/J/K/L - 调整面板大小"
echo "  prefix q   - 关闭当前窗口"
