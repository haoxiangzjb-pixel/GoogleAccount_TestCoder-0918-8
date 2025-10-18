#!/bin/bash

# Проверяем, передан ли аргумент
if [ $# -ne 1 ]; then
    echo "Использование: $0 <имя_файла>"
    exit 1
fi

# Получаем имя файла из аргумента
original_file="$1"

# Проверяем, существует ли файл
if [ ! -f "$original_file" ]; then
    echo "Файл $original_file не существует"
    exit 1
fi

# Генерируем имя резервной копии
backup_name="${original_file}.backup.$(date +%Y%m%d_%H%M%S)"

# Создаем резервную копию
cp "$original_file" "$backup_name"

echo "Создана резервная копия: $backup_name"