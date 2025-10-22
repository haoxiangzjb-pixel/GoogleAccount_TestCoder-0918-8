<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Check if form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name'], ENT_QUOTES, 'UTF-8') : '';
    $email = isset($_POST['email']) ? filter_var($_POST['email'], FILTER_SANITIZE_EMAIL) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message'], ENT_QUOTES, 'UTF-8') : '';
    
    // Validate required fields
    $errors = [];
    if (empty($name)) {
        $errors[] = 'Name is required';
    }
    if (empty($email) || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Valid email is required';
    }
    if (empty($message)) {
        $errors[] = 'Message is required';
    }
    
    // If no errors, save data
    if (empty($errors)) {
        // Prepare data to save
        $data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Save to a file (in JSON format for easy reading)
        $filename = 'form_submissions_' . date('Y-m-d') . '.json';
        $filepath = __DIR__ . '/' . $filename;
        
        // Read existing data if file exists
        $allData = [];
        if (file_exists($filepath)) {
            $content = file_get_contents($filepath);
            $allData = json_decode($content, true) ?: [];
        }
        
        // Add new submission
        $allData[] = $data;
        
        // Write back to file
        file_put_contents($filepath, json_encode($allData, JSON_PRETTY_PRINT));
        
        // Success response
        echo "<!DOCTYPE html>
<html>
<head>
    <title>Form Submission Result</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .success { color: green; padding: 10px; border: 1px solid green; background-color: #e8f5e8; }
    </style>
</head>
<body>
    <div class='success'>
        <h2>Thank you for your submission!</h2>
        <p>Name: " . $data['name'] . "</p>
        <p>Email: " . $data['email'] . "</p>
        <p>Message: " . $data['message'] . "</p>
        <p>Submitted at: " . $data['timestamp'] . "</p>
        <p><a href=''>Submit another form</a></p>
    </div>
</body>
</html>";
    } else {
        // Display errors
        echo "<!DOCTYPE html>
<html>
<head>
    <title>Form Submission Result</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .error { color: red; padding: 10px; border: 1px solid red; background-color: #ffe8e8; }
        .form-container { max-width: 500px; margin: 20px 0; }
        input, textarea { width: 100%; padding: 8px; margin: 5px 0; }
        input[type='submit'] { width: auto; background-color: #4CAF50; color: white; padding: 10px 20px; }
    </style>
</head>
<body>
    <div class='error'>
        <h2>Please fix the following errors:</h2>
        <ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>
    </div>
    
    <div class='form-container'>
        <h2>Form Submission</h2>
        <form method='post'>
            <label for='name'>Name:</label><br>
            <input type='text' id='name' name='name' value='" . $name . "' required><br><br>
            
            <label for='email'>Email:</label><br>
            <input type='email' id='email' name='email' value='" . $email . "' required><br><br>
            
            <label for='message'>Message:</label><br>
            <textarea id='message' name='message' rows='5' required>" . $message . "</textarea><br><br>
            
            <input type='submit' value='Submit'>
        </form>
    </div>
</body>
</html>";
    }
} else {
    // Display the form if not submitted
    echo "<!DOCTYPE html>
<html>
<head>
    <title>Contact Form</title>
    <style>
        body { font-family: Arial, sans-serif; margin: 40px; }
        .form-container { max-width: 500px; margin: 20px 0; }
        input, textarea { width: 100%; padding: 8px; margin: 5px 0; }
        input[type='submit'] { width: auto; background-color: #4CAF50; color: white; padding: 10px 20px; }
    </style>
</head>
<body>
    <div class='form-container'>
        <h2>Contact Form</h2>
        <form method='post'>
            <label for='name'>Name:</label><br>
            <input type='text' id='name' name='name' required><br><br>
            
            <label for='email'>Email:</label><br>
            <input type='email' id='email' name='email' required><br><br>
            
            <label for='message'>Message:</label><br>
            <textarea id='message' name='message' rows='5' required></textarea><br><br>
            
            <input type='submit' value='Submit'>
        </form>
    </div>
</body>
</html>";
}
?>