#!/usr/bin/env bash
# ==============================================================================
# Script Name: week04_day02_ipcheck.sh
# Description: Automates inspection of IP addresses, gateways, and public IPs.
# ==============================================================================

set -euo pipefail

OUTPUT_DIR="${1:-./labs/outputs}"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
LOG_FILE="${OUTPUT_DIR}/week04_day02_ipcheck_${TIMESTAMP}.log"

mkdir -p "$OUTPUT_DIR"

{
    echo "=========================================="
    echo "IP Addressing Diagnostic Report — $(date)"
    echo "=========================================="

    echo -e "\n[1] IP Addresses Assigned to Interfaces (ip addr):"
    ip -br addr show

    echo -e "\n[2] Default Gateway & Routing Table (ip route):"
    ip route show

    echo -e "\n[3] External Public IP Check (ifconfig.me):"
    curl -s ifconfig.me || echo "Public IP check failed (no internet connection)."

    echo -e "\n=========================================="
    echo "Report saved to: $LOG_FILE"
} | tee "$LOG_FILE"
