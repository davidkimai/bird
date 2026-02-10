#!/bin/bash
# bird-search.sh - Quick X search with automatic profile detection
# Usage: ./bird-search.sh "query" [--json]

set -e

# Auto-detect Chrome profile
CHROME_DIRS=(
    "$HOME/.gemini/antigravity-browser-profile/Default"
    "$HOME/Library/Application Support/Google/Chrome/Default"
    "$HOME/Library/Application Support/Google/Chrome/Profile 1"
)

for dir in "${CHROME_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        CHROME_DIR="$dir"
        break
    fi
done

if [ -z "$CHROME_DIR" ]; then
    echo "❌ No Chrome profile found" >&2
    exit 1
fi

# Default to 10 results
COUNT=10
JSON_FLAG=""

# Parse arguments
while [[ $# -gt 0 ]]; do
    case $1 in
        --json)
            JSON_FLAG="--json"
            shift
            ;;
        -n|--count)
            COUNT="$2"
            shift 2
            ;;
        -n*)
            COUNT="${1#*-n}"
            shift
            ;;
        *)
            QUERY="$1"
            shift
            ;;
    esac
done

if [ -z "$QUERY" ]; then
    echo "Usage: $0 \"search query\" [--json] [-n count]" >&2
    exit 1
fi

echo "🔍 Searching: $QUERY (profile: $CHROME_DIR)" >&2

bird search "$QUERY" -n "$COUNT" --json --chrome-profile-dir "$CHROME_DIR"
