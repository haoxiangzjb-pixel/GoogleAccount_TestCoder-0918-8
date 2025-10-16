<?php
// PHP script to handle form processing
// This script processes form data and saves it to a file

// Set content type to HTML for response
header('Content-Type: text/html; charset=utf-8');

// Check if the request method is POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize and collect form data
    $name = isset($_POST['name']) ? htmlspecialchars(trim($_POST['name'])) : '';
    $email = isset($_POST['email']) ? htmlspecialchars(trim($_POST['email'])) : '';
    $message = isset($_POST['message']) ? htmlspecialchars(trim($_POST['message'])) : '';
    
    // Validate required fields
    $errors = [];
    if (empty($name)) {
        $errors[] = 'Name is required.';
    }
    
    if (empty($email)) {
        $errors[] = 'Email is required.';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Invalid email format.';
    }
    
    // If no errors, process the data
    if (empty($errors)) {
        // Prepare data for saving
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Convert to JSON string
        $json_data = json_encode($data, JSON_PRETTY_PRINT);
        
        // Generate a unique filename with timestamp
        $filename = 'form_data_' . date('Y-m-d_H-i-s') . '_' . uniqid() . '.json';
        $filepath = __DIR__ . '/' . $filename;
        
        // Save the data to a file
        if (file_put_contents($filepath, $json_data)) {
            echo "<h2>Form submitted successfully!</h2>";
            echo "<p>Data saved to file: <code>{$filename}</code></p>";
            echo "<h3>Submitted Data:</h3>";
            echo "<p><strong>Name:</strong> {$name}</p>";
            echo "<p><strong>Email:</strong> {$email}</p>";
            echo "<p><strong>Message:</strong> {$message}</p>";
        } else {
            echo "<h2>Error saving data!</h2>";
            echo "<p>There was an error saving your form data.</p>";
        }
    } else {
        // Display errors
        echo "<h2>Form submission failed!</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li style='color: red;'>{$error}</li>";
        }
        echo "</ul>";
        echo "<p><a href='javascript:history.back()'>Go back to form</a></p>";
    }
} else {
    // If not a POST request, show a simple form for testing
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Test Form</title>
    </head>
    <body>
        <h2>Test Form</h2>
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
            <div>
                <input type="submit" value="Submit">
            </div>
        </form>
    </body>
    </html>
    <?php
}
?>