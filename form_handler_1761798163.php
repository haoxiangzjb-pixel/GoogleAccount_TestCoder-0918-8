<?php
// PHP Form Processing Script
// Generated with random filename

// Set content type
header('Content-Type: text/html; charset=utf-8');

// Define the form processing function
function processForm() {
    // Check if form was submitted using POST method
    if ($_SERVER['REQUEST_METHOD'] === 'POST') {
        // Collect form data
        $name = isset($_POST['name']) ? htmlspecialchars(trim($_POST['name'])) : '';
        $email = isset($_POST['email']) ? htmlspecialchars(trim($_POST['email'])) : '';
        $message = isset($_POST['message']) ? htmlspecialchars(trim($_POST['message'])) : '';
        
        // Validation
        $errors = [];
        
        if (empty($name)) {
            $errors[] = "Name is required.";
        }
        
        if (empty($email)) {
            $errors[] = "Email is required.";
        } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $errors[] = "Invalid email format.";
        }
        
        if (empty($message)) {
            $errors[] = "Message is required.";
        }
        
        // If no errors, process the data
        if (empty($errors)) {
            // In a real application, you might save to database, send email, etc.
            $data = [
                'name' => $name,
                'email' => $email,
                'message' => $message,
                'timestamp' => date('Y-m-d H:i:s')
            ];
            
            // Save to a file (in real app, use database)
            $logFile = 'form_submissions.json';
            $existingData = [];
            
            if (file_exists($logFile)) {
                $existingData = json_decode(file_get_contents($logFile), true) ?: [];
            }
            
            $existingData[] = $data;
            file_put_contents($logFile, json_encode($existingData, JSON_PRETTY_PRINT));
            
            // Success response
            return [
                'status' => 'success',
                'message' => 'Form submitted successfully! Thank you for your message, ' . $name . '.'
            ];
        } else {
            // Error response
            return [
                'status' => 'error',
                'message' => 'Please correct the following errors:',
                'errors' => $errors
            ];
        }
    }
    
    return null; // No form submission
}

// Process the form
$result = processForm();

// HTML Form
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PHP Form Handler</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 50px auto;
            padding: 20px;
        }
        .form-group {
            margin-bottom: 15px;
        }
        label {
            display: block;
            margin-bottom: 5px;
            font-weight: bold;
        }
        input, textarea {
            width: 100%;
            padding: 8px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }
        textarea {
            height: 100px;
        }
        button {
            background-color: #4CAF50;
            color: white;
            padding: 10px 15px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #45a049;
        }
        .success {
            color: green;
            padding: 10px;
            background-color: #d4edda;
            border: 1px solid #c3e6cb;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        .error {
            color: red;
            padding: 10px;
            background-color: #f8d7da;
            border: 1px solid #f5c6cb;
            border-radius: 4px;
            margin-bottom: 15px;
        }
        .error-list {
            margin-top: 5px;
        }
    </style>
</head>
<body>
    <h1>Contact Form</h1>
    
    <?php if ($result && $result['status'] === 'success'): ?>
        <div class="success"><?php echo $result['message']; ?></div>
    <?php elseif ($result && $result['status'] === 'error'): ?>
        <div class="error">
            <p><?php echo $result['message']; ?></p>
            <ul class="error-list">
                <?php foreach ($result['errors'] as $error): ?>
                    <li><?php echo $error; ?></li>
                <?php endforeach; ?>
            </ul>
        </div>
    <?php endif; ?>
    
    <form method="post" action="">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($_POST['name']) ? htmlspecialchars($_POST['name']) : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="email" id="email" name="email" value="<?php echo isset($_POST['email']) ? htmlspecialchars($_POST['email']) : ''; ?>" required>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" required><?php echo isset($_POST['message']) ? htmlspecialchars($_POST['message']) : ''; ?></textarea>
        </div>
        
        <button type="submit">Submit</button>
    </form>
</body>
</html>