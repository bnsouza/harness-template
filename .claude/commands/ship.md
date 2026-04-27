---
allowed-tools: Bash, Read
description: Roda a suíte completa de verificação antes de push. Comandos canônicos vêm de CLAUDE.md / CONVENTIONS.md.
model: claude-sonnet-4-5
---

# Ship

Pré-flight check antes de push.

## Passo 1 — Descobrir comando

1. Leia `CLAUDE.md` raiz para encontrar o **comando canônico de check** (`composer check`, `npm run check`, `make check`, `pytest`, etc.).
2. Se houver mais de um (ex: backend + frontend), leia ambos.

Se não encontrar comando canônico, **pare e avise o usuário**: "Não encontrei comando canônico em CLAUDE.md. Adicione antes de usar /ship."

## Passo 2 — Executar

Rode os comandos na ordem. **Pare ao primeiro erro.**

Para cada comando, mostre:
- O que está rodando (1 linha).
- ✅ se passou (silencioso).
- ❌ + primeira linha de erro se falhou.

## Passo 3 — Estado do git

`git status` — relate se há arquivos não commitados ou se a branch está atrás do remoto.

## Passo 4 — Resultado

Se todos os checks passaram **e** árvore limpa:
> ✅ Pronto para push.

Se algum falhou:
> ❌ <comando> falhou.
> Primeiro erro: <linha>
> Sugestão: <correção específica baseada no erro, se óbvio>

## Não fazer
- Não tente "consertar" erros automaticamente. Reporte e deixe o humano decidir.
- Não rode `git push` (a permissão está como `ask` por padrão; deixe o humano confirmar).
- Não pule etapas porque "rodaram recentemente". Pre-flight é pre-flight.
