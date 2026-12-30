#!/usr/bin/env bash
# Commit everything here and push main to the WhatRust repository.
# Usage: ./push.sh "commit message"   (message defaults to a timestamp)
set -euo pipefail
cd -- "$(dirname -- "$0")"

remote=fork
branch=main
message=${1:-"Update $(date '+%Y-%m-%d %H:%M')"}

git remote get-url "$remote" >/dev/null || {
    echo "Remote '$remote' missing. Add it with:" >&2
    echo "  git remote add fork https://github.com/uberbyte1805/WhatRust" >&2
    exit 1
}

git add -A
if ! git diff --cached --quiet; then
    git commit -m "$message"
else
    echo "Nothing new to commit."
fi

git push "$remote" "$branch"
git --no-pager log --oneline -1
