#!/bin/bash
#===============================================================================
# 脚本名称: system_info.sh
# 描述: 收集当前OS的基本信息（静态信息）
# 作者: Claude
# 日期: 2026-02-20
#===============================================================================

# 颜色定义
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

# 输出带颜色的标题
print_header() {
    echo -e "\n${BLUE}========== $1 ==========${NC}"
}

# 获取操作系统信息
get_os_info() {
    print_header "操作系统信息"

    if [ -f /etc/os-release ]; then
        source /etc/os-release
        echo "操作系统: $NAME"
        echo "版本: $VERSION"
        echo "ID: $ID"
    fi

    echo "内核版本: $(uname -r)"
    echo "主机名: $(hostname)"
    echo "架构: $(uname -m)"
}

# 获取CPU信息
get_cpu_info() {
    print_header "CPU 信息"

    if [ -f /proc/cpuinfo ]; then
        echo "CPU型号: $(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2 | xargs)"
        echo "CPU核心数: $(nproc)"
        echo "物理CPU数: $(grep -c '^processor' /proc/cpuinfo)"
        echo "CPU频率: $(grep -m1 'cpu MHz' /proc/cpuinfo | cut -d: -f2 | xargs) MHz"
        echo "CPU架构: $(lscpu | grep 'Architecture' | cut -d: -f2 | xargs)"
        echo "L1d缓存: $(lscpu | grep 'L1d cache' | cut -d: -f2 | xargs)"
        echo "L1i缓存: $(lscpu | grep 'L1i cache' | cut -d: -f2 | xargs)"
        echo "L2缓存: $(lscpu | grep 'L2 cache' | cut -d: -f2 | xargs)"
        echo "L3缓存: $(lscpu | grep 'L3 cache' | cut -d: -f2 | xargs)"
    fi
}

# 获取内存信息
get_memory_info() {
    print_header "内存信息"

    if [ -f /proc/meminfo ]; then
        total=$(grep MemTotal /proc/meminfo | awk '{printf "%.2f GB", $2/1024/1024}')
        swap_total=$(grep SwapTotal /proc/meminfo | awk '{printf "%.2f GB", $2/1024/1024}')

        echo "总内存: $total"
        echo "Swap总大小: $swap_total"
    fi
}

# 获取磁盘信息
get_disk_info() {
    print_header "磁盘信息"

    echo "磁盘分区表:"
    lsblk -o NAME,SIZE,TYPE,MOUNTPOINT,FSTYPE 2>/dev/null

    echo ""
    echo "文件系统:"
    df -h | grep -v 'tmpfs\|devtmpfs\|loop' | awk '{printf "%s  %s  %s  %s\n", $1, $2, $6, $5}'
}

# 获取网络信息
get_network_info() {
    print_header "网络信息"

    echo "网络接口配置:"
    ip -br addr show 2>/dev/null

    echo ""
    echo "默认路由:"
    ip route | grep default

    echo ""
    echo "DNS配置:"
    grep nameserver /etc/resolv.conf 2>/dev/null
}

# 主函数
main() {
    echo -e "${GREEN}===== 系统基本信息 =====${NC}"

    get_os_info
    get_cpu_info
    get_memory_info
    get_disk_info
    get_network_info

    echo ""
    echo "完成"
}

main
