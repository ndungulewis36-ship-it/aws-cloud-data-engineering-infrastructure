#!/usr/bin/env bash
# ==============================================================================
# Script Name: week04_day04_dnscheck.sh
# Description: Automates DNS resolution checks and connectivity tests for domains.
# Usage: ./week04_day04_dnscheck.sh google.com
# ==============================================================================

set -euo pipefail

TARGET_DOMAIN="${1:-google.com}"
OUTPUT_DIR="${2:-./labs/outputs}"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
LOG_FILE="${OUTPUT_DIR}/week04_day04_dnscheck_${TIMESTAMP}.log"

mkdir -p "$OUTPUT_DIR"

{
    echo "=========================================="
    echo "DNS Resolution Report for: $TARGET_DOMAIN — $(date)"
    echo "=========================================="

    echo -e "\n[1] Resolving IP Address via nslookup:"
    nslookup "$TARGET_DOMAIN" || echo "nslookup failed."

    echo -e "\n[2] Detailed DNS Records via dig:"
    dig "$TARGET_DOMAIN" +noall +answer || echo "dig query failed."

    echo -e "\n[3] Tracing Network Route via traceroute:"
    traceroute -m 5 "$TARGET_DOMAIN" || echo "traceroute unavailable."

    echo -e "\n=========================================="
    echo "Report saved to: $LOG_FILE"
} | tee "$LOG_FILE"
