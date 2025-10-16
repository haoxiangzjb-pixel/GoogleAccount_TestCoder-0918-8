use serde::{Serialize, Deserialize};
use std::fs::File;
use std::io::Write;
use rand::Rng;

#[derive(Serialize, Deserialize, Debug)]
struct User {
    name: String,
    age: u32,
}

fn main() {
    let user = User {
        name: String::from("Alice"),
        age: 30,
    };

    // Генерация случайного имени файла
    let mut rng = rand::thread_rng();
    let random_filename = format!("user_data_{}.json", rng.gen::<u32>());

    // Сериализация в JSON
    let json_data = serde_json::to_string(&user).expect("Serialization failed");

    // Сохранение в файл
    let mut file = File::create(&random_filename).expect("File creation failed");
    file.write_all(json_data.as_bytes()).expect("Write failed");

    println!("User data saved to file: {}", random_filename);
}