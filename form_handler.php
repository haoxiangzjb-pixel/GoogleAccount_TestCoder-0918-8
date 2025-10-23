<?php
// Form handler script
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $name = isset($_POST['name']) ? htmlspecialchars($_POST['name']) : '';
    $email = isset($_POST['email']) ? htmlspecialchars($_POST['email']) : '';
    $message = isset($_POST['message']) ? htmlspecialchars($_POST['message']) : '';
    
    // Validate required fields
    if (empty($name) || empty($email)) {
        echo "Error: Name and email are required fields.";
        exit;
    }
    
    // Create data string to save
    $data = "Name: $name\n";
    $data .= "Email: $email\n";
    $data .= "Message: $message\n";
    $data .= "Submitted at: " . date('Y-m-d H:i:s') . "\n";
    $data .= "------------------------\n";
    
    // Generate random filename
    $random_filename = 'form_data_' . uniqid() . '.txt';
    $filepath = $random_filename;
    
    // Save data to file
    if (file_put_contents($filepath, $data, FILE_APPEND | LOCK_EX)) {
        echo "Form data successfully saved to file: $random_filename";
    } else {
        echo "Error: Could not save form data.";
    }
} else {
    // Display form if not submitted
    ?>
    <!DOCTYPE html>
    <html>
    <head>
        <title>Form Example</title>
    </head>
    <body>
        <h2>Sample Form</h2>
        <form method="post" action="">
            <p>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </p>
            <p>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </p>
            <p>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message"></textarea>
            </p>
            <p>
                <input type="submit" value="Submit">
            </p>
        </form>
    </body>
    </html>
    <?php
}
?>