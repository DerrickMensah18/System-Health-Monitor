#!/bin/bash

# System Health Monitor
# Collects systems metrics and generates a timestamped report


TIMESTAMP=$(date "+%Y-%m-%d %H:%M:%S")
HOSTNAME=$(hostname)


echo "=========== SYSTEM HEALTH REPORT =========="
echo "Generated at: $TIMESTAMP"
echo "Hostname: $HOSTNAME"

CPU_ID=$(LC_ALL=C top -b -n 2 -d 1 | grep "%Cpu(s)" | tail -n 1 | awk -F ',' '{print $4}')
CPU_IDLE=$(echo "$CPU_ID" | awk '{print $1}')
CPU_UTILIZATION=$(awk -v idle="$CPU_IDLE" 'BEGIN {print 100 - idle}')
MEMORY=$(LC_ALL=C free -h | grep "^Mem:" )
TOTAL_MEMORY=$(echo "$MEMORY" | awk '{print $2}')
USED_MEMORY=$(echo "$MEMORY" | awk '{print $3}')
FREE_MEMORY=$(echo "$MEMORY" | awk '{print $4}')
AVAILABLE_MEMORY=$(echo "$MEMORY" | awk '{print $7}')

echo ""
echo "    ---------- CPU USAGE -----------"
echo "CPU idle: $CPU_IDLE%"
echo "CPU utilization: $CPU_UTILIZATION%"

echo "  ---------- MEMORY USAGE -----------"
echo "Total Memory : $TOTAL_MEMORY"
echo "Used memory: $USED_MEMORY"
echo "Free memory: $FREE_MEMORY"
echo "Available memory: $AVAILABLE_MEMORY"