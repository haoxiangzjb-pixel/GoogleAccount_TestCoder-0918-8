<?php
// Form processing script
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';

    // Validate form data
    $errors = [];
    if (empty($name)) {
        $errors[] = 'Name is required';
    }
    if (empty($email)) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format';
    }

    if (empty($errors)) {
        // Save form data to a file
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        $json_data = json_encode($data, JSON_PRETTY_PRINT);
        file_put_contents('form_data.json', $json_data . "\n", FILE_APPEND | LOCK_EX);
        
        echo "Form submitted successfully!";
    } else {
        echo "Errors:\n";
        foreach ($errors as $error) {
            echo "- " . $error . "\n";
        }
    }
} else {
    // Display form
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Example</title>
    </head>
    <body>
        <h2>Contact Form</h2>
        <form method="post" action="">
            <div>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required><br>
            </div>
            <div>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required><br>
            </div>
            <div>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea><br>
            </div>
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>
    <?php
}
?>