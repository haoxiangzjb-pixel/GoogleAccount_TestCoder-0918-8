#!/bin/bash

# Получаем список процессов и сохраняем в файл со случайным именем
processes=$(ps aux)
random_filename=$(mktemp --suffix=.txt)
echo "$processes" > "$random_filename"
echo "Список процессов сохранен в файл: $random_filename"