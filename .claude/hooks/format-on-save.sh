#!/usr/bin/env bash
# Formata o arquivo após edição.
# /bootstrap customiza este script para a stack do projeto.
#
# Stub default: detecta extensão e tenta formatters conhecidos se estiverem instalados.
# Falha silenciosamente se o formatter não está disponível (não bloqueia).

set -uo pipefail  # sem -e: queremos continuar mesmo se um formatter falhar

input=$(cat)

if command -v jq >/dev/null 2>&1; then
  file_path=$(echo "$input" | jq -r '.tool_input.file_path // .tool_input.path // ""')
else
  file_path=$(echo "$input" | grep -oE '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*: *"\(.*\)"/\1/')
fi

[ -z "$file_path" ] && exit 0
[ ! -f "$file_path" ] && exit 0

case "$file_path" in
  *.ts|*.tsx|*.js|*.jsx|*.mjs|*.cjs)
    command -v npx >/dev/null 2>&1 && npx --no-install prettier --write "$file_path" 2>/dev/null || true
    command -v npx >/dev/null 2>&1 && npx --no-install eslint --fix "$file_path" 2>/dev/null || true
    ;;
  *.php)
    [ -x ./vendor/bin/pint ] && ./vendor/bin/pint "$file_path" 2>/dev/null || true
    ;;
  *.py)
    command -v ruff >/dev/null 2>&1 && ruff format "$file_path" 2>/dev/null || true
    command -v ruff >/dev/null 2>&1 && ruff check --fix "$file_path" 2>/dev/null || true
    ;;
  *.go)
    command -v gofmt >/dev/null 2>&1 && gofmt -w "$file_path" 2>/dev/null || true
    ;;
  *.rs)
    command -v rustfmt >/dev/null 2>&1 && rustfmt "$file_path" 2>/dev/null || true
    ;;
  *.json|*.md|*.yml|*.yaml)
    command -v npx >/dev/null 2>&1 && npx --no-install prettier --write "$file_path" 2>/dev/null || true
    ;;
esac

exit 0
