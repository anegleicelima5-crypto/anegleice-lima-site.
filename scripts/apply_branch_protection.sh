#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<EOF
Usage: $0 OWNER REPO branches [contexts]

OWNER: GitHub owner or organization
REPO: repository name
branches: comma-separated list of branch names (ex: main,staging)
contexts: optional comma-separated status check contexts (default: commitlint)

Example:
  $0 my-org my-repo main,staging commitlint,lint
EOF
}

if [ "$#" -lt 3 ]; then
  usage
  exit 1
fi

OWNER="$1"
REPO="$2"
BRANCHES="$3"
CONTEXTS="${4:-commitlint}"

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI not found. Install and authenticate 'gh' or export GITHUB_TOKEN and use curl." >&2
  exit 2
fi

IFS=',' read -r -a BR_ARR <<< "$BRANCHES"
IFS=',' read -r -a CTX_ARR <<< "$CONTEXTS"

for BR in "${BR_ARR[@]}"; do
  tmpfile=$(mktemp)
  echo "Applying branch protection to: $BR"
  # Build JSON
  cat > "$tmpfile" <<JSON
{
  "required_status_checks": {
    "strict": true,
    "contexts": [
JSON
  for i in "${!CTX_ARR[@]}"; do
    ctx=${CTX_ARR[$i]}
    # add comma when not last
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

  # Use gh api to apply
  echo "Sending protection rule via gh for $OWNER/$REPO@$BR"
  gh api --method PUT "/repos/${OWNER}/${REPO}/branches/${BR}/protection" --raw-field body@${tmpfile} || {
    echo "Failed to apply protection for ${BR}." >&2
    rm -f "$tmpfile"
    continue
  }

  echo "Protection applied for ${BR}."
  rm -f "$tmpfile"
done

echo "Done."
