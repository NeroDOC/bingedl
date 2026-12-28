#!/usr/bin/env bash
# Fail if a non-merge commit in BASE..HEAD is not a Conventional Commits 1.0.0 message.
# Usage: scripts/check-commits.sh BASE [HEAD]
set -eu
base=${1:?usage: check-commits.sh BASE [HEAD]}
head=${2:-HEAD}
re='^(feat|fix|docs|refactor|perf|test|build|ci|chore|style|revert|deprecate|security)(\([a-z0-9._-]+\))?!?: .+'
bad=0
while IFS=$'\t' read -r sha subject; do
  if ! printf '%s' "$subject" | grep -Eq "$re"; then
    echo "not a Conventional Commits message: $sha $subject" >&2
    bad=1
  fi
done < <(git log --no-merges --format='%h%x09%s' "$base..$head")
[ "$bad" -eq 0 ] || echo "see https://www.conventionalcommits.org/en/v1.0.0/ (types: feat fix docs refactor perf test build ci chore style revert deprecate security)" >&2
exit "$bad"
