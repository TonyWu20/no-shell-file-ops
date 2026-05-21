#!/bin/bash
# SessionEnd hook: report blocked-command count and clean up counter file.
set -euo pipefail

INPUT=$(cat)
SESSION_ID=$(echo "$INPUT" | jq -r '.session_id // empty')
TRANSCRIPT_PATH=$(echo "$INPUT" | jq -r '.transcript_path // empty')

if [[ -z "$TRANSCRIPT_PATH" || -z "$SESSION_ID" ]]; then
    exit 0
fi

COUNTER_FILE="$(dirname "$TRANSCRIPT_PATH")/.no-shell-file-ops-blocked-$SESSION_ID"

if [[ -f "$COUNTER_FILE" ]]; then
    COUNT=$(cat "$COUNTER_FILE" 2>/dev/null || echo 0)
    rm -f "$COUNTER_FILE"
    if [[ "${COUNT:-0}" -gt 0 ]]; then
        echo "no-shell-file-ops: $COUNT command(s) blocked this session." >&2
        exit 2
    fi
fi

exit 0
