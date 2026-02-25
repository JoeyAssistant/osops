#!/bin/bash
# 开发工具一键安装脚本
# 支持: Ubuntu/Debian, CentOS/RHEL/OpenCloudOS/Alibaba Cloud, Arch Linux, macOS

set -e

# 自动获取 root 权限
if [[ $EUID -ne 0 ]]; then
    if command -v sudo &> /dev/null; then
        exec sudo "$0" "$@"
    else
        echo "错误: 需要 root 权限运行此脚本"
        exit 1
    fi
fi

# 颜色定义
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

log_info() { echo -e "${GREEN}[INFO]${NC} $1"; }
log_warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
log_error() { echo -e "${RED}[ERROR]${NC} $1"; }

# 检测操作系统
detect_os() {
    if [[ -f /etc/os-release ]]; then
        . /etc/os-release
        OS=$ID
    elif [[ -x /usr/bin/lsb_release ]]; then
        OS=$(lsb_release -si | tr '[:upper:]' '[:lower:]')
    elif [[ -f /etc/redhat-release ]]; then
        OS="centos"
    elif [[ -f /etc/debian_version ]]; then
        OS="debian"
    else
        OS="unknown"
    fi

    # 阿里云Linux兼容
    if [[ -f /etc/aliyun-release ]]; then
        OS="aliyun"
    fi

    echo "$OS"
}

# 安装 git
install_git() {
    log_info "安装 git..."

    case $OS in
        ubuntu|debian|aliyun)
            apt-get update -qq
            apt-get install -y git
            ;;
        centos|rhel|rocky|almalinux|ol|opencloudos)
            if command -v dnf &> /dev/null; then
                dnf install -y git
            else
                yum install -y git
            fi
            ;;
        arch)
            pacman -S --noconfirm git
            ;;
        darwin)
            brew install git
            ;;
        *)
            log_error "不支持的操作系统: $OS"
            return 1
            ;;
    esac

    log_info "git 安装完成，版本: $(git --version)"
}

# 安装 Python3
install_python3() {
    log_info "安装 Python3..."

    case $OS in
        ubuntu|debian|aliyun)
            apt-get update -qq
            apt-get install -y python3 python3-pip python3-venv
            ;;
        centos|rhel|rocky|almalinux|ol|opencloudos)
            if command -v dnf &> /dev/null; then
                dnf install -y python3 python3-pip
            else
                yum install -y python3 python3-pip
            fi
            ;;
        arch)
            pacman -S --noconfirm python python-pip
            ;;
        darwin)
            # macOS 默认已安装 Python3
            if ! command -v python3 &> /dev/null; then
                brew install python3
            fi
            ;;
        *)
            log_error "不支持的操作系统: $OS"
            return 1
            ;;
    esac

    log_info "python3 安装完成，版本: $(python3 --version)"
}

# 安装 Neovim
install_neovim() {
    log_info "安装 Neovim..."

    case $OS in
        ubuntu|debian|aliyun)
            # 添加 Neovim PPA 获取最新版本
            if ! command -v nvim &> /dev/null; then
                add-apt-repository -y ppa:neovim-ppa/unstable &> /dev/null || true
                apt-get update -qq
                apt-get install -y neovim
            fi
            ;;
        centos|rhel|rocky|almalinux|ol|opencloudos)
            # 从 GitHub 下载最新稳定版
            NVIM_VERSION="v0.9.5"
            if command -v dnf &> /dev/null; then
                dnf install -y curl wget
            else
                yum install -y curl wget
            fi

            ARCH=$(uname -m)
            if [[ $ARCH == "x86_64" ]]; then
                URL="https://github.com/neovim/neovim/releases/download/${NVIM_VERSION}/nvim-linux64.tar.gz"
            elif [[ $ARCH == "aarch64" ]]; then
                URL="https://github.com/neovim/neovim/releases/download/${NVIM_VERSION}/nvim-linux64.tar.gz"
            else
                URL="https://github.com/neovim/neovim/releases/download/${NVIM_VERSION}/nvim-linux.tar.gz"
            fi

            if [[ ! -f /usr/local/bin/nvim ]]; then
                cd /tmp
                wget -q "$URL" -O nvim.tar.gz
                tar xzf nvim.tar.gz
                cp -r nvim-linux*/* /usr/local/
                rm -rf nvim-linux* nvim.tar.gz
            fi
            ;;
        arch)
            pacman -S --noconfirm neovim
            ;;
        darwin)
            brew install neovim
            ;;
        *)
            log_error "不支持的操作系统: $OS"
            return 1
            ;;
    esac

    log_info "neovim 安装完成，版本: $(nvim --version | head -1)"
}

# 主函数
main() {
    log_info "开始安装开发工具..."
    OS=$(detect_os)
    log_info "检测到操作系统: $OS"
    echo ""

    # 安装所有工具
    install_git
    echo ""

    install_python3
    echo ""

    install_neovim
    echo ""

    log_info "========================================="
    log_info "所有开发工具安装完成!"
    log_info "========================================="
    echo ""
    log_info "已安装的工具版本:"
    echo "  git:     $(git --version 2>/dev/null || echo '未安装')"
    echo "  python3: $(python3 --version 2>/dev/null || echo '未安装')"
    echo "  neovim:  $(nvim --version 2>/dev/null | head -1 || echo '未安装')"
}

# 运行主函数
main "$@"
