<?php
/**
 * Form Processing Script
 * Handles form submissions and processes the data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Define allowed methods
$allowed_methods = ['GET', 'POST'];

// Check if the request method is allowed
if (!in_array($_SERVER['REQUEST_METHOD'], $allowed_methods)) {
    http_response_code(405);
    die('Method not allowed');
}

// Function to sanitize input data
function sanitize_input($data) {
    $data = trim($data);
    $data = stripslashes($data);
    $data = htmlspecialchars($data);
    return $data;
}

// Process form if submitted via POST
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Initialize variables
    $name = $email = $message = "";
    $name_err = $email_err = $message_err = "";
    $has_errors = false;

    // Process name
    if (empty($_POST["name"])) {
        $name_err = "Name is required";
        $has_errors = true;
    } else {
        $name = sanitize_input($_POST["name"]);
        // Check if name only contains letters and whitespace
        if (!preg_match("/^[a-zA-Z-' ]*$/", $name)) {
            $name_err = "Only letters and white space allowed";
            $has_errors = true;
        }
    }

    // Process email
    if (empty($_POST["email"])) {
        $email_err = "Email is required";
        $has_errors = true;
    } else {
        $email = sanitize_input($_POST["email"]);
        // Check if email address is well-formed
        if (!filter_var($email, FILTER_VALIDATE_EMAIL)) {
            $email_err = "Invalid email format";
            $has_errors = true;
        }
    }

    // Process message
    if (empty($_POST["message"])) {
        $message_err = "Message is required";
        $has_errors = true;
    } else {
        $message = sanitize_input($_POST["message"]);
    }

    // If no errors, process the data (save to file, database, etc.)
    if (!$has_errors) {
        // In this example, we'll save the data to a text file
        $data = "Name: " . $name . "\n";
        $data .= "Email: " . $email . "\n";
        $data .= "Message: " . $message . "\n";
        $data .= "Submitted at: " . date("Y-m-d H:i:s") . "\n";
        $data .= "-------------------------\n";

        // Save to file
        $filename = "form_submissions_" . date("Y-m-d") . ".txt";
        file_put_contents($filename, $data, FILE_APPEND | LOCK_EX);

        // Success message
        $success_msg = "Form submitted successfully!";
    }
}

// Display the form
function displayForm($name = '', $email = '', $message = '', $name_err = '', $email_err = '', $message_err = '', $success_msg = '') {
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
            .form-group {
                margin-bottom: 15px;
            }
            label {
                display: block;
                margin-bottom: 5px;
                font-weight: bold;
            }
            input[type="text"], input[type="email"], textarea {
                width: 100%;
                padding: 8px;
                border: 1px solid #ccc;
                border-radius: 4px;
                box-sizing: border-box;
            }
            textarea {
                height: 100px;
            }
            .error {
                color: red;
                font-size: 0.9em;
            }
            .success {
                color: green;
                font-weight: bold;
            }
            .submit-btn {
                background-color: #4CAF50;
                color: white;
                padding: 10px 20px;
                border: none;
                border-radius: 4px;
                cursor: pointer;
            }
            .submit-btn:hover {
                background-color: #45a049;
            }
        </style>
    </head>
    <body>
        <h1>Contact Form</h1>
        
        <?php if (!empty($success_msg)): ?>
            <div class="success"><?php echo $success_msg; ?></div>
        <?php endif; ?>
        
        <form method="post" action="<?php echo htmlspecialchars($_SERVER["PHP_SELF"]); ?>">
            <div class="form-group">
                <label for="name">Name:</label>
                <input type="text" id="name" name="name" value="<?php echo $name; ?>">
                <span class="error"><?php echo $name_err; ?></span>
            </div>
            
            <div class="form-group">
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" value="<?php echo $email; ?>">
                <span class="error"><?php echo $email_err; ?></span>
            </div>
            
            <div class="form-group">
                <label for="message">Message:</label>
                <textarea id="message" name="message"><?php echo $message; ?></textarea>
                <span class="error"><?php echo $message_err; ?></span>
            </div>
            
            <button type="submit" class="submit-btn">Submit</button>
        </form>
    </body>
    </html>
    <?php
}

// Show form with any previously submitted values and errors
if ($_SERVER['REQUEST_METHOD'] === 'GET' || $has_errors || !empty($success_msg)) {
    displayForm($name ?? '', $email ?? '', $message ?? '', $name_err ?? '', $email_err ?? '', $message_err ?? '', $success_msg ?? '');
}
?>