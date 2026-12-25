#!/bin/bash

# System Health Monitor
# Collects systems metrics and generates a timestamped report

initialize(){
    TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
    HOSTNAME=$(hostname)

    FILE_TIMESTAMP=$(date "+%Y-%m-%d_%H-%M-%S")
    REPORT_DIR="reports"
    REPORT_FILE="${REPORT_DIR}/health_${FILE_TIMESTAMP}.log"

    mkdir -p "$REPORT_DIR"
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
    TOP_CPU_PROCESSES=$(ps -eo pid,user,comm,%cpu,%mem --sort=-%cpu | head -n 6)
    TOP_MEM_PROCESSES=$(ps -eo pid,user,comm,%cpu,%mem --sort=-%mem | head -n 6)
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
    echo "============= END OF REPORT ============"
} 

main(){
    initialize
    collect_cpu
    collect_memory
    collect_disk
    collect_uptime
    collect_processes
    
    generate_report | tee "$REPORT_FILE"

    echo ""
    echo "Report saved to: $REPORT_FILE"
}
main