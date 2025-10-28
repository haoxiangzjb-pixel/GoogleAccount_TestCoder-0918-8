// Rust所有权概念演示

fn main() {
    // 1. 基本所有权示例
    println!("=== 基本所有权示例 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1); // 这行会报错，因为s1不再有效
    println!("s2 = {}", s2);

    // 2. 函数所有权转移示例
    println!("\n=== 函数所有权转移示例 ===");
    let s3 = String::from("world");
    takes_ownership(s3); // s3的所有权转移到函数内部
    // println!("{}", s3); // 这行会报错，因为s3的所有权已转移

    let x = 5;
    makes_copy(x); // x是Copy类型，值被复制而不是移动
    println!("x is still available after function call: {}", x); // x仍然可用

    // 3. 返回值所有权示例
    println!("\n=== 返回值所有权示例 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权转移给s4
    println!("s4 = {}", s4);

    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5的所有权转移给函数，然后返回值的所有权转移给s6
    println!("s6 = {}", s6);

    // 4. 引用和借用示例
    println!("\n=== 引用和借用示例 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 通过引用借用s7，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然有效

    // 5. 可变引用示例
    println!("\n=== 可变引用示例 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 通过可变引用修改值
    println!("After change: {}", s8);

    // 6. 借用规则示例
    println!("\n=== 借用规则示例 ===");
    let mut s9 = String::from("hello");
    
    {
        let r1 = &mut s9; // 可变借用
        println!("Inside scope r1: {}", r1);
    } // r1在此处离开作用域，因此我们可以再次借用
    
    let r2 = &s9; // 现在可以创建不可变借用
    let r3 = &s9; // 可以同时有多个不可变借用
    println!("r2: {}, r3: {}", r2, r3);
}

// 函数获取所有权
fn takes_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在此处离开作用域并被丢弃
}

// 函数进行复制（对于实现了Copy trait的类型）
fn makes_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在此处离开作用域，但因为是Copy类型，所以不会移动
}

// 函数返回值并转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回所有权给调用者
}

// 使用引用（借用）而不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len() // s是引用，不拥有值的所有权
} // 引用离开作用域，但不丢弃引用指向的值

// 使用可变引用修改值
fn change(some_string: &mut String) {
    some_string.push_str(", world");
}