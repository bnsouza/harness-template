---
allowed-tools: Read, Grep, Glob, Bash(git diff:*), Bash(git log:*)
argument-hint: [base-ref]
description: Review de PR contra a rubrica do SPEC.md, regras escopadas, e convenções.
model: claude-sonnet-4-5
---

# Review

Base de comparação: `${ARGUMENTS:-origin/main}`.

## Arquivos alterados
!`git diff --name-only ${ARGUMENTS:-origin/main}`

## Diff
!`git diff ${ARGUMENTS:-origin/main}`

---

## Como revisar

1. Leia `SPEC.md` §10 (rubrica) e §11 (anti-patterns).
2. Para cada arquivo alterado:
   - Identifique área/módulo.
   - Se houver `.claude/rules/<area>.md` correspondente, consulte.
   - Se houver `<modulo>/CLAUDE.md`, consulte.
   - Se houver `docs/specs/<feature>.md` relacionado ao slug do branch ou commits, consulte e valide aderência.

3. Para cada achado, classifique:
   - **[CRITICAL]** — bloqueia merge. Bug, vazamento de segurança, violação de hard rule.
   - **[HIGH]** — deve corrigir antes de merge. Anti-pattern claro, falta de teste em código de risco.
   - **[MED]** — corrigir antes de release. Inconsistência de convenção, falta de doc.
   - **[LOW]** — nice-to-have. Refactor sugerido, naming melhor.

4. Saída no formato:

```markdown
# Review — {{branch}} vs {{base}}

## Resumo
- Arquivos alterados: N
- Achados: X CRITICAL, Y HIGH, Z MED, W LOW

## Achados

### [CRITICAL] arquivo.ext:L42 — título
**Problema:** ...
**Sugestão:** ...
**Snippet:**
```
<código atual>
```
**Sugerido:**
```
<código corrigido>
```

### [HIGH] ...

## Aspectos positivos
2-3 bullets sobre o que ficou bem feito (não puxar saco gratuito; só se for genuíno).

## Não verificado
Liste o que você não conseguiu avaliar e por quê (ex: "não rodei testes", "spec relacionado não foi achado").
```

## Não fazer
- Não modifique arquivos.
- Não recomende mudanças que estão fora do escopo do diff.
- Não invente convenções. Se uma regra não está escrita em SPEC/CONVENTIONS/rules/CLAUDE, não é violação — é sugestão (LOW no máximo).
