#!/bin/bash
# Script 2: Package and License Auditor
# Author: Siona Rita Jose | Reg No: 24MEI10174
# Course: Open Source Software

PACKAGES=("firefox" "curl" "wget" "git" "python3" "bash")

echo "=================================================="
echo "         Package and License Auditor"
echo "=================================================="
echo ""
printf "%-15s %-15s %-20s\n" "Package" "Status" "Version"
echo "--------------------------------------------------"

for PKG in "${PACKAGES[@]}"; do
    if command -v "$PKG" &>/dev/null; then
        VERSION=$("$PKG" --version 2>/dev/null | head -1 | awk '{print $NF}')
        printf "%-15s %-15s %-20s\n" "$PKG" "Installed" "$VERSION"
    else
        printf "%-15s %-15s %-20s\n" "$PKG" "NOT FOUND" "N/A"
    fi
done

echo ""
echo "  Firefox License Info:"
echo "--------------------------------------------------"
echo "  License     : Mozilla Public License 2.0 (MPL 2.0)"
echo "  Source Code : https://hg.mozilla.org/mozilla-central"
echo "  Freedom     : Run, Study, Modify, Distribute"
echo "  Type        : Weak Copyleft (file-level)"
echo ""
echo "  Firefox Config Path Check:"
echo "--------------------------------------------------"
FIREFOX_CONFIG="$HOME/.mozilla/firefox"
if [ -d "$FIREFOX_CONFIG" ]; then
    echo "  Profile Dir : $FIREFOX_CONFIG"
    echo "  Profiles    : $(ls "$FIREFOX_CONFIG" | grep -c '.default')"
else
    echo "  Firefox profile directory not found."
    echo "  Firefox may not have been launched yet."
fi
echo "=================================================="
