import random
import string

def generate_random_filename():
    """Генерирует случайное имя файла с расширением .py"""
    letters = string.ascii_lowercase
    return ''.join(random.choice(letters) for i in range(10)) + '.py'

def hello_world():
    """Функция, которая выводит 'Привет, мир!'"""
    print('Привет, мир!')

# Генерируем случайное имя файла
random_filename = generate_random_filename()

# Записываем функцию в файл
with open(random_filename, 'w', encoding='utf-8') as f:
    f.write('def hello_world():\n    print("Привет, мир!")\n\n# Вызов функции\nhello_world()\n')

print(f'Файл создан: {random_filename}')