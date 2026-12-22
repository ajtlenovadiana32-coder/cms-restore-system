#!/usr/bin/env bash
set -euo pipefail
umask 077

if [[ $# -ne 2 ]]; then
  echo "Укажите архив и новый каталог"
  exit 1
fi

archive="$1"
target="$2"

if [[ ! -f "$archive" || -e "$target" || -L "$target" ]]; then
  echo "Архив не найден или каталог уже существует"
  exit 1
fi

# Использовать только доверенный учебный архив
tar -tzf "$archive" >/dev/null
mkdir -- "$target"
tar -xzf "$archive" -C "$target" \
  --no-same-owner --no-same-permissions

echo "Распаковка завершена"
echo "Проверьте структуру и права доступа"
