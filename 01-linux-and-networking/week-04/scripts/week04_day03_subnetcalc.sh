#!/usr/bin/env bash
# ==============================================================================
# Script Name: week04_day03_subnetcalc.sh
# Description: Calculates subnet details, broadcast addresses, and usable hosts
#              given an IP address and CIDR prefix.
# Usage: ./week04_day03_subnetcalc.sh 10.0.0.0 24
# ==============================================================================

set -euo pipefail

IP_ADDRESS="${1:-10.0.0.0}"
CIDR="${2:-24}"
OUTPUT_DIR="${3:-./labs/outputs}"
TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
LOG_FILE="${OUTPUT_DIR}/week04_day03_subnetcalc_${TIMESTAMP}.log"

mkdir -p "$OUTPUT_DIR"

{
    echo "=================================================="
    echo "CIDR Subnet Calculator — AWS VPC Planning Tool"
    echo "=================================================="
    echo "Target IP Input : $IP_ADDRESS"
    echo "CIDR Prefix     : /$CIDR"
    echo ""

    if [ "$CIDR" -lt 0 ] || [ "$CIDR" -gt 32 ]; then
        echo "Error: CIDR prefix must be between 0 and 32."
        exit 1
    fi

    python3 -c "
import ipaddress
net = ipaddress.ip_network(f'${IP_ADDRESS}/${CIDR}', strict=False)
print(f'Network Address : {net.network_address}')
print(f'Broadcast Address: {net.broadcast_address}')
print(f'Subnet Mask     : {net.netmask}')
print(f'Total IP Addresses: {net.num_addresses}')
print(f'Usable Host IPs : {max(0, net.num_addresses - 2)}')
print(f'First Usable IP : {list(net.hosts())[0] if net.num_addresses > 2 else \"N/A\"}')
print(f'Last Usable IP  : {list(net.hosts())[-1] if net.num_addresses > 2 else \"N/A\"}')
"
    echo "=================================================="
    echo "Report saved to: $LOG_FILE"
} | tee "$LOG_FILE"
