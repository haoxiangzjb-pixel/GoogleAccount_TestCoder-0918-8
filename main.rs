use std::fs::File;
use std::io::Write;
use rand::distributions::Alphanumeric;
use rand::{thread_rng, Rng};

#[derive(Debug, Clone)]
pub struct User {
    pub name: String,
    pub age: u32,
}

impl User {
    pub fn new(name: String, age: u32) -> Self {
        User { name, age }
    }
}

fn main() {
    // Создаем экземпляр пользователя
    let user = User::new("Alice".to_string(), 30);
    
    // Генерируем случайное имя файла
    let random_filename: String = thread_rng()
        .sample_iter(&Alphanumeric)
        .take(10)
        .map(char::from)
        .collect();
    
    let filename = format!("{}.txt", random_filename);
    
    // Сохраняем информацию о пользователе в файл
    let mut file = File::create(&filename).expect("Не удалось создать файл");
    writeln!(file, "Имя: {}", user.name).expect("Не удалось записать имя");
    writeln!(file, "Возраст: {}", user.age).expect("Не удалось записать возраст");
    
    println!("Пользователь сохранен в файл: {}", filename);
}