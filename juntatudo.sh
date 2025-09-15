#!/usr/bin/env bash
# juntatudo.sh - Junta todos os parâmetros "grudados" em uma única palavra.
# Uso: ./juntatudo.sh [ARGS...]
# Comentários:
# - 'printf "%s"' imprime cada parâmetro exatamente como recebido, sem espaços.
# - No final, imprime uma quebra de linha.

# Imprime todos os parâmetros colados
printf "%s" "$@"
# Quebra de linha final
printf "\n"

# Alternativa (comentada) usando 'tr' para remover espaços do '$*':
# echo "$*" | tr -d ' '
