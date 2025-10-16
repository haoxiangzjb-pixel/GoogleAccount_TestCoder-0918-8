<?php
// Простой обработчик формы
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Здесь можно добавить валидацию и обработку данных формы
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    
    // Вывод полученных данных (в реальном приложении здесь будет сохранение в БД или отправка email)
    echo "Данные формы получены:<br>";
    echo "Имя: " . $name . "<br>";
    echo "Email: " . $email . "<br>";
} else {
    // Отображение формы, если это GET-запрос
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Пример формы</title>
    </head>
    <body>
        <form method="post" action="">
            <label for="name">Имя:</label><br>
            <input type="text" id="name" name="name"><br><br>
            
            <label for="email">Email:</label><br>
            <input type="email" id="email" name="email"><br><br>
            
            <input type="submit" value="Отправить">
        </form>
    </body>
    </html>
    <?php
}
?>