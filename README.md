# Form Processing Script

This project contains a PHP script that handles form submissions. The script was automatically generated with a random filename as requested.

## Features

- Processes form data (name, email, message)
- Validates input data
- Sanitizes user input using `htmlspecialchars()`
- Validates email format using `filter_var()`
- Logs form submissions to a file
- Displays an HTML form for GET requests
- Shows validation errors if any

## File

The main script is located at: `/workspace/bc78a3f61c8fb4ad.php`

## Usage

To use this script, you would typically:
1. Place it on a web server with PHP support
2. Access it via a web browser to see the form
3. Submit the form to process the data

The form data will be saved to `form_submissions.log` in JSON format.