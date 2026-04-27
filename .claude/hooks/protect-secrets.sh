#!/usr/bin/env bash
# Protege contra leitura/escrita em arquivos sensíveis e contra commit de secrets.
# Lê stdin (JSON do Claude Code) e retorna exit 2 se bloqueado.

set -euo pipefail

input=$(cat)

if command -v jq >/dev/null 2>&1; then
  file_path=$(echo "$input" | jq -r '.tool_input.file_path // .tool_input.path // ""')
  content=$(echo "$input" | jq -r '.tool_input.content // .tool_input.new_string // ""')
else
  file_path=$(echo "$input" | grep -oE '"file_path"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*: *"\(.*\)"/\1/')
  content=$(echo "$input" | grep -oE '"content"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*: *"\(.*\)"/\1/')
fi

# Paths bloqueados (regex)
blocked_paths=(
  '\.env$'
  '\.env\.production'
  '\.env\..*\.local$'
  'id_rsa$'
  'id_ed25519$'
  '\.ssh/'
  '/credentials$'
  '/secrets/'
  'certs?/'
  '\.pfx$'
  '\.p12$'
  '\.pem$'
  '\.key$'
)

if [ -n "$file_path" ]; then
  for pattern in "${blocked_paths[@]}"; do
    if echo "$file_path" | grep -qE "$pattern"; then
      echo "[protect-secrets] Operação bloqueada em arquivo sensível: $file_path" >&2
      echo "[protect-secrets] Pattern: $pattern" >&2
      exit 2
    fi
  done
fi

# Padrões de secret no conteúdo
if [ -n "$content" ]; then
  secret_patterns=(
    'sk-[a-zA-Z0-9]{20,}'                    # OpenAI/Anthropic-style
    'AKIA[0-9A-Z]{16}'                       # AWS Access Key
    'AIza[0-9A-Za-z\-_]{35}'                 # Google API Key
    'ghp_[a-zA-Z0-9]{36}'                    # GitHub Personal Access Token
    'github_pat_[a-zA-Z0-9_]{82}'            # GitHub fine-grained PAT
    'BEGIN RSA PRIVATE KEY'
    'BEGIN OPENSSH PRIVATE KEY'
    'BEGIN PRIVATE KEY'
    'BEGIN ENCRYPTED PRIVATE KEY'
  )

  for pattern in "${secret_patterns[@]}"; do
    if echo "$content" | grep -qE "$pattern"; then
      echo "[protect-secrets] Conteúdo bloqueado: contém pattern de secret \`$pattern\`" >&2
      echo "[protect-secrets] Arquivo: $file_path" >&2
      echo "[protect-secrets] Use variável de ambiente ou secret manager." >&2
      exit 2
    fi
  done
fi

exit 0
