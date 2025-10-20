<?php
// Randomly named form processing script
if (["REQUEST_METHOD"] === "POST") {
    // Process form data
     = isset(["name"]) ? htmlspecialchars(["name"]) : "";
     = isset(["email"]) ? htmlspecialchars(["email"]) : "";
     = isset(["message"]) ? htmlspecialchars(["message"]) : "";
    
    // Validation
     = [];
    if (empty()) {
        [] = "Name is required";
    }
        [] = "Valid email is required";
    }
    if (empty()) {
        [] = "Message is required";
    }
    
    if (empty()) {
        // Save form data to a file
         = [
            "name" => ,
            "email" => ,
            "message" => ,
            "timestamp" => date("Y-m-d H:i:s")
        ];
        
         = json_encode() . "
";
        file_put_contents("form_submissions.log", , FILE_APPEND | LOCK_EX);
        
    } else {
        echo "Errors:
";
        foreach ( as ) {
            echo "- " .  . "
";
        }
    }
} else {
    // Display form if accessed via GET
    ?>
    <html>
    <head>
        <title>Form Example</title>
    </head>
    <body>
        <form method="post" action="">
            <div>
                <label for="name">Name:</label><br>
                <input type="text" id="name" name="name" required>
            </div>
            <div>
                <label for="email">Email:</label><br>
                <input type="email" id="email" name="email" required>
            </div>
            <div>
                <label for="message">Message:</label><br>
                <textarea id="message" name="message" required></textarea>
            </div>
            <button type="submit">Submit</button>
        </form>
    </body>
    </html>
    <?php
}
?>