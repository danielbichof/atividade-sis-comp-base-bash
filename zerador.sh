#!/usr/bin/env bash
# zerador.sh - Diminui o número até zero mostrando uma linha com todos os valores.
# Uso: ./zerador.sh N
# Comentários:
# - Usa um laço 'for' com aritmética do Bash.
# - 'printf' imprime sem quebra de linha; no final imprime uma quebra de linha.

# Verifica se recebeu exatamente 1 parâmetro
if [ "$#" -ne 1 ]; then
  echo "Uso: $0 NUMERO" >&2
  exit 1
fi

# Lê o número inicial
n="$1"

# Loop decrescente de n até 0, imprimindo na mesma linha
for ((i=n; i>=0; i--)); do
  # Imprime o valor seguido de espaço, sem quebra de linha
  printf "%s " "$i"
done
# Imprime a quebra de linha final
printf "\n"
