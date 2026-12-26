#!/bin/bash
set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
cd "$SCRIPT_DIR"

echo "========== INTEGRATION TESTS =========="

# Test 1: Check Bash syntax
bash -n health_monitor.sh
echo "[PASS] Script syntax is valid"

# Test 2: Execute the monitor
bash health_monitor.sh > /dev/null
echo "[PASS] Script executed successfully"

# Test 3: Verify report generation
LATEST_REPORT=$(find reports/ -maxdepth 1 -type f \
    -name "health_*.log" -printf '%T@ %p\n' |
    sort -nr | awk 'NR == 1 {sub(/^[^ ]+ /, ""); print}')

if [[ -z "$LATEST_REPORT" || ! -s "$LATEST_REPORT" ]]; then
    echo "[FAIL] Report missing or empty"
    exit 1
fi

echo "[PASS] Report exists and is not empty"

# Test 4: Verify report contents
for SECTION in "CPU USAGE" "MEMORY USAGE" \
    "DISK USAGE" "SYSTEM UPTIME" \
    "PROCESS INFORMATION" "HEALTH STATUS" \
    "END OF REPORT"; do

    if grep -q "$SECTION" "$LATEST_REPORT"; then
        echo "[PASS] $SECTION"
    else
        echo "[FAIL] Missing $SECTION"
        exit 1
    fi
done

# Test 5: Verify log retention
touch -d "8 days ago" reports/health_integration_old.log
touch -d "2 days ago" reports/health_integration_recent.log
touch -d "10 days ago" reports/unrelated_integration.log

bash health_monitor.sh > /dev/null

if [[ ! -e reports/health_integration_old.log &&
      -f reports/health_integration_recent.log &&
      -f reports/unrelated_integration.log ]]; then
    echo "[PASS] Log retention works correctly"
else
    echo "[FAIL] Log retention failed"
    exit 1
fi

# Remove temporary test files
rm -f reports/health_integration_recent.log \
      reports/unrelated_integration.log

echo ""
echo "========== ALL TESTS PASSED =========="