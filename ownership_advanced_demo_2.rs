// Advanced Rust Ownership Demo
// This program demonstrates more complex ownership concepts in Rust

fn main() {
    // Demonstrating String vs &str and their ownership characteristics
    let owned_string = String::from("I am an owned string");
    let borrowed_string = "I am a string slice (&str)";
    
    println!("Owned: {}", owned_string);
    println!("Borrowed: {}", borrowed_string);
    
    // Demonstrating the difference in how they can be used
    let s1 = String::from("Hello");
    let s2 = String::from("World");
    
    // String concatenation with + takes ownership of the first operand
    let s3 = s1 + " "; // s1 is moved here, no longer valid
    // let s4 = s1 + "!"; // This would cause an error since s1 was moved
    let s5 = s3 + &s2; // We can still use s2 since it wasn't moved
    println!("{}", s5);
    
    // Demonstrating scopes and when values are dropped
    {
        let inner_scope_string = String::from("I exist only in this scope");
        println!("{}", inner_scope_string);
    } // inner_scope_string is dropped here
    
    // println!("{}", inner_scope_string); // This would cause a compile error
    
    // Demonstrating clone to create a deep copy when needed
    let original = String::from("I will be cloned");
    let clone = original.clone(); // Creates a deep copy, different from move
    println!("Original: {}", original); // This is now valid because of clone
    println!("Clone: {}", clone);
    
    // Demonstrating function return ownership
    let returned_string = give_ownership();
    println!("Returned string: {}", returned_string);
    
    // Demonstrating multiple return values and ownership
    let (s6, len) = calculate_length_with_ownership(String::from("Ownership example"));
    println!("String: {}, Length: {}", s6, len);
    
    // Demonstrating slice borrowing
    let my_string = String::from("Hello, world!");
    let slice1 = &my_string[0..5];  // Borrowing a slice
    let slice2 = &my_string[7..12]; // Borrowing another slice
    println!("Slice 1: {}, Slice 2: {}", slice1, slice2);
}

// Function that gives ownership to the caller
fn give_ownership() -> String {
    String::from("I am now owned by the calling function")
}

// Function that takes ownership and returns ownership of the string
// along with its length
fn calculate_length_with_ownership(s: String) -> (String, usize) {
    let length = s.len();
    (s, length) // Return both the string (giving ownership back) and its length
}