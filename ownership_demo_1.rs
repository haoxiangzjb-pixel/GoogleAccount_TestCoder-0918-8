// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    // 1. Each value in Rust has a variable that's called its owner
    let s1 = String::from("hello");
    println!("s1: {}", s1);

    // 2. There can only be one owner at a time
    // When we assign s1 to s2, ownership is moved to s2
    // s1 is no longer valid after this point
    let s2 = s1; // This is a move operation, not a copy
    // println!("s1: {}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 3. When the owner goes out of scope, the value will be dropped
    // Let's demonstrate with a function
    let s3 = String::from("world");
    take_ownership(s3); // s3's ownership is moved to the function
    // println!("s3: {}", s3); // This would cause a compile error!

    // 4. Using references to avoid taking ownership
    let s4 = String::from("Rust");
    let len = calculate_length(&s4); // Pass a reference, not the value itself
    println!("The length of '{}' is {}.", s4, len); // s4 is still valid here

    // 5. Mutable references
    let mut s5 = String::from("Hello");
    println!("Before mutation: {}", s5);
    change(&mut s5); // Pass a mutable reference
    println!("After mutation: {}", s5);

    // 6. Borrowing rules: you can have either one mutable reference 
    // or any number of immutable references (but not both)
    let mut s6 = String::from("test");
    
    // This works - multiple immutable references
    let r1 = &s6;
    let r2 = &s6;
    println!("r1: {}, r2: {}", r1, r2);
    
    // This also works - one mutable reference (after immutable refs go out of scope)
    let r3 = &mut s6;
    println!("r3: {}", r3);
}

// Function that takes ownership of a String
fn take_ownership(some_string: String) {
    println!("The string value is: {}", some_string);
    // some_string goes out of scope here and is dropped
}

// Function that takes a reference to avoid taking ownership
fn calculate_length(s: &String) -> usize {
    s.len() // s is a reference, so it doesn't take ownership
    // The original String is not dropped when this function ends
}

// Function that takes a mutable reference
fn change(some_string: &mut String) {
    some_string.push_str(", world!");
    // some_string is a mutable reference, so we can modify it
}