<?php
/**
 * Form Processing Script
 * Handles form submissions, validates data, and saves to a file
 */

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Function to validate email
function validateEmail($email) {
    return filter_var($email, FILTER_VALIDATE_EMAIL);
}

// Function to validate required fields
function validateRequired($field, $fieldName) {
    if (empty($field)) {
        return "$fieldName is required.<br>";
    }
    return "";
}

// Process form only if it's a POST request
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $errors = "";
    
    // Process and validate form fields
    $name = sanitizeInput($_POST["name"] ?? "");
    $email = sanitizeInput($_POST["email"] ?? "");
    $message = sanitizeInput($_POST["message"] ?? "");
    
    // Validate required fields
    $errors .= validateRequired($name, "Name");
    $errors .= validateRequired($email, "Email");
    $errors .= validateRequired($message, "Message");
    
    // Validate email format
    if (!validateEmail($email)) {
        $errors .= "Invalid email format.<br>";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Prepare data for saving
        $entry = date('Y-m-d H:i:s') . " | Name: $name | Email: $email | Message: $message\n";
        
        // Save to a log file
        $logFile = "form_submissions.log";
        if (file_put_contents($logFile, $entry, FILE_APPEND | LOCK_EX)) {
            echo "<h2>Form Submitted Successfully!</h2>";
            echo "<p>Thank you, <strong>$name</strong>, for your message. We'll contact you at <strong>$email</strong>.</p>";
            echo "<p>Your message: <em>$message</em></p>";
        } else {
            echo "<h2>Error!</h2>";
            echo "<p>There was an issue saving your form data.</p>";
        }
    } else {
        // Display errors
        echo "<h2>Form Errors:</h2>";
        echo "<div style='color: red;'>$errors</div>";
        echo "<p><a href='javascript:history.back()'>Go back and fix the errors</a></p>";
    }
} else {
    // Display the form if not submitted yet
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Processing Example</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            input[type="submit"] { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; cursor: pointer; }
            input[type="submit"]:hover { background-color: #45a049; }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" required>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message" rows="5" required></textarea>
            </div>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>
    <?php
}
?>