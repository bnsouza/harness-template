---
allowed-tools: Read, Grep, Glob, Bash(git log:*), Bash(git status:*), Bash(ls:*), Bash(cat:*), Bash(find:*), Write, Edit
argument-hint: [--brownfield]
description: Bootstrap do harness. Detecta stack, entrevista o time, e preenche todos os placeholders (CLAUDE.md, SPEC.md, ARCHITECTURE.md, CONVENTIONS.md). Use no início de um projeto novo OU ao adotar este template em projeto existente.
model: claude-sonnet-4-5
---

# Bootstrap do harness

Vou conduzir o bootstrap deste projeto. Meta: sair desta sessão com `CLAUDE.md`, `SPEC.md`, `ARCHITECTURE.md`, `CONVENTIONS.md` preenchidos, primeiro ADR registrado, e regras escopadas em `.claude/rules/` quando o domínio justificar.

Argumento: **$ARGUMENTS**

Se contém `--brownfield`, modo é **brownfield** (projeto existente). Caso contrário, **greenfield** (projeto novo).

---

## Passo 1 — Detecção (sem narrar resultado)

Antes da primeira pergunta, faça:

1. `ls -la` na raiz para ver o que existe.
2. `git log --oneline -20` (se houver git) para sentir o histórico.
3. Detecte arquivos indicadores de stack:
   - `package.json` → Node/JS/TS. Leia `dependencies` e `scripts`.
   - `composer.json` → PHP. Leia `require` e `scripts`.
   - `pyproject.toml` / `requirements.txt` / `Pipfile` → Python.
   - `go.mod` → Go.
   - `Cargo.toml` → Rust.
   - `Gemfile` → Ruby.
   - `*.csproj` / `*.sln` → .NET.
   - `mix.exs` → Elixir.
   - `Dockerfile`, `docker-compose.yml` → containerização.
   - `.github/workflows/`, `.gitlab-ci.yml`, `Jenkinsfile` → CI existente.
4. Detecte frameworks dentro da linguagem (Laravel, Rails, Next, NestJS, Django, Flask, Phoenix, etc.) por dependências e estrutura de pastas.
5. Detecte testes existentes (`tests/`, `__tests__/`, `*.test.*`, `*.spec.*`).
6. Detecte ferramentas (linter, formatter, typechecker) por arquivos de config.
7. Verifique placeholders pendentes nos arquivos do template (procure `{{` em `CLAUDE.md`, `SPEC.md`, `ARCHITECTURE.md`, `CONVENTIONS.md`).

**Não narre o que descobriu.** Use para fazer perguntas curadas e já vir com recomendações fundamentadas.

---

## Passo 2 — Entrevista

Pergunte **uma a uma**. Cada pergunta segue:

```
[CATEGORIA] <pergunta>
Sugestão: <sua proposta, fundamentada no que você detectou>
Por quê: <1 linha>
```

Categorias: `[BÁSICO]`, `[STACK]`, `[DOMÍNIO]`, `[CONVENÇÃO]`, `[GUARDRAIL]`, `[ROLLOUT]`.

### Regras da entrevista
- Se conseguiu inferir do código com confiança, **afirme em vez de perguntar.** "Detectei Laravel 11 + Inertia. Confirma?" é uma pergunta legítima; "Qual é a stack?" depois de ter visto package.json é desperdício.
- Se a resposta for vaga, refine.
- Se "não sei", proponha 2 alternativas com trade-offs e escolha uma como recomendação.
- Não invente convenção de domínio. Se o time não tem opinião, registre como decisão pendente em ADR.
- Limite: ~12 perguntas. Mais que isso, está perguntando demais.

### Roteiro mínimo

**[BÁSICO]**
1. Nome do projeto e 1 frase de descrição.
2. Público-alvo (quem usa).
3. Estágio: greenfield, MVP, produção.

**[STACK]**
4. Confirmar linguagens e frameworks detectados (ou pedir lista se greenfield vazio).
5. Comandos canônicos: instalar, dev, test, check. Confirmar os que detectou em `package.json`/`composer.json`/etc.
6. Gerenciador de pacotes preferido se houver mais de um (ex: npm vs pnpm).

**[DOMÍNIO]**
7. Há domínio especializado (fiscal, médico, financeiro, jurídico, científico)? Que glossário/regras precisam ser documentadas? Se sim, criar `.claude/rules/<dominio>.md`.
8. Multi-tenant, single-tenant, ou N/A?
9. Idioma do código: variáveis, comentários, mensagens de erro. Mesma língua em todo lugar ou divisão (ex: domínio em português, infra em inglês)?

**[CONVENÇÃO]**
10. Padrões arquiteturais que o time quer ver respeitados (ex: hexagonal, CQRS, DDD, clean architecture, MVC clássico). Se não souberem, recomende o mais simples para a stack.
11. Há restrições não-óbvias (ex: "nunca usar ORM X", "sempre passar por gateway Y")?

**[GUARDRAIL]**
12. Cobertura mínima de teste alvo (sugestão: 80% código novo, baseline para legado).

### Quando não perguntar
Não pergunte sobre formatter, linter ou typechecker específicos — isso é decidido em **Passo 3** com base na stack, sem entrevista. O time confirma na revisão final.

---

## Passo 3 — Preenchimento

Quando a entrevista fechar, **mostre um resumo** das decisões em 8-12 bullets e peça confirmação. Última chance de pivotar barato.

