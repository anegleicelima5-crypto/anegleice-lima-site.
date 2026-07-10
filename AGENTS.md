# AGENTS.md

Objetivo
---
Fornecer instruções concisas e acionáveis para agentes de IA que vão trabalhar neste repositório.

Visão geral do repositório
---
- Projeto mínimo estático com ponto de entrada: [index.html](index.html)
- Prompt/skill relacionado: [SKILL.md](SKILL.md)

O que o agente deve saber primeiro
---
- Não existe build ou testes automatizados detectados; é um site estático.
- Para visualizar localmente, abra [index.html](index.html) no navegador ou execute um servidor HTTP simples:

```
python3 -m http.server 8000

# então abra http://localhost:8000
```

Como agir
---
- Priorize alterações pequenas e revertíveis (branches e PRs).
- Linke documentação existente em vez de duplicar conteúdo.
- Se for necessário adicionar automações (lint, CI, skills), crie arquivos separados e descreva seu escopo aqui.

Contato e contexto
---
- Não há informações adicionais no repositório; peça ao mantenedor detalhes sobre fluxo de trabalho, comandos de build, ou testes antes de mudanças invasivas.

Próximos passos sugeridos
---
- Criar `.github/copilot-instructions.md` se o repositório crescer e precisar de instruções específicas para revisões/PRs.
- Criar skills/agents específicos para tarefas repetitivas (ex.: formatar, rodar checks).
