fn main() {
    // 演示所有权的基本概念
    println!("=== Rust 所有权演示 ===\n");

    // 1. 变量绑定和所有权
    let s1 = String::from("hello");
    println!("s1 = {}", s1);
    
    // 2. 移动语义 - s1的所有权被移动到s2
    let s2 = s1;  // s1被移动到s2，s1不再有效
    // println!("s1 = {}", s1);  // 这行会报错，因为s1的所有权已经被移动
    println!("s2 = {}", s2);

    // 3. 克隆 - 创建新的所有权
    let s3 = s2.clone();
    println!("s2 = {}, s3 = {} (克隆后两个变量都有所有权)", s2, s3);

    // 4. 函数参数的所有权转移
    let s4 = String::from("world");
    take_ownership(s4);  // s4的所有权被移动到函数中
    // println!("{}", s4);  // 这行会报错，因为s4的所有权已经被移动

    let s5 = String::from("Rust");
    let s6 = calculate_length(s5);  // s5的所有权被移动到函数并返回给s6
    println!("s6 = {} (从函数返回)", s6);

    // 5. 引用和借用
    let s7 = String::from("borrowing");
    let len = calculate_length_ref(&s7);  // 使用引用，不转移所有权
    println!("s7 = {}, 长度 = {} (使用引用，s7仍然有效)", s7, len);

    // 6. 可变引用
    let mut s8 = String::from("hello");
    println!("修改前: {}", s8);
    change_string(&mut s8);  // 使用可变引用
    println!("修改后: {}", s8);

    // 7. 悬垂引用演示（被注释掉，因为会导致编译错误）
    // let reference_to_nothing = dangle();  // 这行会导致编译错误
    
    println!("\n=== 所有权演示完成 ===");
}

// 函数获取字符串的所有权并处理它
fn take_ownership(some_string: String) {
    println!("在函数中处理: {}", some_string);
    // some_string 在这里离开作用域并被丢弃
}

// 函数获取所有权，处理后再返回所有权
fn calculate_length(s: String) -> String {
    let length = s.len();
    println!("计算得到长度: {}", length);
    s  // 返回String，所有权转移回调用者
}

// 函数使用引用，不获取所有权
fn calculate_length_ref(s: &String) -> usize {
    s.len()  // s 是引用，不拥有所有权，所以不会被丢弃
}

// 函数修改可变引用
fn change_string(some_string: &mut String) {
    some_string.push_str(", world!");
}

// 这个函数会导致悬垂引用错误（被注释掉）
// fn dangle() -> &String {
//     let s = String::from("hello");
//     &s  // s 将在函数结束时离开作用域，返回的引用将指向无效内存
// }