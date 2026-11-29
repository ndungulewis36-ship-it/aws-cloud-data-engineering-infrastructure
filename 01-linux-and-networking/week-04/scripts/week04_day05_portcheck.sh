#!/usr/bin/env bash
# ==============================================================================
# Script Name: week04_day05_portcheck.sh
# Description: Inspects active listening ports and network sockets on the local system.
# ==============================================================================

set -euo pipefail

OUTPUT_DIR="${1:-./labs/outputs}"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
LOG_FILE="${OUTPUT_DIR}/week04_day05_portcheck_${TIMESTAMP}.log"

mkdir -p "$OUTPUT_DIR"

{
    echo "=========================================="
    echo "Listening Sockets & Port Inspection — $(date)"
    echo "=========================================="

    echo -e "\n[1] Active Listening Ports (ss -tuln):"
    ss -tuln

    echo -e "\n[2] Active Established Connections:"
    ss -t state established || echo "No established TCP sockets found."

    echo -e "\n=========================================="
    echo "Report saved to: $LOG_FILE"
} | tee "$LOG_FILE"
