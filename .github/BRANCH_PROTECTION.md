# Regras sugeridas de proteção de branch

Recomendações para proteger branches críticos (ex.: `main`) e manter um fluxo seguro e previsível.

Configurações sugeridas (GitHub -> Settings -> Branches -> Branch protection rules):

- **Branch alvo:** `main`
- **Require pull request reviews before merging:** habilitar (1 approver mínimo)
- **Require status checks to pass before merging:** habilitar quando houver CI (adicionar checks necessários depois)
- **Require linear history:** opcional — força rebase/squash
- **Include administrators:** opcional — marca para aplicar a todos
- **Restrict who can push to matching branches:** habilitar para evitar pushes diretos
- **Require conversation resolution before merging:** recomendado
- **Require signed commits:** opcional (se desejar segurança adicional)

Práticas recomendadas:
- Use `Squash and merge` para manter histórico legível (ou mantenha `merge commits` se preferir histórico detalhado).
- Exija pelo menos 1 revisão humana para mudanças de conteúdo e 2 para mudanças de design ou UI.
- Adicione checks automatizados (ex.: `commitlint`, lint, testes visuais) e inclua-os em "Require status checks to pass".
- Documente as regras de branch no repositório (este arquivo) e comunique aos colaboradores.

Como aplicar:
- Abra `Settings` → `Branches` → `Add rule` e preencha conforme acima.
 - Abra `Settings` → `Branches` → `Add rule` e preencha conforme acima.
 - Se precisar de ajuda para automatizar via API/GitHub CLI, há um script no repositório que aplica regras a múltiplos branches: `scripts/apply_branch_protection.sh`.

Script de uso rápido:

```bash
# aplica proteção para main e staging, com checks commitlint e lint
./scripts/apply_branch_protection.sh meu-usuario meu-repo main,staging commitlint,lint
```

Requisitos:
- `gh` CLI autenticado (ou configure `GITHUB_TOKEN` via `gh auth login`).

O script usa a API do GitHub para aplicar regras de proteção (required status checks, revisão mínima, impedir pushes diretos). Ajuste os parâmetros conforme necessário.

## HOWTO: aplicar proteção usando o script

Passos rápidos para aplicar proteção em múltiplos branches com o script `scripts/apply_branch_protection_from_file.sh`:

1. Verifique que o `gh` CLI está instalado e autenticado:

```bash
gh auth status
```

2. Edite `branches.txt` listando os branches (um por linha):

```text
main
staging
release
```

3. Execute o script (exemplo com contexts `commitlint,lint`):

```bash
chmod +x scripts/*.sh
./scripts/apply_branch_protection_from_file.sh MEU_OWNER MEU_REPO branches.txt commitlint,lint
```

4. Verifique na interface do GitHub: `Settings` → `Branches` → rule para cada branch.

Checklist pós-aplicação
---
- [ ] A regra aparece em `Settings` → `Branches` para cada branch listado.
- [ ] `Require pull request reviews` está habilitado e exige pelo menos 1 review.
- [ ] `Required status checks` inclui os contexts especificados (`commitlint`, `lint`, etc.).
- [ ] Push direto está restrito (se aplicável) e administradores estão cobertos conforme política.
- [ ] Teste rápido: abra um PR de exemplo e verifique que o status `commitlint` roda e que PRs exigem revisão antes do merge.

Se preferir, posso gerar um pequeno script `gh_apply_protection.sh` que aceite variáveis de ambiente e aplique automaticamente usando `gh api` — quer que eu gere esse script também?
