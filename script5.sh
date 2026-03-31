#!/bin/bash
# Script 5: Process and Security Auditor
# Author: Siona Rita Jose | Reg No: 24MEI10174
# Course: Open Source Software

echo "=================================================="
echo "         Process and Security Auditor"
echo "=================================================="
echo ""
echo "  Running Firefox Processes:"
echo "--------------------------------------------------"
FF_PROCS=$(ps aux 2>/dev/null | grep -i firefox | grep -v grep)
if [ -n "$FF_PROCS" ]; then
    printf "%-10s %-8s %-8s %s\n" "USER" "PID" "%CPU" "COMMAND"
    echo "$FF_PROCS" | awk '{printf "%-10s %-8s %-8s %s\n", $1, $2, $3, $11}'
else
    echo "  Firefox is not currently running."
fi

echo ""
echo "  Open Ports (listening):"
echo "--------------------------------------------------"
if command -v ss &>/dev/null; then
    ss -tuln 2>/dev/null | awk 'NR>1 {printf "  %-8s %-25s\n", $1, $5}' | head -10
elif command -v netstat &>/dev/null; then
    netstat -tuln 2>/dev/null | awk 'NR>2 {printf "  %-8s %-25s\n", $1, $4}' | head -10
else
    echo "  ss/netstat not available on this system."
fi

echo ""
echo "  Firefox Profile Security Check:"
echo "--------------------------------------------------"
FIREFOX_CONFIG="$HOME/.mozilla/firefox"
if [ -d "$FIREFOX_CONFIG" ]; then
    PERMS=$(stat -c "%a" "$FIREFOX_CONFIG" 2>/dev/null)
    echo "  Profile Dir  : $FIREFOX_CONFIG"
    echo "  Permissions  : $PERMS"
    if [ "$PERMS" = "700" ] || [ "$PERMS" = "750" ]; then
        echo "  Security     : GOOD (private access only)"
    else
        echo "  Security     : WARNING (permissions may be too open)"
    fi
else
    echo "  Firefox profile directory not found."
    echo "  Firefox may not have been launched yet."
fi

echo ""
echo "  Last 5 System Logins:"
echo "--------------------------------------------------"
last -n 5 2>/dev/null | head -5 | awk '{printf "  %s\n", $0}' || echo "  Login history not available."
echo "=================================================="
