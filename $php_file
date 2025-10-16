<?php
// MySQL Database Connection Script

$servername = 'localhost';
$username = 'your_username';
$password = 'your_password';
$database = 'your_database';

try {
    $pdo = new PDO("mysql:host=$servername;dbname=$database", $username, $password);
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    echo "Connected successfully to MySQL database";
} catch(PDOException $e) {
    echo "Connection failed: " . $e->getMessage();
}

// Alternative MySQLi connection method
/*
$conn = new mysqli($servername, $username, $password, $database);

if ($conn->connect_error) {
    die("Connection failed: " . $conn->connect_error);
}
echo "Connected successfully using MySQLi";
*/
?>
