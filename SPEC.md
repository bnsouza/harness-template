# SPEC.md — Padrão de Harness Engineering

> **Status:** Vivo — versão 0.1 (template)
> **Escopo:** {{PROJECT_NAME}}
> **Stack:** {{STACK_DESCRIPTION}}
> **Audiência primária:** Claude Code (e outros agentes); humanos do time em PR review.

---

## Como usar este SPEC

Este é o padrão de **harness engineering** do projeto: o andaime em volta do agente (prompts, ferramentas, regras, hooks, sandbox, observabilidade) que o transforma em colaborador previsível.

Duas formas de uso:

1. **Auditoria.** `claude "/audit"` — avalia o repositório contra a rubrica da §10.
2. **Fonte de verdade durante o trabalho.** Antes de qualquer tarefa, o Claude Code consulta este arquivo.

Conflito: `CLAUDE.md` raiz > `SPEC.md` > regras em `.claude/rules/`. CLAUDE.md de módulo vence dentro do módulo.

---

## 1. Princípios fundamentais

Doze invariantes. Tudo o mais decorre deles.

1. **Agente = Modelo + Harness.** O harness é artefato versionado de primeira classe.
2. **Toda regra justificada por falha ou comportamento concreto.** Cargo-cult é anti-pattern.
3. **Catraca (ratchet).** Falha recorrente → regra nova. Regra obsoleta → remover.
4. **Feedforward + feedback em par.** Toda regra precisa de sensor (lint, teste, agent revisor) que a verifique.
5. **Separar geração de avaliação.** Generator não revisa o próprio código.
6. **Simples primeiro.** Cada linha de `CLAUDE.md`, cada hook, cada agent compete por atenção.
7. **Estado durável em disco.** Contexto é efêmero; filesystem + git são permanentes.
8. **Silencioso no sucesso, verboso no erro.** Sensores não-acionáveis são ruído.
9. **Restringir reduz variedade.** Comprometa-se com a stack.
10. **Sandbox por padrão; deny irreversível.** Push, migrations prod, drops, comandos destrutivos passam por hook.
11. **Orçamento explícito.** Tarefas longas têm budget de tempo e custo.
12. **Humano on-the-loop, não in-the-loop.** Energia vai para evoluir o harness.

---

## 2. Estrutura de arquivos esperada

| Arquivo | Status | Tamanho alvo |
|---|---|---|
| `CLAUDE.md` | OBRIGATÓRIO | ≤80 linhas |
| `AGENTS.md` | OBRIGATÓRIO | ponteiro/symlink |
| `SPEC.md` (este) | OBRIGATÓRIO | — |
| `ARCHITECTURE.md` | OBRIGATÓRIO | 100–300 linhas |
| `CONVENTIONS.md` | OBRIGATÓRIO | 200–500 linhas |
| `README.md` | OBRIGATÓRIO | humano-first |
| `CLAUDE.local.md` | OPCIONAL, gitignored | overrides pessoais |
| `.mcp.json` | OPCIONAL | MCP servers do projeto |
| `.claude/settings.json` | OBRIGATÓRIO | permissions, hooks, defaults |
| `.claude/commands/` | OBRIGATÓRIO | slash commands |
| `.claude/agents/` | OBRIGATÓRIO | subagents |
| `.claude/rules/` | RECOMENDADO | regras escopadas |
| `.claude/hooks/` | OBRIGATÓRIO | scripts |
| `docs/adrs/` | OBRIGATÓRIO | ≥3 ADRs em projeto maduro |
| `docs/specs/` | OBRIGATÓRIO | spec por feature não-trivial |

`.gitignore` deve incluir: `CLAUDE.local.md`, `.claude/settings.local.json`, `.env*` exceto `.env.example`.

---

## 3. `CLAUDE.md` raiz — regras

**≤80 linhas. Cada linha compete pela atenção do modelo.**

### Deve conter
- 1 frase de descrição (projeto, stack, público).
- Comandos canônicos (literais, copiáveis): instalar, dev, test, check.
- Arquitetura em ≤5 bullets apontando pastas reais.
- Hard rules que NÃO podem ser inferidas lendo o código.
- Ponteiros `@` para docs (não embed).

### Nunca conter
- Persona padding ("aja como engenheiro 10×").
- Regras que formatter/lint cobre.
- Listas longas de convenções (vão para `CONVENTIONS.md`).
- Documentação de API detalhada (vai para `docs/specs/`).

### CLAUDE.md por módulo
Para módulos críticos, criar `<module>/CLAUDE.md` ≤40 linhas com armadilhas locais e fixtures. Carregado sob demanda quando o agente entra no diretório.

---

## 4. Hierarquia de documentos

