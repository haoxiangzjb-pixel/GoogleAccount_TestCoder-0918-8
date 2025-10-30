<?php
/**
 * Form Processing Script
 * Handles form submissions with validation and sanitization
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define allowed methods
$allowed_methods = ['GET', 'POST'];
if (!in_array($_SERVER['REQUEST_METHOD'], $allowed_methods)) {
    http_response_code(405);
    die('Method not allowed');
}

// Process form submission
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Sanitize and validate input data
    $name = isset($_POST['name']) ? trim(filter_input(INPUT_POST, 'name', FILTER_SANITIZE_STRING)) : '';
    $email = isset($_POST['email']) ? trim(filter_input(INPUT_POST, 'email', FILTER_SANITIZE_EMAIL)) : '';
    $message = isset($_POST['message']) ? trim(filter_input(INPUT_POST, 'message', FILTER_SANITIZE_STRING)) : '';
    $age = isset($_POST['age']) ? filter_input(INPUT_POST, 'age', FILTER_VALIDATE_INT) : null;
    
    // Validation errors array
    $errors = [];
    
    // Validate name
    if (empty($name)) {
        $errors[] = 'Name is required';
    } elseif (strlen($name) < 2) {
        $errors[] = 'Name must be at least 2 characters long';
    }
    
    // Validate email
    if (empty($email)) {
        $errors[] = 'Email is required';
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = 'Please enter a valid email address';
    }
    
    // Validate age if provided
    if ($age !== null && ($age < 1 || $age > 120)) {
        $errors[] = 'Age must be between 1 and 120';
    }
    
    // Validate message
    if (empty($message)) {
        $errors[] = 'Message is required';
    } elseif (strlen($message) < 5) {
        $errors[] = 'Message must be at least 5 characters long';
    }
    
    // If no errors, process the form
    if (empty($errors)) {
        // In a real application, you would save to database, send email, etc.
        // For this example, we'll just display a success message
        $success = true;
        $success_message = "Form submitted successfully!<br>";
        $success_message .= "Name: " . htmlspecialchars($name, ENT_QUOTES, 'UTF-8') . "<br>";
        $success_message .= "Email: " . htmlspecialchars($email, ENT_QUOTES, 'UTF-8') . "<br>";
        $success_message .= "Age: " . ($age !== null ? htmlspecialchars($age, ENT_QUOTES, 'UTF-8') : 'Not provided') . "<br>";
        $success_message .= "Message: " . htmlspecialchars($message, ENT_QUOTES, 'UTF-8') . "<br>";
        
        // Optionally save to a file
        $log_data = date('Y-m-d H:i:s') . " - Name: $name, Email: $email, Age: $age, Message: $message\n";
        file_put_contents('form_submissions.log', $log_data, FILE_APPEND | LOCK_EX);
    }
}
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler Example</title>
    <style>
        body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; font-weight: bold; }
        input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
        button { background-color: #4CAF50; color: white; padding: 10px 15px; border: none; border-radius: 4px; cursor: pointer; }
        button:hover { background-color: #45a049; }
        .error { color: red; margin-bottom: 10px; }
        .success { color: green; margin-bottom: 10px; }
    </style>
</head>
<body>
    <h1>Form Processing Example</h1>
    
    <?php if (isset($errors) && !empty($errors)): ?>
        <div class="error">
            <p><strong>Please fix the following errors:</strong></p>
            <ul>
                <?php foreach ($errors as $error): ?>
                    <li><?php echo htmlspecialchars($error, ENT_QUOTES, 'UTF-8'); ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <?php if (isset($success) && $success): ?>
        <div class="success">
            <p><?php echo $success_message; ?></p>
        </div>
    <?php endif; ?>
    
    <form method="post" action="">
        <div class="form-group">
            <label for="name">Name *</label>
            <input type="text" id="name" name="name" value="<?php echo isset($name) ? htmlspecialchars($name, ENT_QUOTES, 'UTF-8') : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email *</label>
            <input type="email" id="email" name="email" value="<?php echo isset($email) ? htmlspecialchars($email, ENT_QUOTES, 'UTF-8') : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="age">Age</label>
            <input type="number" id="age" name="age" value="<?php echo isset($age) ? htmlspecialchars($age, ENT_QUOTES, 'UTF-8') : ''; ?>" min="1" max="120">
        </div>
        
        <div class="form-group">
            <label for="message">Message *</label>
            <textarea id="message" name="message" rows="5" required><?php echo isset($message) ? htmlspecialchars($message, ENT_QUOTES, 'UTF-8') : ''; ?></textarea>
        </div>
        
        <button type="submit">Submit Form</button>
    </form>
</body>
</html>