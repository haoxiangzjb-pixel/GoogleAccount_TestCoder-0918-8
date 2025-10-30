#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <sstream>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(100000, 999999); // 生成6位随机数
    
    std::ostringstream oss;
    oss << "file_" << dis(gen) << extension;
    return oss.str();
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
void save_to_random_file(const T& a, const T& b, const std::string& variable_name_a = "a", const std::string& variable_name_b = "b") {
    std::string filename = generate_random_filename(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << variable_name_a << " = " << a << std::endl;
        file << variable_name_b << " = " << b << std::endl;
        file.close();
        std::cout << "Values saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file: " << filename << std::endl;
    }
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    swap_values(x, y);  // 使用模板函数交换两个整数
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl;
    save_to_random_file(x, y, "x", "y");  // 将交换后的值保存到随机命名的文件
    
    std::cout << std::endl;
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    swap_values(a, b);  // 使用模板函数交换两个浮点数
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl;
    save_to_random_file(a, b, "a", "b");  // 将交换后的值保存到随机命名的文件
    
    std::cout << std::endl;
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    swap_values(str1, str2);  // 使用模板函数交换两个字符串
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    save_to_random_file(str1, str2, "str1", "str2");  // 将交换后的值保存到随机命名的文件
    
    return 0;
}