| Arquivo | Quem lê | Quando carrega |
|---|---|---|
| `CLAUDE.md` raiz | Claude Code | Sempre |
| `CLAUDE.md` módulo | Claude Code | Ao entrar no diretório |
| `SPEC.md` | Claude Code; humanos | Sob demanda (`/audit`) |
| `ARCHITECTURE.md` | Humanos onboarding; Claude | Sob demanda |
| `CONVENTIONS.md` | Claude | Sob demanda |
| `docs/adrs/*.md` | Humanos + Claude | Sob demanda (`@docs/adrs/...`) |
| `docs/specs/*.md` | Claude principalmente | Sob demanda; criada antes do código |

**Progressive disclosure:** só `CLAUDE.md` carrega sempre. O resto é puxado por `@import` ou decisão do agente. Permite acumular documentação sem estourar contexto.

---

## 5. Slash commands

Arquivos `.md` em `.claude/commands/` com frontmatter. **Máximo 6 por projeto** — mais que isso vira substituto de conversa (anti-pattern).

### Commands deste template (todos genéricos)
- `/bootstrap` — entrevista e preenche placeholders no greenfield/brownfield.
- `/audit` — auditoria do repo contra este SPEC.
- `/sabatina <slug>` — sabatina socrática antes de feature, gera spec em `docs/specs/`.
- `/ratchet` — propõe alteração no harness a partir de uma falha.
- `/review [base-ref]` — review de PR contra a rubrica.
- `/ship` — roda toda a suíte de verificação antes de push.

Anti-patterns: commands genéricos sem `allowed-tools`, embutindo bash demais, ou colidindo com nomes de skills.

---

## 6. Subagents

Arquivos em `.claude/agents/`. Description imperativa (`MUST BE USED when…`) ou auto-delegação não dispara. **Máximo 5.**

### Subagents deste template
- `security-reviewer` — auth, injection, secrets, authz.
- `docs-writer` — atualiza ADRs e specs a partir de diff.
- `spec-drafter` — entrevista e cria spec antes de código.

Subagents específicos do domínio (ex: `fiscal-reviewer`, `tenancy-reviewer`) são adicionados pelo `/bootstrap` quando o domínio o exigir.

---

## 7. Hooks

Único mecanismo determinístico do harness. Diferente de `CLAUDE.md` (sugestão), hook sempre roda.

- `PreToolUse` em `Bash`: bloqueia comandos destrutivos (`rm -rf /`, `git push --force` sem `--force-with-lease`, drops, `chmod 777`, `curl | sh`).
- `PreToolUse` em `Edit|Write`: bloqueia escrita em `.env*`, secrets, paths sensíveis.
- `PostToolUse` em `Write|Edit`: formata o arquivo (formatter da stack).
- `Stop`: roda suíte de verificação; emite `block` com primeiro erro se vermelho. Força o agente a não declarar "pronto" sem suite verde.

**Pegadinhas:** hooks rodam com permissão de usuário (sem sandbox); matcher é regex contra nome da tool, não path; exit 2 bloqueia, ≠0 é aviso. Trate scripts de hook como código de produção.

---

## 8. MCP servers

**Máximo 3.** Cada server adiciona ferramentas ao system prompt (consome contexto) e é vetor de prompt injection.

`.mcp.json` versionado contém só MCPs do projeto. MCPs pessoais (browsing, scratchpad) ficam em config do usuário, não no repo.

Use `ENABLE_TOOL_SEARCH=true` para poda dinâmica em vez de carregar tudo no system prompt.

---

## 9. Guardrails (sensores)

A configuração específica depende da stack — `/bootstrap` preenche `CONVENTIONS.md` com a lista exata. Princípios universais:

- **Type checking estrito** quando a linguagem suporta. Sem exceções para código novo.
- **Linter com `--max-warnings=0`** em CI.
- **Formatter automático** em `PostToolUse` e pre-commit.
- **Testes com cobertura ≥80%** em código novo (legado pode ter baseline decrescente).
- **Pre-commit hook** rodando lint-staged + checagens rápidas.
- **CI** rodando suíte completa em cada PR; deploy só com `main` verde.
- **Comando único** (`composer check`, `npm run check`, `make check`, etc.) que roda tudo. Se o agente precisa lembrar 6 comandos diferentes, esqueceu de algum.

---

## 10. Rubrica de auditoria

Quando o usuário rodar `/audit`, use esta rubrica. Cada item: ✅ conforme · 🟡 parcial · ❌ não conforme.

### Arquitetura de contexto (10 pontos)
1. `CLAUDE.md` raiz existe e tem ≤80 linhas, sem placeholders pendentes.
2. `CLAUDE.md` raiz contém comandos canônicos copiáveis.
3. `CLAUDE.md` raiz **não** contém persona padding ou regras que o formatter cobre.
4. `AGENTS.md` existe (symlink/cópia/ponteiro).
5. `SPEC.md` (este) está commitado.
6. `ARCHITECTURE.md` existe com visão real (não só placeholder).
7. `CONVENTIONS.md` existe com convenções da stack.
8. `docs/adrs/` tem ≥3 ADRs em projeto com >3 meses de história.
9. `docs/specs/` tem specs para features não-triviais já implementadas.
10. Módulos críticos têm `CLAUDE.md` local quando justificado.

