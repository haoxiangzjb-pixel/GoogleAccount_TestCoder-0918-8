import psutil
import random
import string

# Получаем список процессов
processes = psutil.process_iter()

# Генерируем случайное имя файла
random_filename = "processes_" + ''.join(random.choices(string.ascii_letters + string.digits, k=8)) + ".txt"

# Сохраняем список процессов в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    for process in processes:
        try:
            # Получаем информацию о процессе и записываем в файл
            f.write(f"Name: {process.name()}, PID: {process.pid}\n")
        except (psutil.NoSuchProcess, psutil.AccessDenied):
            # Игнорируем процессы, к которым нет доступа
            pass

print(f"Список процессов сохранен в файл: {random_filename}")