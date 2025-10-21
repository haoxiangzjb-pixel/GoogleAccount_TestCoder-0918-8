#!/bin/bash

# Скрипт для получения списка процессов и сохранения в файл со случайным именем

# Получаем список процессов
processes=$(ps aux)

# Генерируем случайное имя файла
random_filename="processes_$(date +%s)_$((RANDOM % 100000)).txt"

# Сохраняем список процессов в файл
echo "$processes" > "$random_filename"

echo "Список процессов сохранен в файл: $random_filename"