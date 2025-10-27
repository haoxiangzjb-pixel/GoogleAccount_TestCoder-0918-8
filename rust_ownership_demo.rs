// Rust Ownership Demo
// This program demonstrates the core concept of ownership in Rust

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    {
        let s1 = String::from("hello");
        println!("s1: {}", s1);
        
        let s2 = s1; // s1 is moved to s2, s1 is no longer valid
        // println!("s1: {}", s1); // This would cause a compile error
        println!("s2: {}", s2);
    } // s2 goes out of scope and is dropped
    
    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function Ownership Transfer ===");
    {
        let s3 = String::from("world");
        println!("Before function call, s3: {}", s3);
        
        let len = calculate_length(s3); // s3 is moved into the function
        // println!("After function call, s3: {}", s3); // This would cause a compile error
        println!("Length calculated: {}", len);
    }
    
    // Example 3: Borrowing (not taking ownership)
    println!("\n=== Example 3: Borrowing (Reference) ===");
    {
        let s4 = String::from("Rust");
        println!("s4: {}", s4);
        
        let len2 = calculate_length_with_ref(&s4); // Borrow s4 without taking ownership
        println!("Length calculated with reference: {}", len2);
        println!("s4 is still valid after function call: {}", s4); // s4 is still valid
    }
    
    // Example 4: Mutable borrowing
    println!("\n=== Example 4: Mutable Borrowing ===");
    {
        let mut s5 = String::from("Hello");
        println!("Before mutation: {}", s5);
        
        change_string(&mut s5); // Mutable borrow
        println!("After mutation: {}", s5);
    }
    
    // Example 5: Multiple immutable borrows vs mutable borrow
    println!("\n=== Example 5: Borrowing Rules ===");
    {
        let mut s6 = String::from("Rust");
        
        // Multiple immutable references are allowed
        let r1 = &s6;
        let r2 = &s6;
        println!("r1: {}, r2: {}", r1, r2);
        
        // Mutable reference - only one allowed, and no immutable references at the same time
        let r3 = &mut s6;
        println!("r3: {}", r3);
        
        // After this point, r1 and r2 are no longer valid as s6 has been mutably borrowed
    }
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
    // s is dropped here as it goes out of scope
}

// Function that borrows a reference to a String (no ownership transfer)
fn calculate_length_with_ref(s: &String) -> usize {
    s.len()
    // s is a reference, so it doesn't get dropped when the function ends
}

// Function that mutably borrows a string to modify it
fn change_string(s: &mut String) {
    s.push_str(", World!");
}