### Extensões Claude Code (10 pontos)
11. `.claude/settings.json` existe com permissions deny/ask/allow delineados.
12. `.claude/commands/` tem ≤6 commands com frontmatter e `allowed-tools`.
13. Commands obrigatórios (`bootstrap`, `audit`, `sabatina`, `ratchet`, `ship`, `review`) presentes.
14. `.claude/agents/` tem 3–5 subagents com descrição imperativa.
15. Subagent `security-reviewer` presente.
16. `.claude/rules/` populado conforme o domínio.
17. `.claude/hooks/` contém scripts executáveis (`chmod +x`).
18. `PreToolUse` em Bash bloqueia comandos destrutivos.
19. `PostToolUse` formata arquivo editado.
20. `Stop` roda verificação e bloqueia em vermelho.

### Sensores (10 pontos)
21. Type checker configurado em modo estrito (quando aplicável).
22. Linter configurado com `--max-warnings=0`.
23. Formatter automático.
24. Testes rodando com cobertura mínima.
25. Comando único `check` que roda tudo.
26. Pre-commit hook configurado.
27. CI roda suíte completa em PR.
28. CI bloqueia merge se vermelho.
29. Deploy só em `main` verde.
30. Logs/observabilidade documentados em ARCHITECTURE.md.

### Disciplina e evolução (10 pontos)
31. `.gitignore` cobre `CLAUDE.local.md`, `.env*`, `settings.local.json`.
32. ADRs seguem template (contexto, decisão, consequências, alternativas).
33. Specs seguem template (objetivo, entrada/saída, regras, edge cases, testes).
34. `docs/specs/` tem spec antes de feature, não depois.
35. `/sabatina` é usado antes de features não-triviais (ver histórico do `docs/specs/`).
36. Bugs recorrentes resultaram em regras novas (ratchet evidence).
37. Regras obsoletas foram removidas em algum momento (anti-stagnation).
38. Sem cargo-cult: regras rastreáveis a falha/decisão concreta.
39. CLAUDE.md atualizado nos últimos 90 dias.
40. Time tem cadência (ex: mensal) de revisão do harness.

### Saída esperada
```markdown
# Auditoria {{PROJECT_NAME}} — {{DATE}}
## Resumo: X/40 conformes · Y parciais · Z não conformes · Score: N%
## Plano de ação (priorizado)
### P0 (bloqueadores) ...
### P1 (alta) ...
### P2 (média) ...
```

---

## 11. Anti-patterns catalogados

1. **CLAUDE.md >100 linhas.** Modelo começa a ignorar trechos.
2. **Persona padding.** Desperdício.
3. **Regras sem sensor.** Decorativo.
4. **Sensor sem feedback acionável.** Ruído.
5. **Slash command sprawl.** >6 commands é sintoma.
6. **MCP bloat.** >3 servers em projeto típico.
7. **Self-review.** Generator avaliando o próprio output.
8. **Tool inflation.** 50 ferramentas estreitas em vez de 10 expressivas.
9. **Hooks sem teste.** Roda com permissão de usuário; trate como prod.
10. **Cargo-cult em CLAUDE.md.** Regra copiada sem justificativa local.
11. **Scared-mouse code.** Defensivismo por falta de invariantes afirmativas (types, contracts).
12. **One-shotting.** Feature grande sem decomposição.
13. **Ignorar ratchet.** Bug repete, ninguém adiciona regra.
14. **Retrofit em legado entrópico.** ROI negativo; trate por boundary.

---

## 12. Processo de evolução (ratchet)

1. Observar falha (bug, código ruim, feature lenta).
2. Perguntar: "qual guia ou sensor teria pego isso?"
3. PR alterando SPEC, CLAUDE, hook, agent, regra de lint, ou nível de typecheck.
4. ADR se a mudança tem consequência arquitetural.
5. Revisão por outro humano com foco em "isso é justificado ou cargo-cult?"
6. Merge.

**Remover regras é trabalho legítimo.** A cada upgrade de modelo, reserve hora para identificar scaffolding que virou dead weight.

---

## 13. Conclusão

Os três movimentos de maior alavancagem, em ordem:

1. **Sensores rápidos e silenciosos.** Sem isso, nada do resto importa.
2. **CLAUDE.md enxuto + regras escopadas.** Contexto é orçamento.
3. **Separação estrita de geração e avaliação.** Subagents revisores com autoridade de bloquear.

O resto é otimização. Adicione quando uma falha pedir, não antes.

---

## 14. Referências

- Anthropic — *Harness design for long-running application development*
- Addy Osmani — *Agent Harness Engineering*
- Birgitta Böckeler — *Harness Engineering for Coding Agent Users*
- AGENTS.md — https://agents.md/
- Documentação Claude Code — https://docs.claude.com/en/docs/claude-code
