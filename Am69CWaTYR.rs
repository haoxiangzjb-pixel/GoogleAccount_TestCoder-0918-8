// Rust 所有权概念演示

fn main() {
    // 1. 基本所有权转移示例
    println!("=== 基本所有权转移 ===");
    let s1 = String::from("hello");
    let s2 = s1; // s1的所有权转移到s2，s1现在无效
    
    // 以下代码会导致编译错误，因为s1不再有效
    // println!("{}", s1); // 这行会被注释掉以避免编译错误
    
    println!("s2 = {}", s2);

    // 2. 函数中的所有权转移
    println!("\n=== 函数中的所有权转移 ===");
    let s3 = String::from("world");
    take_ownership(s3); // s3的所有权转移到函数内部
    // println!("{}", s3); // 这里s3已经无效，此行会被注释以避免错误

    let x = 5;
    make_copy(x); // x是Copy类型，值被复制而不是移动
    println!("x is still valid after make_copy: {}", x); // x仍然有效

    // 3. 返回值和所有权
    println!("\n=== 返回值和所有权 ===");
    let s4 = gives_ownership(); // 函数返回值的所有权赋给s4
    let s5 = String::from("hello");
    let s6 = takes_and_gives_back(s5); // s5的所有权转移到函数，然后返回值的所有权赋给s6
    println!("s4 = {}, s6 = {}", s4, s6);

    // 4. 引用和借用
    println!("\n=== 引用和借用 ===");
    let s7 = String::from("hello");
    let len = calculate_length(&s7); // 传递s7的引用，不转移所有权
    println!("The length of '{}' is {}.", s7, len); // s7仍然有效

    // 5. 可变引用
    println!("\n=== 可变引用 ===");
    let mut s8 = String::from("hello");
    println!("Before change: {}", s8);
    change(&mut s8); // 传递可变引用
    println!("After change: {}", s8);

    // 6. 垂直线所有权示例
    println!("\n=== 垂直线所有权示例 ===");
    let s9 = String::from("hello");
    let len_s9 = get_length_value(s9); // s9的所有权转移到函数并返回i32
    // 此时s9不再有效
    println!("Length is: {}", len_s9);
}

// 函数获取String的所有权
fn take_ownership(some_string: String) {
    println!("Received string: {}", some_string);
    // some_string在这里超出作用域，其值被丢弃(drop)
}

// 函数接收Copy类型的值（不会转移所有权）
fn make_copy(some_integer: i32) {
    println!("Received integer: {}", some_integer);
    // some_integer在这里超出作用域，但因为是Copy类型，所以不会有影响
}

// 函数返回String值，转移所有权
fn gives_ownership() -> String {
    let some_string = String::from("hello from function");
    some_string // 返回值的所有权转移给调用者
}

// 函数接收String并返回String，所有权先转移进来再转移出去
fn takes_and_gives_back(a_string: String) -> String {
    a_string // 返回参数的所有权给调用者
}

// 函数接收引用，不获取所有权（借用）
fn calculate_length(s: &String) -> usize {
    s.len() // s是引用，不拥有所有权，所以不会在函数结束时被drop
}

// 函数接收可变引用
fn change(some_string: &mut String) {
    some_string.push_str(", world"); // 修改引用的值
}

// 获取值的长度但转移所有权后再返回i32
fn get_length_value(s: String) -> i32 {
    let len = s.len() as i32;
    // s在函数结束时超出作用域，但函数返回的是i32，不是String
    len
}