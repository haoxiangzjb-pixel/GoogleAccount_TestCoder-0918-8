import random
import string

# Определяем структуру пользователя
class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создаем экземпляр пользователя
user = User("Alice", 30)

# Генерируем случайное имя файла
random_filename = ''.join(random.choices(string.ascii_letters + string.digits, k=10))
filename = f"{random_filename}.txt"

# Сохраняем информацию о пользователе в файл
with open(filename, 'w', encoding='utf-8') as file:
    file.write(f"Имя: {user.name}\n")
    file.write(f"Возраст: {user.age}\n")

print(f"Пользователь сохранен в файл: {filename}")