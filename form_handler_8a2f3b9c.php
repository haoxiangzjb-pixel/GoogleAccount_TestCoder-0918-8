<?php
/**
 * Form Processing Script
 * Handles form submission with validation and sanitization
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Define variables and initialize with empty values
    $name = $email = $message = "";
    $nameErr = $emailErr = $messageErr = "";
    
    // Process name field
    if (empty($_POST["name"])) {
        $nameErr = "Name is required";
    } else {
        $name = sanitizeInput($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $nameErr = "Only letters and white space allowed";
        }
    }
    
    // Process email field
    if (empty($_POST["email"])) {
        $emailErr = "Email is required";
    } else {
        $email = sanitizeInput($_POST["email"]);
        // Check if email address is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $emailErr = "Invalid email format";
        }
    }
    
    // Process message field
    if (empty($_POST["message"])) {
        $messageErr = "Message is required";
    } else {
        $message = sanitizeInput($_POST["message"]);
    }
    
    // If no errors, process the form data
    if (empty($nameErr) && empty($emailErr) && empty($messageErr)) {
        // Here you can add your form processing logic
        // For example, save to database, send email, etc.
        
        // For demonstration, we'll just save the data to a file
        $formData = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Save form data to a file
        $logFile = "form_submissions.txt";
        $logData = date('Y-m-d H:i:s') . " - Name: " . $name . ", Email: " . $email . ", Message: " . substr($message, 0, 50) . "...\n";
        file_put_contents($logFile, $logData, FILE_APPEND | LOCK_EX);
        
        // Success message
        $successMessage = "Form submitted successfully!";
    }
}

// Generate a random filename for this script
$randomFileName = 'form_handler_' . bin2hex(random_bytes(4)) . '.php';
?>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Form Handler</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            max-width: 600px;
            margin: 0 auto;
            padding: 20px;
        }
        .error {
            color: #d32f2f;
        }
        .success {
            color: #388e3c;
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
        input:focus, textarea:focus {
            outline: none;
            border-color: #1976d2;
        }
        button {
            background-color: #1976d2;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 4px;
            cursor: pointer;
        }
        button:hover {
            background-color: #1565c0;
        }
    </style>
</head>
<body>
    <h2>Form Processing Example</h2>
    
    <?php if (isset($successMessage)): ?>
        <p class="success"><?php echo $successMessage; ?></p>
    <?php endif; ?>
    
    <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
        <div class="form-group">
            <label for="name">Name:</label>
            <input type="text" id="name" name="name" value="<?php echo isset($name) ? $name : ''; ?>">
            <span class="error"><?php echo isset($nameErr) ? $nameErr : ''; ?></span>
        </div>
        
        <div class="form-group">
            <label for="email">Email:</label>
            <input type="text" id="email" name="email" value="<?php echo isset($email) ? $email : ''; ?>">
            <span class="error"><?php echo isset($emailErr) ? $emailErr : ''; ?></span>
        </div>
        
        <div class="form-group">
            <label for="message">Message:</label>
            <textarea id="message" name="message" rows="5"><?php echo isset($message) ? $message : ''; ?></textarea>
            <span class="error"><?php echo isset($messageErr) ? $messageErr : ''; ?></span>
        </div>
        
        <button type="submit">Submit</button>
    </form>
    
    <h3>Form Submission Log</h3>
    <p>This script saves form submissions to a text file. The data is sanitized before saving.</p>
</body>
</html>