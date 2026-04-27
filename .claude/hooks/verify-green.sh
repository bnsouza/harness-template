#!/usr/bin/env bash
# Hook Stop: ao final da resposta do agente, verifica se o estado do projeto está verde.
# /bootstrap customiza com o comando `check` real do projeto.
#
# Se vermelho, emite JSON {"decision":"block","reason":"..."} para forçar o agente a corrigir.
# Se verde ou comando indisponível, deixa passar.

set -uo pipefail

# /bootstrap deve substituir o comando abaixo pelo `check` canônico do projeto.
# Default: tenta `make check`, depois `npm run check`, depois `composer check`.
# Falha silenciosamente se nenhum existir.

run_check() {
  if [ -f Makefile ] && grep -q '^check:' Makefile 2>/dev/null; then
    make check 2>&1
    return $?
  fi
  if [ -f package.json ] && grep -q '"check"' package.json 2>/dev/null; then
    npm run check 2>&1
    return $?
  fi
  if [ -f composer.json ] && grep -q '"check"' composer.json 2>/dev/null; then
    composer check 2>&1
    return $?
  fi
  # Nenhum check encontrado — não bloqueia.
  return 99
}

output=$(run_check)
status=$?

if [ "$status" -eq 99 ]; then
  # Sem comando check configurado. Não bloqueia, mas avisa em stderr.
  echo "[verify-green] Nenhum comando 'check' encontrado. Configure em CLAUDE.md / package.json / composer.json / Makefile." >&2
  exit 0
fi

if [ "$status" -ne 0 ]; then
  # Pega primeira linha não-vazia de erro
  first_error=$(echo "$output" | grep -E '(error|fail|FAIL|Error)' | head -1)
  [ -z "$first_error" ] && first_error=$(echo "$output" | tail -10 | head -1)

  cat <<EOF
{
  "decision": "block",
  "reason": "Suite de verificação está vermelha. Primeiro erro: $first_error. Rode 'check' localmente, corrija, e tente novamente."
}
EOF
  exit 0
fi

exit 0
