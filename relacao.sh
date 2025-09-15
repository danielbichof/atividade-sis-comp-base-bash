#!/usr/bin/env bash
# relacao.sh - Recebe dois números e mostra a relação entre eles.
# Uso: ./relacao.sh A B
# - "$1" e "$2" são os dois parâmetros.
# - Testes numéricos usam os operadores -lt (menor), -gt (maior), -eq (igual).
# - "echo" imprime a mensagem.

# Verifica se recebeu exatamente 2 parâmetros
if [ "$#" -ne 2 ]; then
  # Mostra uso e sai com código de erro
  echo "Uso: $0 NUMERO1 NUMERO2" >&2
  exit 1
fi

# Lê os parâmetros
a="$1"
b="$2"

# Compara os números e imprime a relação
if [ "$a" -lt "$b" ]; then
  echo "$a é menor que $b"
elif [ "$a" -gt "$b" ]; then
  echo "$a é maior que $b"
else
  echo "$a é igual a $b"
fi
