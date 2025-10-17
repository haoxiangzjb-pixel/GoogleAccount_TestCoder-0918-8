<?php
/**
 * Form Processing Script
 * Handles form submission and saves data
 */

// Set content type to HTML
header('Content-Type: text/html; charset=utf-8');

// Function to generate a random string
function generateRandomString($length = 10) {
    $characters = '0123456789abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ';
    $randomString = '';
    for ($i = 0; $i < $length; $i++) {
        $randomString .= $characters[rand(0, strlen($characters) - 1)];
    }
    return $randomString;
}

// Check if the form was submitted
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    // Process form data
    $formData = [];
    
    // Sanitize and collect form data
    foreach ($_POST as $key => $value) {
        if (is_array($value)) {
            $formData[$key] = array_map('htmlspecialchars', $value);
        } else {
            $formData[$key] = htmlspecialchars($value, ENT_QUOTES, 'UTF-8');
        }
    }
    
    // Create a random filename
    $randomFileName = 'form_data_' . date('Y-m-d') . '_' . generateRandomString() . '.txt';
    
    // Prepare data to save
    $dataToSave = "Form Submission - " . date('Y-m-d H:i:s') . "\n";
    $dataToSave .= "------------------------\n";
    foreach ($formData as $key => $value) {
        if (is_array($value)) {
            $dataToSave .= "$key: " . implode(', ', $value) . "\n";
        } else {
            $dataToSave .= "$key: $value\n";
        }
    }
    $dataToSave .= "\n";
    
    // Save to file
    $filePath = __DIR__ . '/' . $randomFileName;
    file_put_contents($filePath, $dataToSave, FILE_APPEND | LOCK_EX);
    
    // Success response
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <meta name='viewport' content='width=device-width, initial-scale=1.0'>
        <title>Form Submitted</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .success { color: #28a745; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h1 class='success'>Form Submitted Successfully!</h1>
            <p>Your form data has been saved to: <strong>{$randomFileName}</strong></p>
            <p>Data saved:</p>
            <pre>{$dataToSave}</pre>
            <a href='./'>Back to Form</a>
        </div>
    </body>
    </html>";
} else {
    // Display a simple form for testing
    echo "<!DOCTYPE html>
    <html lang='en'>
    <head>
        <meta charset='UTF-8'>
        <meta name='viewport' content='width=device-width, initial-scale=1.0'>
        <title>Sample Form</title>
        <style>
            body { font-family: Arial, sans-serif; margin: 40px; background-color: #f5f5f5; }
            .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
            .form-group { margin-bottom: 15px; }
            label { display: block; margin-bottom: 5px; font-weight: bold; }
            input, textarea, select { width: 100%; padding: 8px; border: 1px solid #ddd; border-radius: 4px; }
            button { background-color: #007cba; color: white; padding: 10px 20px; border: none; border-radius: 4px; cursor: pointer; }
            button:hover { background-color: #005a87; }
        </style>
    </head>
    <body>
        <div class='container'>
            <h1>Sample Form</h1>
            <form method='POST' action=''>
                <div class='form-group'>
                    <label for='name'>Name:</label>
                    <input type='text' id='name' name='name' required>
                </div>
                
                <div class='form-group'>
                    <label for='email'>Email:</label>
                    <input type='email' id='email' name='email' required>
                </div>
                
                <div class='form-group'>
                    <label for='message'>Message:</label>
                    <textarea id='message' name='message' rows='4'></textarea>
                </div>
                
                <div class='form-group'>
                    <label for='subject'>Subject:</label>
                    <select id='subject' name='subject'>
                        <option value='general'>General Inquiry</option>
                        <option value='support'>Support</option>
                        <option value='feedback'>Feedback</option>
                    </select>
                </div>
                
                <button type='submit'>Submit Form</button>
            </form>
        </div>
    </body>
    </html>";
}
?>