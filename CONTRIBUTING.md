# Como contribuir

Este é um template de harness engineering para projetos com Claude Code. Contribuições são bem-vindas!

## Tipos de contribuição

1. **Melhorias nos comandos** (`.claude/commands/`) — `/bootstrap`, `/audit`, `/sabatina`, etc.
2. **Novos subagents** (`.claude/agents/`) — mantendo o limite de 5 por padrão
3. **Hooks mais robustos** (`.claude/hooks/`) — segurança, formatação, validação
4. **Documentação** — melhorias no README, SPEC, templates de ADR/spec
5. **Correções de bugs** — especialmente no `/bootstrap`

## Princípios do template

- **Stack-agnóstico** — não assuma linguagem/framework específico
- **Genérico por padrão, específico por evolução** — `/bootstrap` customiza
- **Sensores antes de regras** — prefira lint/typecheck a documentação
- **≤80 linhas no CLAUDE.md** — economia de contexto é crítica
- **≤6 slash commands** — mais que isso é anti-pattern

## Como submeter

1. Fork o repositório
2. Crie uma branch descritiva (`git checkout -b melhoria/nome`)
3. Faça suas alterações seguindo os princípios acima
4. Teste com `/audit` e `/bootstrap` em um projeto de exemplo
5. Commit com mensagem clara
6. Abra um Pull Request explicando:
   - Qual problema resolve
   - Como testou
   - Se há breaking changes

## Processo de review

- PRs são revisados quanto a aderência aos princípios do SPEC.md
- Mudanças que aumentam complexidade sem justificativa clara serão questionadas
- Documentação precisa ser atualizada junto com código

## Dúvidas?

Abra uma issue com a tag `question`.
