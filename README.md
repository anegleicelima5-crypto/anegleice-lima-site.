<<<<<<< HEAD
# anegleice-lima-site.
Criamos canções únicas e personalizadas a partir da história de vida do casal, da família ou de quem você ama. Um presente que toca a alma para sempre!
=======
# Vozes de Coração — Site e automações

Este repositório contém um site estático (ponto de entrada: `index.html`) e arquivos de apoio para colaboração e automação (scripts, templates e workflows).

Visão geral
---
- `index.html.`: página principal do site.
- `.github/`: templates e workflows (commitlint, template de PR, instruções para agentes).
- `scripts/`: utilitários para aplicar proteção de branch e criar PRs automaticamente.

Executar localmente
---
Para abrir a página localmente sem deploy, execute:

```bash
python3 -m http.server 8000
# então abra http://localhost:8000
```

Scripts úteis
---
- `scripts/apply_branch_protection.sh OWNER REPO branches contexts` — aplica proteção a branches listados (ex: `main,staging`).
- `scripts/apply_branch_protection_from_file.sh OWNER REPO branches.txt contexts` — aplica proteção para cada branch listado em `branches.txt`.
- `scripts/create_pr.sh OWNER REPO` — cria branch, adiciona arquivos relevantes, commita, faz push e abre PR via `gh` (se autenticado).

Exemplo rápido
---
```bash
chmod +x scripts/*.sh
./scripts/apply_branch_protection_from_file.sh meu-usuario meu-repo branches.txt commitlint,lint
./scripts/create_pr.sh meu-usuario meu-repo
```

Regras e templates
---
- Veja `.github/BRANCH_PROTECTION.md` para regras recomendadas de proteção de branch.
- Template de PR: `.github/PULL_REQUEST_TEMPLATE.md` — use para checklists de QA.
- Instruções para agentes: `.github/copilot-instructions.md` e `AGENTS.md`.

Contribuindo
---
- Abra PRs pequenas e foco único; siga o padrão de commits `tipo(escopo): descrição`.
- Use `Squash and merge` e exija pelo menos 1 revisão humana.
>>>>>>> 9547412 (chore(ci): adicionar scripts de proteção de branch e templates)
