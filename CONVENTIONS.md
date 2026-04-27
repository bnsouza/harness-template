# Convenções de código — {{PROJECT_NAME}}

> ⚠️ Bootstrap pendente. Rode `/bootstrap` para preencher.

Este arquivo é carregado **sob demanda** pelo Claude Code (não automaticamente). Inclua só convenções que não podem ser inferidas do código nem cobertas por linter/formatter.

## Stack

{{STACK_DETAILS}}

## Naming

{{NAMING_RULES}}

## Estrutura de diretórios

{{DIRECTORY_STRUCTURE}}

## Padrões de código

{{CODE_PATTERNS}}

## Erros e exceções

{{ERROR_HANDLING}}

## Testes

{{TESTING_CONVENTIONS}}

## Comandos canônicos

```bash
# Instalar dependências
{{INSTALL_CMD}}

# Rodar em desenvolvimento
{{DEV_CMD}}

# Rodar testes
{{TEST_CMD}}

# Lint + typecheck
{{LINT_CMD}}

# Formatar
{{FORMAT_CMD}}

# Suíte completa antes de PR
{{CHECK_CMD}}
```

## Configurações de ferramenta

{{TOOL_CONFIG_LINKS}}

---

<!--
Para o Claude Code preenchendo:

STACK_DETAILS: linguagens, runtimes/versões, frameworks, libs principais. Inclua
versão pinada quando crítico.

NAMING_RULES: convenções de nomenclatura que NÃO são padrão da linguagem. Ex:
"variáveis de domínio em português, código de infra em inglês".

DIRECTORY_STRUCTURE: árvore comentada das pastas principais e o que vai em cada.

CODE_PATTERNS: padrões idiomáticos que o time adotou e quer que sejam seguidos.
Ex: "controllers finos + services", "value objects para money", "actions como
classes invokeable", "hooks customizados em hooks/use<Nome>.ts".

ERROR_HANDLING: como erros são tratados, logados, propagados. Result types?
Exceções tipadas? Sentry?

TESTING_CONVENTIONS: estrutura de tests/, naming de arquivos, fixtures, mocks,
cobertura mínima.

TOOL_CONFIG_LINKS: links para arquivos de config (`tsconfig.json`, `phpstan.neon`,
`eslint.config.js`, etc.) explicando o porquê das escolhas não-óbvias.

Tamanho alvo: 200-500 linhas. Não embed tudo aqui — aponte para configs.
-->
