#!/bin/bash
#===============================================================================
# 脚本名称: install_claude_code.sh
# 描述: 安装 Claude Code CLI 工具
# 作者: Claude
# 日期: 2026-02-20
#===============================================================================

set -e

echo "===== 安装 Claude Code ====="

# 检查 Node.js/npm
check_node() {
    if command -v node &> /dev/null && command -v npm &> /dev/null; then
        return 0
    fi
    return 1
}

# 安装 Node.js 和 npm
install_node() {
    echo "正在安装 Node.js 和 npm..."
    sudo yum install -y nodejs npm
    echo "Node.js 版本: $(node --version)"
    echo "npm 版本: $(npm --version)"
}

# 主流程
if check_node; then
    echo "Node.js 已安装: $(node --version)"
    echo "npm 已安装: $(npm --version)"
else
    install_node
fi

# 安装 Claude Code
echo "正在安装 Claude Code..."
sudo npm install -g @anthropic-ai/claude-code

# 验证安装
if command -v claude &> /dev/null; then
    echo ""
    echo "===== 安装成功 ====="
    claude --version
    echo ""
    echo "使用方式: claude [命令]"
    echo "帮助文档: claude --help"
else
    echo "安装失败，请检查错误信息"
    exit 1
fi
