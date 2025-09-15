#!/usr/bin/env bash
# shells.sh - Lista todos os shells (campo 7) de /etc/passwd, sem repetição.
# Comentários:
# - 'cut -d: -f7' extrai o último campo (shell) de cada linha do /etc/passwd.
# - 'sort' ordena as linhas para que 'uniq' consiga remover duplicatas.
# - 'uniq' remove linhas repetidas adjacentes.

cut -d: -f7 /etc/passwd | sort | uniq
