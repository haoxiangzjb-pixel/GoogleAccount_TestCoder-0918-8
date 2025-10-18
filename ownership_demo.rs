fn main() {
    // 演示Rust所有权概念
    println!("=== Rust 所有权演示 ===");

    // 1. 基本所有权转移
    let s1 = String::from("hello");
    let s2 = s1;  // s1的所有权转移到s2，s1不再有效
    // println!("{}", s1);  // 这行会报错，因为s1已经被移动
    println!("s2: {}", s2);

    // 2. 函数参数的所有权
    let s3 = String::from("world");
    take_ownership(s3);  // s3的所有权转移到函数内
    // println!("{}", s3);  // 这行会报错，因为s3的所有权已经转移

    // 3. 返回值的所有权
    let s4 = gives_ownership();  // 函数返回值获得所有权
    println!("s4: {}", s4);

    let s5 = String::from("rust");
    let s6 = takes_and_gives_back(s5);  // 通过返回值转移所有权回来
    println!("s6: {}", s6);

    // 4. 引用和借用
    let len = calculate_length(&s6);  // 传递引用，不转移所有权
    println!("s6的长度是: {}", len);

    // 5. 可变引用
    let mut s7 = String::from("hello");
    println!("修改前: {}", s7);
    change(&mut s7);  // 传递可变引用
    println!("修改后: {}", s7);

    // 6. 避免同时存在多个可变引用
    let r1 = &mut s7;
    // let r2 = &mut s7;  // 这行会报错，不能同时存在多个可变引用
    println!("r1: {}", r1);
}

// 函数获取所有权
fn take_ownership(some_string: String) {
    println!("接收的字符串: {}", some_string);
    // some_string在这里离开作用域，值被丢弃
}

// 函数返回所有权
fn gives_ownership() -> String {
    let some_string = String::from("我是返回的值");
    some_string  // 返回值的所有权转移给调用者
}

// 函数接收所有权并返回所有权
fn takes_and_gives_back(a_string: String) -> String {
    a_string  // 返回所有权给调用者
}

// 使用引用（借用）计算长度，不获取所有权
fn calculate_length(s: &String) -> usize {
    s.len()  // 通过引用访问值，不获取所有权
}  // 引用离开作用域，但不丢弃引用指向的值

// 修改可变引用指向的值
fn change(some_string: &mut String) {
    some_string.push_str(", world!");  // 通过可变引用修改值
}