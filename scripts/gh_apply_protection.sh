#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<EOF
Usage: $0 OWNER REPO branches_file [contexts]

OWNER: GitHub owner/organization
REPO: repository name
branches_file: path to file listing branches (one per line)
contexts: optional comma-separated status check contexts (default: commitlint)

Example:
  $0 meu-usuario meu-repo branches.txt commitlint,lint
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

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI não encontrado. Instale e autentique 'gh' antes de usar este script." >&2
  exit 2
fi

if [ ! -f "$BRANCH_FILE" ]; then
  echo "Arquivo de branches não encontrado: $BRANCH_FILE" >&2
  exit 3
fi

IFS=',' read -r -a CTX_ARR <<< "$CONTEXTS"

while IFS= read -r BR || [ -n "$BR" ]; do
  BR=$(echo "$BR" | tr -d '\r' | xargs)
  [ -z "$BR" ] && continue
  echo "Aplicando proteção para branch: $BR"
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

  if gh api --method PUT "/repos/${OWNER}/${REPO}/branches/${BR}/protection" --raw-field body@${tmpfile}; then
    echo "Proteção aplicada para ${BR}"
  else
    echo "Falha ao aplicar proteção para ${BR}" >&2
  fi
  rm -f "$tmpfile"
done < "$BRANCH_FILE"

echo "Concluído."