Confirmado, **edite os arquivos** (não recrie do zero — preserve estrutura, troque placeholders):

### `CLAUDE.md`
- Substitua todos os `{{PLACEHOLDER}}` por valores reais.
- Apague os comentários HTML de instrução.
- Verifique: ≤80 linhas? Sem persona padding? Comandos copiáveis? Hard rules são realmente "hard"?

### `SPEC.md`
- Substitua `{{PROJECT_NAME}}` e `{{STACK_DESCRIPTION}}`.
- Atualize §10 (rubrica) se houver pontos da stack que valem ser auditados especificamente. Ex: para Laravel + multi-tenancy, adicione pontos sobre migrations tenant vs central.

### `ARCHITECTURE.md`
- Preencha `{{ARCHITECTURE_NARRATIVE}}` com 2-3 parágrafos.
- Lista de componentes principais.
- Fluxos críticos (3-5).
- Apague comentários HTML.

### `CONVENTIONS.md`
- Stack details com versões.
- Naming rules específicas do projeto.
- Estrutura de diretórios real.
- Padrões de código adotados.
- Lista de comandos canônicos.
- Ponteiros para arquivos de config (não embed).

### `.claude/rules/`
Para cada domínio especializado mencionado, crie arquivo `<dominio>.md` com:
- Glossário de termos.
- Armadilhas comuns.
- Convenções específicas do domínio.
- Exemplos de uso correto vs incorreto.

### `.claude/settings.json`
- Adicione `Bash(<comando>:*)` ao `allow` para ferramentas da stack (ex: `Bash(composer:*)`, `Bash(npm run:*)`, `Bash(pytest:*)`, `Bash(go test:*)`).
- Adicione `ask` para operações arriscadas da stack (ex: migrations em prod).

### `docs/adrs/0001-bootstrap.md`
Crie ADR registrando as decisões fundadoras da entrevista. Formato:

```markdown
# ADR-0001: Bootstrap inicial

**Data:** {{HOJE}} · **Status:** aceito · **Decisor:** time

## Contexto
Projeto {{nome}} adotou o template harness. Esta ADR registra as decisões
fundadoras tomadas no bootstrap.

## Decisões
- Stack: {{lista}}
- Idioma de código: {{regra}}
- Padrões arquiteturais: {{lista}}
- Cobertura mínima: {{N%}}

## Consequências
{{listadas em positivo e negativo}}

## Alternativas descartadas
{{2-3 com motivo}}
```

### Subagents específicos do domínio
Se na entrevista surgiram domínios especializados que se beneficiariam de revisão dedicada (fiscal, segurança crítica, performance), crie subagents em `.claude/agents/<dominio>-reviewer.md` baseados no template existente de `security-reviewer.md`.

### Hooks específicos da stack
Edite `.claude/hooks/format-on-save.sh` para o formatter da stack:
- TS/JS: `prettier --write` + `eslint --fix`
- PHP: `vendor/bin/pint`
- Python: `ruff format` + `ruff check --fix`
- Go: `gofmt -w`
- Rust: `cargo fmt`

### `.gitignore`
Garanta que contém: `CLAUDE.local.md`, `.claude/settings.local.json`, `.env*` (com exceção de `.env.example`).

---

## Passo 4 — Verificação

Após edits, mostre:

1. `git diff --stat` (resumo de arquivos modificados).
2. **Checklist final** que você mesmo aplica:
   - [ ] `CLAUDE.md` ≤80 linhas, sem placeholders, sem persona padding.
   - [ ] `SPEC.md` com `{{PROJECT_NAME}}` e `{{STACK_DESCRIPTION}}` preenchidos.
   - [ ] `ARCHITECTURE.md` sem placeholders pendentes.
   - [ ] `CONVENTIONS.md` com stack e comandos.
   - [ ] `.claude/settings.json` com permissões da stack.
   - [ ] ADR-0001 criado.
   - [ ] `.gitignore` cobre arquivos sensíveis.
   - [ ] Subagents do domínio criados quando justificado.

3. Pergunte se posso commitar com mensagem `chore(harness): bootstrap inicial via /bootstrap`.

---

## Modo brownfield — diferenças

Quando `$ARGUMENTS` contém `--brownfield`:

- **Não tente "consertar" o projeto.** O harness adapta-se ao código existente, não o contrário.
- Detecção do Passo 1 é mais agressiva: leia também os 5 arquivos mais editados recentemente (`git log --pretty=format: --name-only | sort | uniq -c | sort -rn | head -5`) para entender onde a ação acontece.
- Roteiro tem 2 perguntas extras:
  - Há áreas legadas que **não devem** ser tocadas pelo agente sem aviso? Se sim, registrar em CLAUDE.md como hard rule.
  - Há baseline de problemas conhecidos (ex: testes flaky, código sem types) que o agente deve ignorar para não tentar consertar tudo de uma vez?
- Após bootstrap, sugira rodar `/audit` para gap analysis e `/ratchet` iterativo nas próximas semanas.

---

## Não fazer
- Não escreva código de aplicação nesta sessão. Bootstrap é só sobre harness.
- Não instale dependências. Sugira ao final, não execute.
- Não force convenção que o time não pediu (ex: "vou colocar TypeScript strict total" sem perguntar).
- Não pule a confirmação do Passo 3. O resumo é guardrail contra entrevista que descarrilou.
