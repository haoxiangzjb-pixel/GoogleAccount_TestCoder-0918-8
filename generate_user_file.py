import json
import random

# Эта структура соответствует Rust-структуре:
# #[derive(Serialize, Deserialize, Debug)]
# struct User {
#     name: String,
#     age: u32,
# }

class User:
    def __init__(self, name, age):
        self.name = name
        self.age = age

# Создание экземпляра
user = User(name="Alice", age=30)

# Генерация случайного имени файла
random_filename = f"user_data_{random.randint(0, 2**32-1)}.json"

# Сохранение в файл
with open(random_filename, 'w') as f:
    json.dump({"name": user.name, "age": user.age}, f)

print(f"User data saved to file: {random_filename}")