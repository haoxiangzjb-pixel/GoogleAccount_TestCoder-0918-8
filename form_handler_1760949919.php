<?php
/**
 * Form Processing Script
 * Handles form submission, validates data, and saves to a file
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
        return $fieldName . " is required.\n";
    }
    return "";
}

// Check if form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $errors = "";
    
    // Process name
    $name = sanitizeInput($_POST["name"] ?? "");
    $errors .= validateRequired($name, "Name");
    
    // Process email
    $email = sanitizeInput($_POST["email"] ?? "");
    $errors .= validateRequired($email, "Email");
    if (!empty($email) && !validateEmail($email)) {
        $errors .= "Invalid email format.\n";
    }
    
    // Process message
    $message = sanitizeInput($_POST["message"] ?? "");
    $errors .= validateRequired($message, "Message");
    
    // If no errors, save data
    if (empty($errors)) {
        // Prepare data to save
        $formData = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Convert to JSON string
        $jsonString = json_encode($formData, JSON_PRETTY_PRINT);
        
        // Create a unique filename based on timestamp
        $filename = "form_data_" . date('Y-m-d_H-i-s') . ".json";
        
        // Save to file
        if (file_put_contents($filename, $jsonString)) {
            echo "<h2>Form Submitted Successfully!</h2>";
            echo "<p>Thank you, $name. Your message has been saved.</p>";
            echo "<p>Saved to file: $filename</p>";
        } else {
            echo "<h2>Error</h2>";
            echo "<p>There was an error saving your form data.</p>";
        }
    } else {
        // Display errors
        echo "<h2>Form Submission Error</h2>";
        echo "<p>Please correct the following errors:</p>";
        echo "<pre>$errors</pre>";
        echo "<a href='javascript:history.back()'>Go Back</a>";
    }
} else {
    // Display the form if not submitted
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            button { background-color: #4CAF50; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #45a049; }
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
            
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>