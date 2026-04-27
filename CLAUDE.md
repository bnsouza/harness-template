# {{PROJECT_NAME}}

> ⚠️ **Este arquivo está em estado bootstrap.** Rode `/bootstrap` para preenchê-lo. Tudo entre `{{ }}` é placeholder.

{{ONE_LINER}}

## Comandos

- Instalar: `{{INSTALL_CMD}}`
- Rodar dev: `{{DEV_CMD}}`
- Testes: `{{TEST_CMD}}`
- Lint/typecheck: `{{CHECK_CMD}}`
- Antes de PR: `{{CHECK_CMD}}` precisa passar limpo.

## Arquitetura

{{ARCHITECTURE_BULLETS}}

## Regras (hard)

{{HARD_RULES}}

## Referências

@SPEC.md
@AGENTS.md
{{EXTRA_REFS}}

---

<!--
Instruções para o Claude Code preenchendo este arquivo:

1. ONE_LINER: 1 frase descrevendo o projeto, stack principal, e público-alvo.
2. INSTALL_CMD, DEV_CMD, TEST_CMD, CHECK_CMD: comandos literais copiáveis. Se a stack
   tem múltiplos package managers (ex: composer + npm), encadeie com `&&`.
3. ARCHITECTURE_BULLETS: ≤5 bullets descrevendo onde está o quê. Aponte pastas reais.
4. HARD_RULES: regras nunca/sempre que NÃO podem ser inferidas pelo modelo lendo o
   código. Coisas como "use português em domínio X", "nunca quebre o contrato Y",
   "fixture obrigatória em Z". Não documente o que lint/typecheck já cobre.
5. EXTRA_REFS: ponteiros @ para arquivos relevantes (glossários, ADRs críticos).

Limite: 80 linhas no arquivo final. Se está sobrando, deixe sobrando.
-->
