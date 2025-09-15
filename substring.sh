#!/usr/bin/env bash
# substring.sh - Verifica se a primeira palavra está contida na segunda.
# Uso: ./substring.sh PALAVRA TEXTO
# - Usa 'grep -F -q' para busca literal e silenciosa.
# - Só imprime mensagem em caso de sucesso; caso contrário, não imprime nada.

# Requer exatamente 2 parâmetros; se não houver, sai silenciosamente
if [ "$#" -ne 2 ]; then
  exit 0
fi

# Lê as palavras
p="$1"
s="$2"

# Busca literal de p dentro de s, sem produzir saída (-q)
# '<<<' (here-string) envia o conteúdo de s para a entrada padrão do grep
if grep -F -q -- "$p" <<< "$s"; then
  echo "$p está contida em $s"
fi
