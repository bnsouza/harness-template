---
allowed-tools: Read, Grep, Glob, Bash(ls:*), Bash(git log:*), Bash(find:*)
description: Auditoria do repositório contra a rubrica de 40 pontos do SPEC.md. Gera relatório priorizado em docs/audits/.
model: claude-sonnet-4-5
---

# Auditoria do harness

Audite este repositório contra a rubrica de **§10 do SPEC.md**.

## Passo 1 — Leitura

1. Leia `SPEC.md` integralmente, especialmente §10 (rubrica de 40 pontos).
2. Leia `CLAUDE.md` para entender contexto do projeto.
3. Use `glob`/`ls` para verificar presença de arquivos esperados.
4. Para cada item da rubrica, **verifique no repositório** — não assuma que existe porque o nome está em alguma lista.

## Passo 2 — Avaliação

Para cada um dos 40 pontos, atribua status:

- ✅ **Conforme** — implementado e correto.
- 🟡 **Parcial** — existe mas tem gap não-crítico. Especifique qual.
- ❌ **Não conforme** — ausente ou implementado de forma que quebra o princípio.

**Regras de avaliação:**
- Avalie pelo *que está commitado*, não por intenção.
- Para itens quantitativos (ex: "≤80 linhas"), conte de fato. Não estime.
- Para itens qualitativos (ex: "regras justificadas por falha concreta"), seja generoso na primeira auditoria — o ratchet evolui depois.
- Se um item depender da stack ou domínio que não se aplica a este projeto, marque como **N/A** com justificativa.

## Passo 3 — Relatório

Estrutura obrigatória do relatório:

```markdown
# Auditoria {{PROJECT_NAME}} — {{DATA}}

## Resumo
- ✅ Conformes: X/40
- 🟡 Parciais: Y/40
- ❌ Não conformes: Z/40
- N/A: W
- **Score: N%** (calcular como (X + Y/2) / (40 - W))

## Tabela detalhada
| # | Item | Status | Observação |
|---|------|--------|------------|
| 1 | CLAUDE.md ≤80 linhas | ✅ | 67 linhas |
| ... |

## Plano de ação priorizado

### P0 — Bloqueadores (corrigir esta semana)
1. **Item N** — descrição
   - Impacto: ...
   - Correção sugerida: comando ou diff específico.

### P1 — Alta prioridade (próximas 2 semanas)
...

### P2 — Média prioridade (backlog)
...

## Padrões observados
3-5 bullets sobre padrões positivos OU negativos recorrentes que merecem atenção
além dos itens individuais. Ex: "Hooks bem configurados, mas regras em CLAUDE.md
não têm sensores correspondentes — risco de viraram decorativas."

## Próximos passos sugeridos
- `/ratchet` para itens P0.
- Revisão de SPEC.md em N dias.
- ...
```

## Passo 4 — Persistência

Pergunte se quer salvar em `docs/audits/{{YYYY-MM-DD}}-audit.md` para histórico. Se sim, escreva o arquivo. Se não, apenas mostre na conversa.

## Não fazer
- Não corrija problemas durante a auditoria. Auditoria é diagnóstico, não tratamento.
- Não invente conformidade. Se não conseguiu verificar, marque como "🟡 não verificado" com motivo.
- Não recomende mudanças fora do escopo da rubrica. Se vir algo importante, registre em "Padrões observados".
