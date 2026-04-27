---
allowed-tools: Read, Grep, Glob, Edit, Write, Bash(git log:*), Bash(git diff:*)
argument-hint: <descrição da falha ou bug>
description: Ratchet — propõe alteração no harness baseado em falha concreta. Use depois de bug recorrente, code review repetitivo, ou regra que virou dead weight.
model: claude-sonnet-4-5
---

# Ratchet: $ARGUMENTS

Você está aplicando o **catraca** do harness: cada falha vira regra; cada regra obsoleta sai.

Falha relatada: **$ARGUMENTS**

Se `$ARGUMENTS` estiver vazio, pergunte: **"Descreva a falha em 1-2 frases. O que aconteceu, onde, e qual seria o comportamento correto?"**

---

## Passo 1 — Diagnóstico

Antes de propor qualquer mudança, faça:

1. Leia `SPEC.md` (especialmente §11 anti-patterns e §12 ratchet).
2. Leia `CLAUDE.md` raiz e relevantes em `.claude/rules/`.
3. Leia `.claude/agents/` e `.claude/hooks/`.
4. Se a falha é em código específico, leia o código e busque `git log` para ver histórico.

Pergunte ao usuário (uma a uma):

1. **A falha foi um bug em produção, code review repetitivo, ou comportamento ruim do agente?**
2. **Quantas vezes você viu isso acontecer?** (1× pode ser azar; 3× é padrão.)
3. **Quem detectou?** (Humano, teste, agente revisor, monitoramento?)

A última é importante: se o teste pegou, ótimo, o sistema funcionou. Talvez não precise de regra nova — só de comunicar a expectativa. Se ninguém pegou e foi para produção, aí sim é gap de harness.

---

## Passo 2 — Diagnóstico de causa raiz

Para a falha relatada, responda na ordem:

1. **Qual guia ou sensor teria pego isso antes?**
   - Type checker? Linter? Teste? Agent revisor? Hook? Regra em CLAUDE.md?
2. **Por que esse guia/sensor não pegou (ou não existia)?**
   - Não configurado? Configurado fraco? Regra existe mas não é verificada?
3. **A correção é regra (orientação, baixa força) ou sensor (verificação, alta força)?**

**Princípio:** prefira sensor sobre regra. "Nunca use float pra dinheiro" em CLAUDE.md é regra; um arch test que falha quando vê `float $valor` é sensor. Sensor é determinístico; regra depende de o agente lembrar.

---

## Passo 3 — Proposta

Com o diagnóstico, proponha **uma e apenas uma** alteração de cada vez:

### Tipo A — Adicionar sensor (preferido)
- Novo arch test, novo nível de typecheck, nova regra de lint, nova fixture obrigatória.
- Mostre o diff exato do arquivo de config.

### Tipo B — Adicionar regra
- Linha em `CLAUDE.md` raiz (se for hard rule universal) ou em `.claude/rules/<area>.md` (se for escopada).
- Justifique por que sensor não cabe.

### Tipo C — Adicionar/refinar agent revisor
- Novo subagent em `.claude/agents/` ou refino do existente.
- Use quando a verificação requer julgamento contextual que sensor não captura.

### Tipo D — Adicionar hook
- Quando a violação tem que ser determinística e bloqueante.
- Mostre o script.

### Tipo E — Remover regra obsoleta
- Quando a sabatina revelou que uma regra existente virou dead weight (ex: o modelo evoluiu e não comete mais o erro que motivou a regra).
- Justifique o que mudou.

### Formato da proposta
```markdown
## Ratchet proposto: <título curto>

**Tipo:** A | B | C | D | E
**Diagnóstico:** <causa raiz em 2-3 linhas>
**Justificativa:** <por que isso e não outra coisa>

### Mudança
<diff ou conteúdo do novo arquivo>

### Como verifico que funciona
<comando ou cenário de teste>

### Trade-offs
- (+) ...
- (−) ...

### ADR necessário?
Sim/não. Se sim, criar `docs/adrs/<NNNN>-<slug>.md` antes de mergear.
```

---

## Passo 4 — Aplicar

Pergunte se aplica. Se sim:

1. Aplique a mudança via `Edit` ou `Write`.
2. Se requer ADR, crie em `docs/adrs/`.
3. Mostre `git diff`.
4. Sugira mensagem de commit: `harness: ratchet — <título curto>`.

## Não fazer
- Não proponha mais de uma mudança ao mesmo tempo. Catraca é uma volta de cada vez.
- Não adicione regra sem sensor "porque pode dar errado um dia". Adicione quando *deu* errado.
- Não esconda o trade-off. Toda regra adicionada custa atenção; valha a pena.
