#!/usr/bin/env bash
# Author: Daizy Goyal
# Roll Number: 2601010168
# Description: Displays a formatted system information report (macOS & Linux compatible)

NAME="Daizy Goyal"
ROLL_NO="2601010168"
CURRENT_DATE=$(date)

echo "========================================"
echo "     SYSTEM INFORMATION REPORT"
echo "========================================"
echo "Name: $NAME"
echo "Roll Number: $ROLL_NO"
echo "Date: $CURRENT_DATE"
echo ""
echo "CPU INFORMATION"

OS_TYPE=$(uname -s)

if [ "$OS_TYPE" = "Darwin" ]; then
    CPU_MODEL=$(sysctl -n machdep.cpu.brand_string 2>/dev/null || echo "Apple Silicon")
    CPU_CORES=$(sysctl -n hw.ncpu 2>/dev/null || echo "N/A")
    echo "CPU Model: $CPU_MODEL"
    echo "CPU Cores: $CPU_CORES"
    echo ""
    echo "MEMORY INFORMATION"
    TOTAL_BYTES=$(sysctl -n hw.memsize)
    TOTAL_GB=$(awk -v b="$TOTAL_BYTES" 'BEGIN {printf "%.2f GB", b / 1024 / 1024 / 1024}')
    PAGE_SIZE=$(vm_stat | awk '/page size of/ {print $8}')
    USED_GB=$(vm_stat | awk -v ps="${PAGE_SIZE:-16384}" '
        /Pages active:/ {gsub(/\./, "", $3); active=$3}
        /Pages wired down:/ {gsub(/\./, "", $4); wired=$4}
        /Pages occupied by compressor:/ {gsub(/\./, "", $5); comp=$5}
        END {printf "%.2f GB", (active + wired + comp) * ps / 1024 / 1024 / 1024}
    ')
    echo "Total Memory: $TOTAL_GB"
    echo "Estimated Used Memory: $USED_GB"
    echo ""
    echo "TOP 3 PROCESSES BY CPU USAGE"
    ps -axo %cpu=,comm= | sort -nr | head -n 3 | awk '{printf "  %s\n", $0}'
elif command -v lscpu >/dev/null 2>&1 && command -v free >/dev/null 2>&1; then
    CPU_MODEL=$(lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
    CPU_CORES=$(lscpu | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
    echo "CPU Model: ${CPU_MODEL:-Unknown}"
    echo "CPU Cores: ${CPU_CORES:-Unknown}"
    echo ""
    echo "MEMORY INFORMATION"
    free -h | awk '/^Mem:/ {print "Total Memory: " $2 "\nUsed Memory: " $3}'
    echo ""
    echo "TOP 3 PROCESSES BY CPU USAGE"
    ps aux | awk 'NR>1 {printf "  %5.1f %s\n", $3, $11}' | sort -nr | head -n 3
else
    CPU_MODEL=$(awk -F: '/model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}' /proc/cpuinfo 2>/dev/null || uname -m)
    CPU_CORES=$(nproc 2>/dev/null || echo "N/A")
    echo "CPU Model: $CPU_MODEL"
    echo "CPU Cores: $CPU_CORES"
    echo ""
    echo "MEMORY INFORMATION"
    awk '/MemTotal:/ {printf "Total Memory: %.2f GB\n", $2/1024/1024} /MemAvailable:/ {avail=$2} /MemTotal:/ {total=$2} END {if (total>0 && avail>0) printf "Estimated Used Memory: %.2f GB\n", (total-avail)/1024/1024}' /proc/meminfo 2>/dev/null || echo "Memory info unavailable"
    echo ""
    echo "TOP 3 PROCESSES BY CPU USAGE"
    ps -W 2>/dev/null | head -n 4 | tail -n 3 || echo "Process info unavailable"
fi

echo ""
echo "========================================"
echo "Report generated successfully."
echo "========================================"
