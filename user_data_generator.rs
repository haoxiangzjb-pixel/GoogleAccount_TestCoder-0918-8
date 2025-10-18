// Определение структуры пользователя
#[derive(Debug, Clone)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    // Создание экземпляра пользователя
    let user = User {
        name: String::from("Алексей"),
        age: 30,
    };
    
    println!("Создан пользователь: {:?}", user);
    
    // Генерация случайного имени файла и сохранение данных
    save_user_to_random_file(&user);
}

// Функция для сохранения пользователя в файл со случайным именем
fn save_user_to_random_file(user: &User) {
    use std::fs::File;
    use std::io::Write;
    use std::time::{SystemTime, UNIX_EPOCH};
    
    // Генерация случайного имени файла на основе текущего времени
    let duration = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Время должно быть после эпохи UNIX");
    let random_filename = format!("user_data_{}.txt", duration.as_nanos());
    
    // Открытие файла для записи
    let mut file = File::create(&random_filename).expect("Не удалось создать файл");
    
    // Запись данных пользователя в файл
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Данные пользователя сохранены в файл: {}", random_filename);
}