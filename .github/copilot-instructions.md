# Copilot / Agentes — Instruções de repositório

Objetivo
---
Fornecer orientação concisa para agentes de IA e colaboradores humanos sobre como trabalhar neste repositório.

Resumo rápido
---
- Projeto: site estático (ponto de entrada: [index.html](index.html)).
- Não há CI/testes detectados; evite mudanças invasivas sem confirmar com o mantenedor.

Regras para PRs e revisões
---
- Crie branches pequenas por mudança de objetivo (ex.: `feat/hero-copy`, `fix/form-style`).
- Cada PR deve ter descrição curta, objetivo claro e arquivos modificados limitados.
- Marque reviewers humanos quando apropriado; não finalize mudanças de design sem aprovação humana.
- Não aplique mudanças de formato em massa (ex.: reformatar todo o CSS) sem PR separado que explique por que.

Orientações de estilo e conteúdo
---
- Linguagem: Português (pt-BR). Texto claro, empático e sucinto para o público leigo.
- UI: priorize legibilidade, acessibilidade básica (contraste, labels, focus states).
- Código: mantenha estilos existentes (CSS in-file, classes sem frameworks). Evite renomear classes públicas sem necessidade.
- Arquivos novos: adicione somente o mínimo necessário; documente intenções no PR.

Comportamento esperado de agentes (Copilot/AI)
---
- Priorize sugestões pequenas e reversíveis (pequenos commits, PRs).
- Sempre linke documentação existente (ex.: [AGENTS.md](AGENTS.md)) em vez de duplicar informações.
- Quando propor mudanças que afetam fluxo de trabalho (build, deploy, pagamentos), peça confirmação humana antes de editar.

Checks locais e manuais
---
- Teste visualmente alterações de UI localmente abrindo `index.html` ou executando um servidor simples:

```bash
python3 -m http.server 8000
# abrir http://localhost:8000
```

Feedback e iteração
---
- Se receber pedido de alteração em um PR, responda com uma descrição do que foi mudado e por quê.
- Para dúvidas de conteúdo ou política (pagamentos, privacidade), consulte o mantenedor antes de publicar alterações.

Onde procurar mais informações
---
- Visão geral do agente: [AGENTS.md](AGENTS.md)
 - Leia também o `README.md` para instruções de uso dos scripts: [README.md](../README.md)
 - Scripts úteis: `scripts/apply_branch_protection.sh`, `scripts/apply_branch_protection_from_file.sh`, `scripts/create_pr.sh` (ver `README.md`).

Regras de commit e políticas de merge
---
- Formato de commit recomendado: `tipo(escopo): descrição breve` — exemplos: `feat(hero): melhorar copy`, `fix(form): corrigir validação`.
- Tipos comuns: `feat`, `fix`, `chore`, `docs`, `style`, `refactor`.
- Branches: use nomes curtos e descritivos como `feat/descricao-curta` ou `fix/descricao-curta`.
- Política de merge: favor `Squash and merge` para manter o histórico linear; exija pelo menos 1 revisão humana antes de merge.
- Proteções: não force-push em `main` e não faça merge direto sem PR e revisão.

Sugestões para automação
---
- Considere adicionar um check simples (GitHub Actions) que verifique formato de commit ou execução rápida de lint.
- Para projetos com deploys, testar visualmente localmente é obrigatório antes do merger.
