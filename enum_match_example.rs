use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

// Define an example enum
#[derive(Debug)]
enum Status {
    Active,
    Inactive,
    Pending,
    Error(String),
}

// Function to handle different enum values using match
fn handle_status(status: Status) -> String {
    match status {
        Status::Active => "The status is active".to_string(),
        Status::Inactive => "The status is inactive".to_string(),
        Status::Pending => "The status is pending".to_string(),
        Status::Error(msg) => format!("Error occurred: {}", msg),
    }
}

// Generate a random filename based on current timestamp
fn generate_random_filename() -> String {
    let now = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("Time went backwards");
    format!("output_{}.txt", now.as_secs())
}

fn main() {
    // Create different enum values to demonstrate match
    let statuses = vec![
        Status::Active,
        Status::Inactive,
        Status::Pending,
        Status::Error("Connection failed".to_string()),
    ];

    // Process each status and collect results
    let results: Vec<String> = statuses
        .into_iter()
        .map(|status| handle_status(status))
        .collect();

    // Generate a random filename
    let filename = generate_random_filename();
    
    // Write results to the file
    let mut file = File::create(&filename).expect("Unable to create file");
    
    for result in &results {
        writeln!(file, "{}", result).expect("Unable to write to file");
    }
    
    println!("Results saved to file: {}", filename);
    println!("File contents:");
    for result in results {
        println!("{}", result);
    }
}