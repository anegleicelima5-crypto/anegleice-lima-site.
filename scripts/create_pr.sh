#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<EOF
Usage: $0 OWNER REPO [branch] [files] [commit_msg] [pr_title] [pr_body]

OWNER: GitHub owner/organization
REPO: repository name
branch: branch name to create (default: chore/branch-protection-scripts)
files: comma-separated list of files/globs to add (default: scripts/*.sh, branches.txt, .github/*)
commit_msg: commit message (default provided)
pr_title: title for the PR (default = commit_msg)
pr_body: body for the PR (optional)

Example:
  $0 meu-usuario meu-repo
  $0 meu-usuario meu-repo feature/atualizar "scripts/*.sh,branches.txt,.github/*" "chore(ci): adicionar scripts de proteção de branch e templates" "chore: adicionar scripts de proteção de branch e templates" "Este PR adiciona scripts para aplicar regras de proteção de branch e templates, e inclui workflow de commitlint."
EOF
}

if [ "$#" -lt 2 ]; then
  usage
  exit 1
fi

OWNER="$1"
REPO="$2"
BRANCH="${3:-chore/branch-protection-scripts}"
FILES_CSV="${4:-scripts/*.sh,branches.txt,.github/*}"
COMMIT_MSG="${5:-chore(ci): adicionar scripts de proteção de branch e templates}"
PR_TITLE="${6:-chore: adicionar scripts de proteção de branch e templates}"
PR_BODY="${7:-Este PR adiciona scripts para aplicar regras de proteção de branch (por branch e a partir de arquivo), templates de PR e workflow de commitlint. Inclui instruções em .github/BRANCH_PROTECTION.md."}

if ! command -v git >/dev/null 2>&1; then
  echo "git não está instalado ou não disponível no PATH." >&2
  exit 2
fi

if ! git rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "Este diretório não é um repositório git. Rode este script na raiz do repositório local." >&2
  exit 3
fi

echo "Criando branch: $BRANCH"
git checkout -b "$BRANCH"

IFS=',' read -r -a FILES <<< "$FILES_CSV"
for f in "${FILES[@]}"; do
  # trim
  ff=$(echo "$f" | tr -d '\r' | xargs)
  if [ -z "$ff" ]; then
    continue
  fi
  echo "Adicionando: $ff"
  # try to add; allow globs
  set +e
  git add $ff 2>/dev/null
  status=$?
  set -e
  if [ $status -ne 0 ]; then
    echo "Aviso: arquivo/padrao não encontrado: $ff" >&2
  fi
done

if git diff --staged --quiet; then
  echo "Nenhuma mudança staged para commit. Abortando." >&2
  exit 4
fi

git commit -m "$COMMIT_MSG" || { echo "Falha ao commitar." >&2; exit 5; }

echo "Fazendo push e criando PR..."
git push --set-upstream origin "$BRANCH"

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI não encontrado. PR não será criado automaticamente. Instale e autentique o 'gh' ou crie o PR manualmente." >&2
  exit 0
fi

gh pr create --title "$PR_TITLE" --body "$PR_BODY" --base main --head "$BRANCH" || {
  echo "Falha ao criar PR via gh. Você pode criar manualmente com: gh pr create --title \"$PR_TITLE\" --body \"$PR_BODY\" --base main --head $BRANCH" >&2
  exit 6
}

echo "PR criado com sucesso."
