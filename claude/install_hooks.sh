#!/bin/bash
#===============================================================================
# 脚本名称: install_hooks.sh
# 描述: 安装 Claude Code Hooks
# 来源:
#   - JoeyAssistant/cc-hook-repo (个人)
#===============================================================================

set -e

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# 配置变量
HOOKS_PERSONAL_REPO="JoeyAssistant/cc-hook-repo"
HOOK_SCRIPT="cc-tmux-notify-hook.sh"

# 临时目录
TMP_DIR="/tmp/claude-hooks-$$"

#===============================================================================
# 主函数
#===============================================================================
main() {
    log_info "开始安装 Claude Code Hooks..."
    echo ""

    # 创建临时目录
    mkdir -p "$TMP_DIR"
    trap "rm -rf $TMP_DIR" EXIT

    # 创建 hooks 目录
    mkdir -p ~/.claude/hooks

    # 1. 克隆并拷贝 hook 脚本
    install_hooks

    # 2. 配置 settings.json
    configure_hooks_json

    echo ""
    log_info "========================================="
    log_info "Hooks 安装完成!"
    log_info "========================================="
    echo ""
    log_info "已配置的 Hooks:"
    echo "  - SessionStart"
    echo "  - UserPromptSubmit"
    echo "  - Stop"
    echo "  - Notification"
    echo "  - SessionEnd"
    echo ""
    log_warn "请重启 Claude Code 会话以加载新的 Hooks"
}

#===============================================================================
# 安装 Hooks
#===============================================================================
install_hooks() {
    log_info "安装 Hooks ($HOOKS_PERSONAL_REPO)..."

    gh repo clone "$HOOKS_PERSONAL_REPO" "$TMP_DIR/cc-hook-repo" -- --depth 1 2>/dev/null || {
        log_warn "无法克隆 hooks 仓库，跳过"
        return
    }

    if [ -f "$TMP_DIR/cc-hook-repo/$HOOK_SCRIPT" ]; then
        cp "$TMP_DIR/cc-hook-repo/$HOOK_SCRIPT" ~/.claude/hooks/
        chmod +x ~/.claude/hooks/"$HOOK_SCRIPT"
        log_info "  已安装 $HOOK_SCRIPT"
    else
        log_warn "  未找到 $HOOK_SCRIPT，跳过"
        return
    fi

    echo ""
}

#===============================================================================
# 配置 hooks 到 settings.json
#===============================================================================
configure_hooks_json() {
    local settings_file="$HOME/.claude/settings.json"

    # 检查 settings.json 是否存在
    if [ ! -f "$settings_file" ]; then
        log_info "创建新的 settings.json..."
        cat > "$settings_file" << 'EOF'
{}
EOF
    fi

    # 检查是否已有 hooks 配置
    if grep -q '"hooks"' "$settings_file" 2>/dev/null; then
        log_info "Hooks 已配置，跳过"
        return
    fi

    # 添加 hooks 配置
    log_info "配置 hooks 到 settings.json..."

    # 使用 jq 添加 hooks 配置
    local hooks_config='{
        "SessionStart": [{"hooks": [{"type": "command", "command": "~/.claude/hooks/cc-tmux-notify-hook.sh"}]}],
        "UserPromptSubmit": [{"hooks": [{"type": "command", "command": "~/.claude/hooks/cc-tmux-notify-hook.sh"}]}],
        "Stop": [{"hooks": [{"type": "command", "command": "~/.claude/hooks/cc-tmux-notify-hook.sh"}]}],
        "Notification": [{"hooks": [{"type": "command", "command": "~/.claude/hooks/cc-tmux-notify-hook.sh"}]}],
        "SessionEnd": [{"hooks": [{"type": "command", "command": "~/.claude/hooks/cc-tmux-notify-hook.sh"}]}]
    }'

    if command -v jq &> /dev/null; then
        # 使用 jq 合并
        local tmp_file="$TMP_DIR/settings.json"
        jq ".hooks = $hooks_config" "$settings_file" > "$tmp_file" && mv "$tmp_file" "$settings_file"
    else
        # 手动添加
        local content
        content=$(cat "$settings_file")
        # 移除最后的 }
        content="${content%\}}"
        # 添加 hooks 配置
        content="$content,
  \"hooks\": $hooks_config
}"
        echo "$content" > "$settings_file"
    fi

    log_info "  已配置 hooks"
}

#===============================================================================
# 运行主函数
#===============================================================================
main "$@"
