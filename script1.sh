#!/bin/bash
# Script 1: System Information Auditor
# Author: Siona Rita Jose | Reg No: 24MEI10174
# Course: Open Source Software

echo "=================================================="
echo "         System Information Auditor"
echo "=================================================="
echo ""
echo "  Hostname        : $(hostname)"
echo "  Kernel Version  : $(uname -r)"
echo "  OS              : $(uname -o)"
echo "  Architecture    : $(uname -m)"
echo "  Uptime          : $(uptime -p)"
echo "  Logged-in User  : $(whoami)"
echo "  Shell           : $SHELL"
echo ""
echo "  CPU Info:"
echo "--------------------------------------------------"
grep "model name" /proc/cpuinfo 2>/dev/null | head -1 | awk -F: '{print "  Model       :" $2}'
echo "  Cores       : $(nproc)"
echo ""
echo "  Memory Info:"
echo "--------------------------------------------------"
free -h | awk '/^Mem:/ {printf "  Total: %s | Used: %s | Free: %s\n", $2, $3, $4}'
echo ""
echo "  Firefox Version Check:"
echo "--------------------------------------------------"
if command -v firefox &>/dev/null; then
    echo "  Firefox is installed: $(firefox --version 2>/dev/null)"
else
    echo "  Firefox not found in PATH."
fi
echo "=================================================="
