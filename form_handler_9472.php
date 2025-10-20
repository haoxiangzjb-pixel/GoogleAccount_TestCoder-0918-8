<?php
// Form Handler Script
// This script processes form data and saves it to a file

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define the file to save form data
$data_file = 'form_data.txt';

// Function to sanitize input data
function sanitizeInput($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Check if the form was submitted
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    // Process form data
    $name = isset($_POST['name']) ? sanitizeInput($_POST['name']) : '';
    $email = isset($_POST['email']) ? sanitizeInput($_POST['email']) : '';
    $message = isset($_POST['message']) ? sanitizeInput($_POST['message']) : '';
    
    // Validate required fields
    $errors = [];
    if (empty($name)) {
        $errors[] = "Name is required";
    }
    if (empty($email)) {
        $errors[] = "Email is required";
    } elseif (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
        $errors[] = "Invalid email format";
    }
    
    if (empty($message)) {
        $errors[] = "Message is required";
    }
    
    // If no errors, save the data
    if (empty($errors)) {
        // Prepare data for saving
        $form_data = [
            'name' => $name,
            'email' => $email,
            'message' => $message,
            'timestamp' => date('Y-m-d H:i:s')
        ];
        
        // Convert to string format
        $data_string = "Name: " . $form_data['name'] . "\n";
        $data_string .= "Email: " . $form_data['email'] . "\n";
        $data_string .= "Message: " . $form_data['message'] . "\n";
        $data_string .= "Timestamp: " . $form_data['timestamp'] . "\n";
        $data_string .= "--------------------------\n";
        
        // Save to file
        if (file_put_contents($data_file, $data_string, FILE_APPEND | LOCK_EX)) {
            $success_message = "Form submitted successfully!";
        } else {
            $errors[] = "Error saving form data.";
        }
    }
    
    // Display result
    if (!empty($errors)) {
        echo "<h2>Error(s) occurred:</h2>";
        echo "<ul>";
        foreach ($errors as $error) {
            echo "<li>" . $error . "</li>";
        }
        echo "</ul>";
        echo '<a href="javascript:history.back()">Go back</a>';
    } elseif (isset($success_message)) {
        echo "<h2>" . $success_message . "</h2>";
        echo "<p>Thank you for your submission. We'll get back to you soon.</p>";
        echo '<a href="javascript:history.back()">Submit another form</a>';
    }
} else {
    // Display the form if accessed directly without POST
    ?>
    <!DOCTYPE html>
    <html lang="en">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Form Handler</title>
        <style>
            body { font-family: Arial, sans-serif; max-width: 600px; margin: 50px auto; padding: 20px; }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea { width: 100%; padding: 8px; border: 1px solid #ccc; border-radius: 4px; }
            textarea { height: 100px; }
            input[type="submit"] { background-color: #4CAF50; color: white; padding: 12px 20px; border: none; cursor: pointer; }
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
                <textarea id="message" name="message" required></textarea>
            </div>
            
            <input type="submit" value="Submit">
        </form>
    </body>
    </html>
    <?php
}
?>