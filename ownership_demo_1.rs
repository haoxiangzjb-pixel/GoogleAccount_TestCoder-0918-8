// Rust Ownership Demonstration
// This program shows the core concepts of ownership in Rust

fn main() {
    // 1. Ownership basics
    println!("=== Ownership Basics ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1 is moved to s2, s1 is no longer valid
    // println!("{}", s1); // This would cause a compile error!
    println!("s2: {}", s2);

    // 2. Function ownership transfer
    println!("\n=== Function Ownership Transfer ===");
    let s3 = String::from("world");
    let len = calculate_length(s3); // s3 is moved into the function
    // println!("{}", s3); // This would cause a compile error!
    println!("Length: {}", len);

    // 3. Borrowing (using references)
    println!("\n=== Borrowing (References) ===");
    let s4 = String::from("Rust");
    let len2 = calculate_length_with_borrow(&s4); // s4 is borrowed, not moved
    println!("s4: {} (still available)", s4); // This works!
    println!("Length: {}", len2);

    // 4. Mutable borrowing
    println!("\n=== Mutable Borrowing ===");
    let mut s5 = String::from("Hello");
    println!("Before modification: {}", s5);
    change_string(&mut s5); // Borrow s5 mutably
    println!("After modification: {}", s5);

    // 5. Multiple immutable borrows vs mutable borrow
    println!("\n=== Borrowing Rules ===");
    let mut s6 = String::from("Borrowing");
    
    // Multiple immutable references are allowed
    let r1 = &s6;
    let r2 = &s6;
    println!("r1: {}, r2: {} (multiple immutable refs)", r1, r2);
    
    // But only one mutable reference is allowed (and no immutable at the same time)
    let r3 = &mut s6;
    println!("r3: {} (mutable ref)", r3);
    // println!("r1: {}", r1); // This would cause a compile error!
}

// Function that takes ownership of a String
fn calculate_length(s: String) -> usize {
    s.len()
    // s goes out of scope here and is dropped
}

// Function that borrows a reference to a String
fn calculate_length_with_borrow(s: &String) -> usize {
    s.len()
    // s is a reference, so it doesn't get dropped when the function ends
}

// Function that mutably borrows a string
fn change_string(s: &mut String) {
    s.push_str(", World!");
    // The string is modified through the mutable reference
}