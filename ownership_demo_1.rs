// Rust Ownership Demo
// This program demonstrates the core ownership concepts in Rust:
// 1. Each value has a single owner
// 2. When the owner goes out of scope, the value is dropped
// 3. Move semantics vs. copy semantics

fn main() {
    // Example 1: Basic ownership
    println!("=== Example 1: Basic Ownership ===");
    {
        let s = String::from("hello"); // s is the owner of the string
        println!("Value: {}", s);
        // s goes out of scope here, and the string is automatically freed
    } // s is dropped here

    // Example 2: Moving ownership
    println!("\n=== Example 2: Moving Ownership ===");
    {
        let s1 = String::from("hello");
        let s2 = s1; // s1's ownership is moved to s2
        // println!("{}", s1); // This would cause a compile error!
        println!("s2: {}", s2);
    }

    // Example 3: Function ownership transfer
    println!("\n=== Example 3: Function Ownership Transfer ===");
    {
        let s3 = String::from("world");
        let len = calculate_length(s3); // s3 is moved to the function
        // println!("s3: {}", s3); // This would cause a compile error!
        println!("Length: {}", len);
    }

    // Example 4: Borrowing (reference)
    println!("\n=== Example 4: Borrowing (Reference) ===");
    {
        let s4 = String::from("hello");
        let len2 = calculate_length_with_reference(&s4); // s4 is borrowed
        println!("s4: {}, Length: {}", s4, len2); // s4 is still valid here
    }

    // Example 5: Mutable borrowing
    println!("\n=== Example 5: Mutable Borrowing ===");
    {
        let mut s5 = String::from("hello");
        println!("Before modification: {}", s5);
        change_string(&mut s5); // Pass mutable reference
        println!("After modification: {}", s5);
    }

    // Example 6: Copy vs Move (Copy types)
    println!("\n=== Example 6: Copy vs Move (Copy Types) ===");
    {
        let x = 5;
        let y = x; // x is copied, not moved (i32 implements Copy)
        println!("x: {}, y: {}", x, y); // Both are valid

        let s1 = String::from("test");
        let s2 = s1; // s1 is moved to s2
        // println!("s1: {}", s1); // Would cause error
        println!("s2: {}", s2);
    }
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
    // s is dropped here, and the ownership is transferred back to the caller
}

// Function that borrows a reference to a String
fn calculate_length_with_reference(s: &String) -> usize {
    s.len()
    // s is not dropped here because we only have a reference
}

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(", world!");
    // s is a mutable reference, so we can modify the original value
}