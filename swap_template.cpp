#include <iostream>
#include <fstream>
#include <string>
#include <random>
#include <chrono>

// 模板函数：交换两个变量的值
template<typename T>
void swap_values(T& a, T& b) {
    T temp = a;
    a = b;
    b = temp;
}

// 生成随机文件名
std::string generate_random_filename(const std::string& extension = ".txt") {
    // 使用当前时间作为随机种子
    auto seed = std::chrono::high_resolution_clock::now().time_since_epoch().count();
    std::mt19937 generator(seed);
    
    // 生成随机数作为文件名的一部分
    std::uniform_int_distribution<int> distribution(100000, 999999);
    int random_num = distribution(generator);
    
    return "swap_result_" + std::to_string(random_num) + extension;
}

// 将交换后的值保存到随机命名的文件中
template<typename T>
std::string save_swap_result(T& a, T& b, const std::string& variable_name_a = "a", const std::string& variable_name_b = "b") {
    // 交换值
    swap_values(a, b);
    
    // 生成随机文件名
    std::string filename = generate_random_filename(".txt");
    
    // 打开文件并写入结果
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Swap Result:\n";
        file << variable_name_a << " = " << a << "\n";
        file << variable_name_b << " = " << b << "\n";
        file.close();
        
        std::cout << "Values swapped and saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return "";
    }
}

// 重载版本：不执行交换，仅保存当前值到随机文件
template<typename T>
std::string save_current_values(const T& a, const T& b, const std::string& variable_name_a = "a", const std::string& variable_name_b = "b") {
    std::string filename = generate_random_filename(".txt");
    
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Current Values (before swap):\n";
        file << variable_name_a << " = " << a << "\n";
        file << variable_name_b << " = " << b << "\n";
        file.close();
        
        std::cout << "Current values saved to file: " << filename << std::endl;
        return filename;
    } else {
        std::cerr << "Error: Could not open file " << filename << " for writing." << std::endl;
        return "";
    }
}

int main() {
    // 示例：交换整数
    int x = 10, y = 20;
    std::cout << "Before swap: x = " << x << ", y = " << y << std::endl;
    
    std::string filename1 = save_current_values(x, y, "x", "y");  // 保存交换前的值
    std::string filename2 = save_swap_result(x, y, "x", "y");    // 交换并保存结果
    
    std::cout << "After swap: x = " << x << ", y = " << y << std::endl << std::endl;
    
    // 示例：交换浮点数
    double a = 3.14, b = 2.71;
    std::cout << "Before swap: a = " << a << ", b = " << b << std::endl;
    
    save_current_values(a, b, "a", "b");  // 保存交换前的值
    save_swap_result(a, b, "a", "b");     // 交换并保存结果
    
    std::cout << "After swap: a = " << a << ", b = " << b << std::endl << std::endl;
    
    // 示例：交换字符串
    std::string str1 = "Hello", str2 = "World";
    std::cout << "Before swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    save_current_values(str1, str2, "str1", "str2");  // 保存交换前的值
    save_swap_result(str1, str2, "str1", "str2");     // 交换并保存结果
    
    std::cout << "After swap: str1 = " << str1 << ", str2 = " << str2 << std::endl;
    
    return 0;
}