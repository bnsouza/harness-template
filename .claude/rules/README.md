# .claude/rules/

Regras escopadas por área/domínio, carregadas **sob demanda** pelo Claude Code.

## Quando criar uma regra aqui

- O domínio tem terminologia específica que precisa de glossário (fiscal, médico, jurídico, científico).
- Há armadilhas recorrentes que custam caro corrigir depois (cálculo monetário, locale, tenant isolation).
- O domínio tem regulamentação externa que afeta código (LGPD, PCI, HIPAA, regulação tributária).

## Quando NÃO criar regra aqui

- Convenção genérica de código → vai para `CONVENTIONS.md`.
- Hard rule universal do projeto → vai para `CLAUDE.md` raiz.
- Algo que um lint/typecheck cobre → não documente, configure o sensor.

## Estrutura sugerida

```markdown
# Regras: <área>

## Glossário
- **TERMO** — definição curta.
- **TERMO2** — ...

## Convenções específicas
1. ...
2. ...

## Armadilhas comuns
- **Armadilha:** ... → **Como evitar:** ...

## Exemplos
### ✅ Correto
\`\`\`
<código bom>
\`\`\`

### ❌ Incorreto
\`\`\`
<código ruim com explicação inline>
\`\`\`

## Referências
- Links para spec interna, regulamentação, RFC, etc.
```

## Como o Claude Code descobre

- Regras nesta pasta **não carregam automaticamente**. O agente as lê quando:
  - O `CLAUDE.md` raiz aponta com `@.claude/rules/<arquivo>.md`.
  - Um slash command (`/sabatina`, `/audit`) tem instrução para consultar.
  - Um subagent tem instrução `Consulte @.claude/rules/<arquivo>.md antes de avaliar`.

Por isso, **toda regra criada aqui precisa de pelo menos um ponto de entrada** que faça o agente lembrar de consultá-la. Caso contrário, vira documentação morta.
