#!/bin/bash
# Copies the Windows CodeMi Helper (a PowerShell script) and its checksum into ../relay/public/helper/windows.
set -euo pipefail
cd "$(dirname "$0")"
OUT=../relay/public/helper/windows
mkdir -p "$OUT"
cp helper.ps1 "$OUT/helper.ps1"
shasum -a 256 "$OUT/helper.ps1" | cut -d' ' -f1 > "$OUT/helper.sha256"
echo "Packaged: $OUT/helper.ps1 ($(cut -c1-12 "$OUT/helper.sha256")…)"
# Signed update manifest: helpers 0.5.0+ install this version on their own (see Update-Helper in helper.ps1).
VERSION=$(sed -n "s/^\$HelperVersion = '\(.*\)'/\1/p" helper.ps1)
swift ../release/sign-update.swift "$OUT" "$VERSION" helper.ps1
