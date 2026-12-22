#!/usr/bin/env bash
set -euo pipefail
[[ "$(uname -s)" == Linux && "$(id -un)" == forensic01 ]] || { echo 'Run on Linux as forensic01.' >&2; exit 1; }
folder=/home/forensic01/logs
[[ ! -e "$folder/sys_events.log" ]] || { echo 'Existing log found; refusing to overwrite.' >&2; exit 1; }
mkdir -p "$folder"
# Explicitly synthetic events for a coursework exercise, not real audit evidence.
cat > "$folder/sys_events.log" <<'LOG'
2026-01-10T08:00:00 INFO root mock system boot check
2026-01-10T08:01:00 INFO user01 mock login accepted
2026-01-10T08:02:00 WARNING root mock configuration review
2026-01-10T08:03:00 ERROR user01 mock invalid path
2026-01-10T08:04:00 INFO root mock scheduler start
2026-01-10T08:05:00 WARNING user01 mock disk usage alert
2026-01-10T08:06:00 INFO user01 mock session opened
2026-01-10T08:07:00 ERROR root mock service timeout
2026-01-10T08:08:00 INFO root mock health check
2026-01-10T08:09:00 WARNING user01 mock retry scheduled
2026-01-10T08:10:00 INFO root mock task complete
2026-01-10T08:11:00 ERROR user01 mock read failure
2026-01-10T08:12:00 INFO user01 mock login closed
2026-01-10T08:13:00 WARNING root mock high load
2026-01-10T08:14:00 INFO root mock status normal
2026-01-10T08:15:00 ERROR root mock queue issue
2026-01-10T08:16:00 INFO user01 mock backup check
2026-01-10T08:17:00 WARNING user01 mock slow response
2026-01-10T08:18:00 INFO root mock recovery check
2026-01-10T08:19:00 ERROR user01 mock test failure
2026-01-10T08:20:00 INFO user01 mock test completed
2026-01-10T08:21:00 WARNING root mock threshold reached
LOG
printf 'Created %s with %s synthetic lines.
' "$folder/sys_events.log" "$(wc -l < "$folder/sys_events.log")"
