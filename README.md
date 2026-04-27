# Harness Template

Template de [harness engineering](https://www.anthropic.com/engineering/harness-design-long-running-apps) para projetos onde o Claude Code (e outros agentes) é colaborador de primeira classe.

> **Harness** é o andaime em volta do modelo: prompts, ferramentas, regras, hooks, memória, sandbox. Um modelo mediano com bom harness bate um modelo excelente com harness ruim.

Este template é **stack-agnóstico**. Ele provê a estrutura, a disciplina e os comandos que o time/agente usa para descobrir, documentar e validar o resto. A stack específica (linguagem, framework, libs) é descrita por *você*, ou descoberta por uma sessão de bootstrap conduzida pelo próprio Claude Code.

## Como usar

### Caso A — Projeto novo (greenfield)

```bash
# 1. Crie seu repo a partir deste template (botão "Use this template" no GitHub)
# 2. Clone localmente e entre no diretório
git clone git@github.com:sua-org/seu-projeto.git && cd seu-projeto

# 3. Bootstrap conduzido pelo Claude Code
claude "/bootstrap"
```

O comando `/bootstrap` te entrevista (sabatina), descobre a stack se já houver código, e preenche `CLAUDE.md`, `SPEC.md`, `ARCHITECTURE.md`, `CONVENTIONS.md` e o primeiro ADR com base nas respostas.

### Caso B — Projeto existente (brownfield)

```bash
# 1. Copie estes arquivos para a raiz do projeto existente
#    Use `npx degit` ou copie manualmente:
npx degit sua-org/harness-template seu-projeto-existente --force

# 2. Audite antes de aplicar
claude "/audit"

# 3. Bootstrap em modo brownfield
claude "/bootstrap --brownfield"
```

No modo brownfield, o `/bootstrap` lê o repositório primeiro (linguagens, dependências, scripts, CI), pergunta só o que não conseguiu inferir, e produz um SPEC adaptado ao que já existe — não o que deveria existir num mundo ideal.

## O que vem na caixa

| Arquivo | Propósito |
|---|---|
| `CLAUDE.md` | Memória always-on. Vazio com placeholders — `/bootstrap` preenche. |
| `AGENTS.md` | Symlink ou cópia do `CLAUDE.md` para outros agentes (Codex, Cursor, Amp). |
| `SPEC.md` | Padrão de harness do projeto. Genérico; `/bootstrap` customiza. |
| `ARCHITECTURE.md` | Visão de alto nível da arquitetura. Placeholder. |
| `CONVENTIONS.md` | Convenções de código detalhadas. Placeholder. |
| `.claude/settings.json` | Permissions, hooks, modelo default. Já vem com defaults seguros. |
| `.claude/commands/` | `bootstrap`, `audit`, `sabatina`, `ratchet`, `ship`, `review`. |
| `.claude/agents/` | `security-reviewer`, `docs-writer`, `spec-drafter`. Genéricos. |
| `.claude/rules/` | Vazio. `/bootstrap` cria regras escopadas conforme o domínio. |
| `.claude/hooks/` | Scripts protegendo secrets e bloqueando comandos destrutivos. |
| `docs/adrs/` | Architectural Decision Records. Vazio + template. |
| `docs/specs/` | Specs por feature. Vazio + template. |

## Princípios

1. **Genérico por padrão, específico por evolução.** O template não assume stack. O `/bootstrap` descobre.
2. **Tudo é evoluível.** Cada componente tem `/ratchet` — falhou? Vira regra. Regra ficou obsoleta? Sai.
3. **Sensores antes de regras.** Não documente o que um lint pode garantir.
4. **Humano on-the-loop, não in-the-loop.** A energia humana vai para evoluir o harness, não revisar cada linha.

## Referências

- Anthropic — [Harness design for long-running application development](https://www.anthropic.com/engineering/harness-design-long-running-apps)
- Addy Osmani — [Agent Harness Engineering](https://addyosmani.com/blog/agent-harness-engineering/)
- Birgitta Böckeler — [Harness Engineering for Coding Agent Users](https://martinfowler.com/articles/harness-engineering.html)
