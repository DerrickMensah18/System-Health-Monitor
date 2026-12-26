#!/bin/bash
set -euo pipefail
export LC_ALL=C

# System Health Monitor
# Collects systems metrics and generates a timestamped report

initialize(){
    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    HOSTNAME=$(hostname)

    FILE_TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
    SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
    REPORT_DIR="$SCRIPT_DIR/reports"
    REPORT_FILE="${REPORT_DIR}/health_${FILE_TIMESTAMP}.log"

    if ! mkdir -p "$REPORT_DIR"; then
        echo "Error: Unable to create report directory" >&2
        exit 1
    fi
}

collect_cpu(){
    CPU_ID=$(LC_ALL=C top -b -n 2 -d 1 | grep "%Cpu(s)" | tail -n 1 | awk -F ',' '{print $4}')
    CPU_IDLE=$(echo "$CPU_ID" | awk '{print $1}')
    CPU_UTILIZATION=$(awk -v idle="$CPU_IDLE" 'BEGIN {print 100 - idle}')
}

collect_memory(){
    MEMORY=$(LC_ALL=C free -m | grep "^Mem:")
    TOTAL_MEMORY=$(echo "$MEMORY" | awk '{print $2}')
    USED_MEMORY=$(echo "$MEMORY" | awk '{print $3}')
    FREE_MEMORY=$(echo "$MEMORY" | awk '{print $4}')
    AVAILABLE_MEMORY=$(echo "$MEMORY" | awk '{print $7}')
    MEMORY_UTILIZATION=$(awk -v used="$USED_MEMORY" -v total="$TOTAL_MEMORY" 'BEGIN {print (used/total)*100}')
}

collect_disk(){
    DISK_LINE=$(LC_ALL=C df -h / | tail -n 1)
    FILESYSTEM=$(echo "$DISK_LINE" | awk '{print $1}')
    TOTAL_DISK_SPACE=$(echo "$DISK_LINE" | awk '{print $2}')
    USED_DISK_SPACE=$(echo "$DISK_LINE" | awk '{print $3}')
    AVAILABLE_DISK_SPACE=$(echo "$DISK_LINE" | awk '{print $4}')
    DISK_UTILIZATION=$(echo "$DISK_LINE" | awk '{print $5}')
    MOUNT_POINT=$(echo "$DISK_LINE" | awk '{print $6}')
}

collect_uptime(){
    SYSTEM_UPTIME=$(uptime -p)
    BOOT_TIME=$(uptime -s)
}

collect_processes(){
    PROCESS_COUNT=$(ps -e --no-headers | wc -l)
    TOP_CPU_PROCESSES=$(ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | awk 'NR <= 6')
    TOP_MEM_PROCESSES=$(ps -eo pid,user,comm,%cpu,%mem --sort=-%mem | awk 'NR <= 6')
}

check_health(){
    local CPU_THRESHOLD=80
    local MEMORY_THRESHOLD=80
    local DISK_THRESHOLD=85

    local DISK_PERCENT=${DISK_UTILIZATION%\%}
    local WARNING_COUNT=0

    if awk -v usage="$CPU_UTILIZATION" \
        -v limit="$CPU_THRESHOLD" \
        'BEGIN {exit !(usage >= limit)}'; then

        echo "[WARNING] High CPU utilization: $CPU_UTILIZATION%"
        WARNING_COUNT=$((WARNING_COUNT + 1))
    fi

    if awk -v usage="$MEMORY_UTILIZATION" \
        -v limit="$MEMORY_THRESHOLD" \
        'BEGIN {exit !(usage >= limit)}'; then

        echo "[WARNING] High memory utilization: $MEMORY_UTILIZATION%"
        WARNING_COUNT=$((WARNING_COUNT + 1))
    fi

    if (( DISK_PERCENT >= DISK_THRESHOLD )); then
        echo "[WARNING] High disk utilization: $DISK_UTILIZATION"
        WARNING_COUNT=$((WARNING_COUNT + 1))
    fi

    if (( WARNING_COUNT == 0 )); then
        echo "[OK] All monitored resources are below warning thresholds."
    fi
    echo "Total warnings: $WARNING_COUNT"
}

generate_report(){
    echo "=========== SYSTEM HEALTH REPORT =========="
    echo "Generated at: $TIMESTAMP"
    echo "Hostname: $HOSTNAME"

    echo ""
    echo ""
    echo "    ---------- CPU USAGE -----------"
    echo "CPU idle: $CPU_IDLE%"
    echo "CPU utilization: $CPU_UTILIZATION%"

    echo ""
    echo ""
    echo "  ---------- MEMORY USAGE -----------"
    echo "Total memory: $TOTAL_MEMORY MiB"
    echo "Used memory: $USED_MEMORY MiB"
    echo "Free memory: $FREE_MEMORY MiB"
    echo "Available memory: $AVAILABLE_MEMORY MiB"
    echo "Memory utilization: $MEMORY_UTILIZATION%"

    echo ""
    echo ""
    echo "  ---------- DISK USAGE -----------"
    echo "Filesystem: $FILESYSTEM"
    echo "Total disk space: $TOTAL_DISK_SPACE"
    echo "Used disk space: $USED_DISK_SPACE"
    echo "Available disk space: $AVAILABLE_DISK_SPACE"
    echo "Disk utilization: $DISK_UTILIZATION"
    echo "Mount point: $MOUNT_POINT"

    echo ""
    echo ""
    echo " --------SYSTEM UPTIME ------------"
    echo "System uptime: $SYSTEM_UPTIME"
    echo "System boot time: $BOOT_TIME"

    echo ""
    echo ""
    echo " ------- PROCESS INFORMATION ------"
    echo "Total processes: $PROCESS_COUNT"
    echo "Top 5 processes by CPU usage: "
    echo "$TOP_CPU_PROCESSES"
    echo ""
    echo ""
    echo "Top 5 processes by memory usage: "
    echo "$TOP_MEM_PROCESSES"
    echo ""
    echo "---------- HEALTH STATUS ----------"
    check_health

    echo ""
    echo "============= END OF REPORT ============"
} 

cleanup_old_reports(){
    local RETENTION_DAYS=7
    local RETENTION_MINUTES=$((RETENTION_DAYS * 24 * 60))
    find "$REPORT_DIR" -maxdepth 1 -type f \
        -name "health_*.log" \
        -mmin "+$RETENTION_MINUTES" \
        -print -delete
}

main(){
    initialize
    collect_cpu
    collect_memory
    collect_disk
    collect_uptime
    collect_processes

    if generate_report | tee "$REPORT_FILE"; then
        echo ""
        echo "Report saved to: $REPORT_FILE"
    else
        echo "Error: Unable to generate or save report" >&2
        exit 1
    fi

    cleanup_old_reports
}
main