#!/usr/bin/env bash
# Bloqueia comandos bash destrutivos.
# Lê stdin (JSON do Claude Code) e retorna exit 2 se bloqueado.
#
# Para testar manualmente:
#   echo '{"tool_input":{"command":"rm -rf /"}}' | .claude/hooks/block-destructive-bash.sh

set -euo pipefail

# Lê o input JSON do stdin
input=$(cat)

# Extrai o comando — funciona com jq se disponível, senão fallback grep
if command -v jq >/dev/null 2>&1; then
  cmd=$(echo "$input" | jq -r '.tool_input.command // ""')
else
  cmd=$(echo "$input" | grep -oE '"command"[[:space:]]*:[[:space:]]*"[^"]*"' | head -1 | sed 's/.*: *"\(.*\)"/\1/')
fi

# Lista de padrões bloqueados (regex estendido)
blocked_patterns=(
  'rm[[:space:]]+-rf?[[:space:]]+/'             # rm -rf /
  'rm[[:space:]]+-rf?[[:space:]]+~'             # rm -rf ~
  'rm[[:space:]]+-rf?[[:space:]]+\$HOME'        # rm -rf $HOME
  'rm[[:space:]]+-rf?[[:space:]]+\*'            # rm -rf *
  'git[[:space:]]+push[[:space:]]+.*--force[^-]' # git push --force (sem --force-with-lease)
  'git[[:space:]]+push[[:space:]]+.*-f[[:space:]]' # git push -f
  'DROP[[:space:]]+(TABLE|DATABASE|SCHEMA)'     # DROP TABLE/DATABASE/SCHEMA
  'TRUNCATE[[:space:]]+TABLE'                   # TRUNCATE
  'chmod[[:space:]]+777'                        # chmod 777
  'curl[[:space:]]+.*\|[[:space:]]*sh'          # curl | sh
  'wget[[:space:]]+.*\|[[:space:]]*sh'          # wget | sh
  ':\(\)\{[[:space:]]*:\|:&'                    # fork bomb
  'mkfs\.'                                      # mkfs.*
  'dd[[:space:]]+if=.*of=/dev/'                 # dd to device
  '>[[:space:]]*/dev/sd'                        # write to disk device
)

for pattern in "${blocked_patterns[@]}"; do
  if echo "$cmd" | grep -qiE "$pattern"; then
    echo "[block-destructive-bash] Comando bloqueado: matched pattern \`$pattern\`" >&2
    echo "[block-destructive-bash] Comando: $cmd" >&2
    echo "[block-destructive-bash] Se realmente precisa rodar isso, faça manualmente fora do agente." >&2
    exit 2
  fi
done

# Permite
exit 0
