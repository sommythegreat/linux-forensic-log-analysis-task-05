#!/usr/bin/env bash
set -euo pipefail
[[ "$(id -un)" == forensic01 ]] || { echo 'Run as forensic01.' >&2; exit 1; }
repo="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
log=/home/forensic01/logs/sys_events.log
[[ -f "$log" ]] || { echo 'Create mock logs first.' >&2; exit 1; }
mkdir -p "$repo/evidence"
grep 'ERROR' "$log" | tee "$repo/evidence/errors.txt" > /home/forensic01/logs/error_report.txt
grep -E 'root|user01' "$log" > "$repo/evidence/root-or-user01.txt"
head -n 5 "$log" > "$repo/evidence/first-five.txt"
tail -n 5 "$log" > "$repo/evidence/last-five.txt"
cat "$log" > "$repo/evidence/full-log.txt"
{ whoami; id; ls -l /home/forensic01/logs; } > "$repo/evidence/initial-check.txt"
echo 'Evidence saved. Run grep ... | less manually and capture a real screenshot.'
