// Rust Ownership Demonstration
// This code shows how Rust's ownership system works with examples

fn main() {
    println!("=== Rust Ownership Demo ===\n");

    // Example 1: Basic ownership transfer
    println!("1. Basic ownership transfer:");
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    let s2 = s1; // Ownership of the value in s1 is moved to s2
    // println!("s1 = {}", s1); // This would cause a compile error!
    println!("s2 = {}", s2);
    println!("After move: s1 is no longer valid\n");

    // Example 2: Function ownership transfer
    println!("2. Function ownership transfer:");
    let s3 = String::from("world");
    println!("Before function call: s3 = {}", s3);
    
    take_ownership(s3); // s3's value is moved into the function
    // println!("After function call: s3 = {}", s3); // This would cause a compile error!
    println!("After function call: s3 is no longer valid\n");

    // Example 3: Returning ownership
    println!("3. Returning ownership:");
    let s4 = String::from("Rust");
    println!("Before function: s4 = {}", s4);
    
    let s5 = give_ownership(s4); // s4 is moved to the function, and returned value is assigned to s5
    println!("After function: s5 = {}", s5);
    // s4 is no longer valid here
    println!("s4 is no longer valid after the function call\n");

    // Example 4: References and borrowing
    println!("4. References and borrowing:");
    let s6 = String::from("ownership");
    let len = calculate_length(&s6); // &s6 creates a reference to s6 without taking ownership
    println!("The length of '{}' is {}.", s6, len); // s6 is still valid here
    println!("s6 is still valid because we only borrowed it\n");

    // Example 5: Mutable references
    println!("5. Mutable references:");
    let mut s7 = String::from("hello");
    println!("Before mutation: s7 = {}", s7);
    
    change(&mut s7); // Pass a mutable reference
    println!("After mutation: s7 = {}", s7);
    println!();

    // Example 6: Preventing multiple mutable references
    println!("6. Preventing multiple mutable references:");
    let mut s8 = String::from("test");
    {
        let r1 = &mut s8; // First mutable reference
        println!("Inside scope with r1: {}", r1);
    } // r1 goes out of scope here
    
    let r2 = &mut s8; // Now we can create a new mutable reference
    println!("After previous scope with r2: {}", r2);
    println!();

    // Example 7: Mixing mutable and immutable references
    println!("7. Mixing mutable and immutable references:");
    let mut s9 = String::from("hello");
    let r3 = &s9; // immutable reference
    let r4 = &s9; // another immutable reference
    println!("r3: {}, r4: {}", r3, r4); // Both are valid
    
    let r5 = &mut s9; // mutable reference - this is only valid after r3 and r4 go out of scope
    println!("r5: {}", r5);
    println!("After mutable borrow: {}", r5);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string goes out of scope here, and the memory is freed
}

// Function that returns ownership of a String
fn give_ownership(some_string: String) -> String {
    // Do something with the string
    println!("Processing string: {}", some_string);
    // Return ownership to the caller
    some_string
}

// Function that takes a reference to a String (borrowing)
fn calculate_length(s: &String) -> usize {
    // s is a reference to a String, not the actual value
    // This function doesn't own the String, so it won't free the memory
    s.len()
}

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
}