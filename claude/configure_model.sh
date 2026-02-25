#!/bin/bash
#===============================================================================
# 脚本名称: configure_claude_code.sh
# 描述: 配置 Claude Code 使用 MiniMax 或 GLM 模型
# 作者: Claude
# 日期: 2026-02-20
# 更新: 2026-02-22 - 添加 GLM 模型支持
#===============================================================================

echo "===== 配置 Claude Code ====="
echo ""
echo "请选择要使用的模型:"
echo "  1) GLM (智谱 AI)"
echo "  2) MiniMax"
echo ""
read -p "请输入选项 [1/2]: " MODEL_CHOICE

case "$MODEL_CHOICE" in
    1)
        MODEL_NAME="GLM"
        BASE_URL="https://open.bigmodel.cn/api/anthropic"
        read -p "请输入 GLM API Key: " API_KEY
        if [ -z "$API_KEY" ]; then
            echo "错误: API Key 不能为空"
            exit 1
        fi
        DEFAULT_OPUS_MODEL="glm-5"
        DEFAULT_SONNET_MODEL="glm-5"
        DEFAULT_HAIKU_MODEL="glm-4.5-air"
        ;;
    2)
        MODEL_NAME="MiniMax"
        BASE_URL="https://api.minimaxi.com/anthropic"
        read -p "请输入 MiniMax API Key: " API_KEY
        if [ -z "$API_KEY" ]; then
            echo "错误: API Key 不能为空"
            exit 1
        fi
        DEFAULT_OPUS_MODEL="MiniMax-M2.5"
        DEFAULT_SONNET_MODEL="MiniMax-M2.5"
        DEFAULT_HAIKU_MODEL="MiniMax-M2.5"
        ;;
    *)
        echo "错误: 无效的选项"
        exit 1
        ;;
esac

# 创建 ~/.claude 目录
mkdir -p ~/.claude

SETTINGS_FILE=~/.claude/settings.json

# 检查 jq 是否安装
if ! command -v jq &> /dev/null; then
    echo "正在安装 jq..."
    if command -v apt-get &> /dev/null; then
        sudo apt-get update && sudo apt-get install -y jq
    elif command -v yum &> /dev/null; then
        sudo yum install -y jq
    elif command -v brew &> /dev/null; then
        brew install jq
    else
        echo "错误: 无法自动安装 jq，请手动安装后重试"
        exit 1
    fi
fi

# 创建临时配置文件
TEMP_ENV=$(mktemp)
cat > "$TEMP_ENV" << EOF
{
  "env": {
    "ANTHROPIC_BASE_URL": "$BASE_URL",
    "ANTHROPIC_AUTH_TOKEN": "$API_KEY",
    "API_TIMEOUT_MS": "3000000",
    "CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC": "1",
    "ANTHROPIC_DEFAULT_HAIKU_MODEL": "$DEFAULT_HAIKU_MODEL",
    "ANTHROPIC_DEFAULT_SONNET_MODEL": "$DEFAULT_SONNET_MODEL",
    "ANTHROPIC_DEFAULT_OPUS_MODEL": "$DEFAULT_OPUS_MODEL"
  }
}
EOF

# 合并配置：保留 hooks 和其他非 env 配置
if [ -f "$SETTINGS_FILE" ]; then
    jq -s '.[0] * .[1]' "$SETTINGS_FILE" "$TEMP_ENV" > "$SETTINGS_FILE.tmp" && mv "$SETTINGS_FILE.tmp" "$SETTINGS_FILE"
else
    cp "$TEMP_ENV" "$SETTINGS_FILE"
fi

rm -f "$TEMP_ENV"

# 创建 .claude.json
cat > ~/.claude.json << EOF
{
  "hasCompletedOnboarding": true
}
EOF

echo ""
echo "===== 配置完成 ====="
echo "当前模型: $MODEL_NAME"
echo "配置文件位置:"
echo "  - ~/.claude/settings.json"
echo "  - ~/.claude.json"
echo ""
echo "配置内容:"
cat ~/.claude/settings.json
echo ""
echo "可以使用 claude 命令了"
