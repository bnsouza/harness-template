---
allowed-tools: Read, Grep, Glob, Bash(git log:*), Bash(git status:*), Bash(ls:*), Write
argument-hint: <slug-da-feature>
description: Sabatina socrática antes de uma feature. Explora o repo silenciosamente, faz perguntas uma a uma com recomendação, e gera spec em docs/specs/.
model: claude-sonnet-4-5
---

# Sabatina: $ARGUMENTS

Vou te sabatinar antes da feature **$ARGUMENTS**. Meta: sair daqui com `docs/specs/$ARGUMENTS.md` completo e sem buracos.

Se `$ARGUMENTS` estiver vazio, sua primeira pergunta é exatamente: **"Qual o slug da feature? (kebab-case, ex: `login-passwordless`, `relatorio-mensal-vendas`)"** — e nada mais.

---

## Passo 1 — Reconhecimento silencioso

Antes da primeira pergunta:

1. Leia `SPEC.md`, `CLAUDE.md`, `CONVENTIONS.md`, e arquivos relevantes em `.claude/rules/`.
2. `git log --oneline -20` para sentir o trabalho recente.
3. `glob` por arquivos relacionados ao slug em código e em `docs/specs/`.
4. Se houver módulo provável (descobrir pelo nome do slug), leia o `CLAUDE.md` daquele módulo se existir.
5. Se `docs/specs/$ARGUMENTS.md` já existe, leia — vamos continuar dali, não recomeçar.

**Não narre o que leu.** Use para perguntas curadas e recomendações fundamentadas.

---

## Passo 2 — Sabatina

Faça **uma pergunta por vez** no formato:

```
[SEVERIDADE] <pergunta>
Recomendação: <sua proposta>
Por quê: <1-2 linhas baseadas no repo ou no SPEC>
```

Severidades: `[BLOQUEADOR]`, `[IMPORTANTE]`, `[NICE-TO-HAVE]`.

### Regras
- Se a resposta puder ser inferida do código ou de regra existente, **não pergunte** — afirme e siga.
- Se a resposta for vaga ("acho que sim", "tanto faz"), refine.
- Se "não sei", proponha 2 alternativas com trade-offs e escolha uma como recomendação.
- Não invente regra de domínio. Consulte `.claude/rules/` antes.
- Não escreva código de aplicação. É planejamento.
- Pule dimensões que não se aplicam.

### Dimensões a explorar (ordem flexível)
- **Domínio.** Módulo? Bounded context novo ou existente? Conceitos novos ao glossário?
- **Dados.** Schema. Relacionamentos. Indexes. Migrations. Factories.
- **Backend.** Estrutura (controller/service/action), validação, autorização, eventos.
- **Frontend.** Página/componente novo? Onde no menu? Forms? Estado.
- **APIs externas.** Integrações? Idempotência? Retry? Fallback?
- **Performance.** N+1? Cache? Job assíncrono? Paginação?
- **Segurança.** Autorização? Validação? Dados sensíveis? Auditoria?
- **Multi-tenant** (se aplicável). Central, tenant, ou híbrido?
- **Domínio específico** (consultar `.claude/rules/<area>.md` se houver).
- **Testes.** Unit, integração, E2E? Fixtures? Cobertura?
- **Rollout.** Feature flag? Migration zero-downtime? Backwards compat?
- **Edge cases.** O que acontece se X falha? Se input é Y? Se usuário Z?
- **Não-objetivos.** O que essa feature **não** faz e por quê.

---

## Passo 3 — Encerramento

Encerre quando o usuário disser "fechou", "pode escrever o spec", ou quando concluir que não há mais branches em aberto.

Antes de escrever, mostre **resumo de 5-8 bullets** das decisões e peça confirmação. Última chance de pivotar barato.

Confirmado, gere `docs/specs/$ARGUMENTS.md`:

```markdown
# spec: <título>

**Módulo:** <nome> · **Autor:** <quem> · **Status:** rascunho · **Data:** {{HOJE}}

## Objetivo
1-2 frases.

## Entrada
Estruturas/contratos de input.

## Saída
Estruturas/contratos de output.

## Regras de negócio
1. ...
2. ...

## Edge cases
- O que acontece se ...

## Plano de testes
- Fixtures: `tests/fixtures/<area>/<arquivo>`
- Casos críticos:
  - ...

## Não-objetivos
- Esta feature **não** ...

## Riscos e mitigações
- **Risco:** ... → **Mitigação:** ...

## Plano de rollout
- ...

## Decisões pendentes
- [ ] ...
```

Após escrever, mostre `git diff` do arquivo novo e pergunte se posso commitar com mensagem `spec($ARGUMENTS): rascunho inicial via sabatina`.
