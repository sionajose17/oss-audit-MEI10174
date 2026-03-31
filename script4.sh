#!/bin/bash
# Script 4: Network and Connectivity Auditor
# Author: Siona Rita Jose | Reg No: 24MEI10174
# Course: Open Source Software

HOSTS=("mozilla.org" "firefox.com" "google.com" "github.com" "8.8.8.8")

echo "=================================================="
echo "         Network and Connectivity Auditor"
echo "=================================================="
echo ""
echo "  Network Interfaces:"
echo "--------------------------------------------------"
if command -v ip &>/dev/null; then
    ip -br addr show 2>/dev/null | awk '{printf "  %-12s %-10s %s\n", $1, $2, $3}'
else
    ipconfig 2>/dev/null || echo "  ip/ipconfig command not available."
fi

echo ""
printf "%-25s %-15s\n" "Host" "Reachable?"
echo "--------------------------------------------------"

for HOST in "${HOSTS[@]}"; do
    if ping -c 1 -W 2 "$HOST" &>/dev/null 2>&1; then
        printf "%-25s %-15s\n" "$HOST" "YES"
    else
        printf "%-25s %-15s\n" "$HOST" "NO / Unreachable"
    fi
done

echo ""
echo "  Firefox Update Server Check:"
echo "--------------------------------------------------"
MOZILLA_URL="https://aus5.mozilla.org"
if curl -s --max-time 5 "$MOZILLA_URL" &>/dev/null; then
    echo "  Mozilla update server : Reachable"
else
    echo "  Mozilla update server : Not reachable (check network)"
fi
echo "=================================================="
