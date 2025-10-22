// Rust Ownership Demonstration

fn main() {
    // Example 1: Basic ownership transfer
    println!("=== Example 1: Basic Ownership Transfer ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1's ownership is moved to s2
    // println!("{}", s1); // This would cause a compile error because s1 is no longer valid
    
    println!("s2 = {}", s2);

    // Example 2: Function ownership transfer
    println!("\n=== Example 2: Function Ownership Transfer ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3's ownership is moved to the function
    // println!("{}", s3); // This would cause a compile error

    let x = 5;
    makes_copy(x); // x is copied (not moved) because it's an integer (Copy trait)
    println!("x is still accessible after calling makes_copy: {}", x);

    // Example 3: Return values and scope
    println!("\n=== Example 3: Return Values and Scope ===");
    let s4 = gives_ownership(); // Function gives ownership to s4
    println!("s4 = {}", s4);

    let s5 = String::from("hello again");
    let s6 = takes_and_gives_back(s5); // s5 is moved to function, s6 receives ownership
    println!("s6 = {}", s6);
    
    // Example 4: References and borrowing
    println!("\n=== Example 4: References and Borrowing ===");
    let s7 = String::from("reference example");
    let len = calculate_length(&s7); // Pass a reference, not ownership
    println!("The length of '{}' is {}.", s7, len); // s7 is still valid here

    // Example 5: Mutable references
    println!("\n=== Example 5: Mutable References ===");
    let mut s8 = String::from("hello");
    println!("Before modification: {}", s8);
    change(&mut s8); // Pass a mutable reference
    println!("After modification: {}", s8);

    // Example 6: Preventing multiple mutable references
    println!("\n=== Example 6: Borrowing Rules ===");
    let mut s9 = String::from("multiple");
    
    {
        let r1 = &mut s9; // First mutable borrow
        println!("Inside scope with mutable borrow: {}", r1);
    } // r1 goes out of scope here
    
    // Now we can create another mutable borrow
    let r2 = &mut s9;
    println!("After previous borrow ended: {}", r2);
}

fn takes_ownership(some_string: String) { // some_string comes into scope
    println!("Received string: {}", some_string);
} // some_string goes out of scope and `drop` is called

fn makes_copy(some_integer: i32) { // some_integer comes into scope
    println!("Received integer: {}", some_integer);
} // some_integer goes out of scope, nothing special happens

fn gives_ownership() -> String { // Function gives ownership to the caller
    let some_string = String::from("hello from function");
    some_string // Return the string and give up ownership
}

fn takes_and_gives_back(a_string: String) -> String { // Takes ownership and returns it
    a_string // Return the string to give back ownership
}

fn calculate_length(s: &String) -> usize { // s is a reference to a String
    s.len() // We can use the string but don't own it
} // s goes out of scope, but since it doesn't have ownership, nothing happens

fn change(some_string: &mut String) { // Accepts a mutable reference
    some_string.push_str(", world!"); // We can modify the string through the mutable reference
}