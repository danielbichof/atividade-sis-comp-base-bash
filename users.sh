#!/usr/bin/env bash
# users.sh - Mostra usuário (campo 1) e nome completo (campo 5) de /etc/passwd separados por TAB.
# Comentários:
# - 'cut -d:' separa campos por dois-pontos (':').
# - O campo 5 (GECOS) pode conter vírgulas; pegamos apenas a primeira parte antes da vírgula com outro 'cut'.
# - 'paste' junta as duas colunas com TAB.
# - Usa substituição de processo <(...) do Bash para conectar os comandos.

paste -d "$(printf '\t')" \
  <(cut -d: -f1 /etc/passwd) \
  <(cut -d: -f5 /etc/passwd | cut -d, -f1)
