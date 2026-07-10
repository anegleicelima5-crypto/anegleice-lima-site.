#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<EOF
Usage: $0 OWNER REPO branches_file [contexts]

OWNER: GitHub owner or organization
REPO: repository name
branches_file: path to file listing branches (one per line)
contexts: optional comma-separated status check contexts (default: commitlint)

Example:
  $0 my-org my-repo branches.txt commitlint,lint
EOF
}

if [ "$#" -lt 3 ]; then
  usage
  exit 1
fi

OWNER="$1"
REPO="$2"
BRANCH_FILE="$3"
CONTEXTS="${4:-commitlint}"

if [ ! -f "$BRANCH_FILE" ]; then
  echo "branches file not found: $BRANCH_FILE" >&2
  exit 2
fi

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI not found. Install and authenticate 'gh' or export GITHUB_TOKEN and use curl." >&2
  exit 3
fi

IFS=',' read -r -a CTX_ARR <<< "$CONTEXTS"

while IFS= read -r BR || [ -n "$BR" ]; do
  BR=$(echo "$BR" | tr -d '\r' | xargs)
  [ -z "$BR" ] && continue
  echo "Applying protection for branch: $BR"
  tmpfile=$(mktemp)
  cat > "$tmpfile" <<JSON
{
  "required_status_checks": {
    "strict": true,
    "contexts": [
JSON
  for i in "${!CTX_ARR[@]}"; do
    ctx=${CTX_ARR[$i]}
    if [ $i -lt $((${#CTX_ARR[@]} - 1)) ]; then
      printf '    "%s",\n' "$ctx" >> "$tmpfile"
    else
      printf '    "%s"\n' "$ctx" >> "$tmpfile"
    fi
  done
  cat >> "$tmpfile" <<JSON
  ]
  },
  "enforce_admins": true,
  "required_pull_request_reviews": {
    "dismiss_stale_reviews": true,
    "required_approving_review_count": 1
  },
  "restrictions": null
}
JSON

  gh api --method PUT "/repos/${OWNER}/${REPO}/branches/${BR}/protection" --raw-field body@${tmpfile} || {
    echo "Failed to apply protection for ${BR}" >&2
    rm -f "$tmpfile"
    continue
  }
  echo "Applied protection for ${BR}"
  rm -f "$tmpfile"
done < "$BRANCH_FILE"

echo "Done."
