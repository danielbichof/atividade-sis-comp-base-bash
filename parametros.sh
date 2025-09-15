#!/usr/bin/env bash
# parametros.sh - Mostra todos os parâmetros recebidos na linha de comando, contando-os.
# Comentários:
# - Usa 'shift' para descartar o primeiro parâmetro a cada iteração.
# - '$#' indica quantos parâmetros restam.
# - '$1' é o próximo parâmetro a ser exibido.

i=1
# Enquanto ainda houver parâmetros...
while [ "$#" -gt 0 ]; do
  echo "Parâmetro $i: $1"
  # Descarta o primeiro parâmetro e avança os demais
  shift
  # Incrementa o contador
  i=$((i+1))
done
