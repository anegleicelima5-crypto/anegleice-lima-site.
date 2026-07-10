# SKILL: agent-customization — Criar habilidades reutilizáveis

## Objetivo
Fornecer uma habilidade (SKILL.md) reutilizável que descreva um fluxo de trabalho extraído da conversa, incluindo passos, pontos de decisão e critérios de qualidade.

## Escopo
- Tipo: workspace-scoped (padrão). Pode ser adaptada para uso pessoal se solicitado.

## Resultado Esperado
Um arquivo que:
- descreve o processo passo-a-passo;
- identifica pontos de decisão e ramificações;
- lista critérios de qualidade / verificações de conclusão;
- fornece prompts de exemplo e sugestões de iteração.

## Fluxo de Trabalho (passo-a-passo)
1. Revisar a conversa e identificar o processo seguido.
2. Extrair etapas sequenciais claras e ordená-las.
3. Anotar pontos de decisão (condições que mudam o fluxo).
4. Definir critérios de aceitação para cada etapa.
5. Criar prompts de exemplo para invocar a habilidade.
6. Salvar o SKILL.md no repositório e pedir feedback.

## Pontos de Decisão (exemplos)
- Se o fluxo é simples → gerar checklist rápido.
- Se envolver várias fases ou revisões → gerar um guia multi-etapas com critérios de qualidade e artefatos esperados.

## Critérios de Qualidade / Checks
- Cada etapa deve ser verificável (checklist).
- Critérios de saída definidos (artefatos, arquivos, testes).
- Regras claras para quando avançar/voltar uma etapa.

## Exemplos de Prompts para Usar a Skill
- "Extrair workflow da conversa e gerar checklist." 
- "Criar um guia passo-a-passo para revisão de PRs no projeto." 

## Iteração e Perguntas Ambíguas
1. Escopo: workspace-scoped ou pessoal? (afeta onde salvar e quem pode editar)
2. Nível de detalhe: checklist curto ou guia completo com subpassos?
3. Exemplos/artefatos de saída desejados (arquivos, templates, PRs automatizados)?

## Plano de Iteração
1. Gerar rascunho (este arquivo).
2. Pedir respostas para perguntas ambíguas.
3. Refinar o documento e adicionar templates ou arquivos auxiliares.

## Onde salvar
Sugestão padrão: raiz do workspace como SKILL.md. Se preferir, mover para .vscode/skills/.

---
Feedback esperado: responda quais das perguntas em "Iteração e Perguntas Ambíguas" preferir, e se quer que eu mova o arquivo para outro local ou gere templates adicionais.
