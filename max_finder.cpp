#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

std::string generateRandomFilename() {
    const std::string charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, charset.size() - 1);
    
    std::string filename = "max_result_";
    for (int i = 0; i < 8; ++i) {
        filename += charset[dis(gen)];
    }
    filename += ".txt";
    
    return filename;
}

int main() {
    // Define an array of numbers
    std::vector<int> numbers = {45, 22, 91, 17, 68, 34, 89, 12, 76, 5};
    
    // Find the maximum element
    int max_num = *std::max_element(numbers.begin(), numbers.end());
    
    // Generate a random filename
    std::string filename = generateRandomFilename();
    
    // Write the maximum number to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum number in the array: " << max_num << std::endl;
        file.close();
        std::cout << "Maximum number found: " << max_num << std::endl;
        std::cout << "Result saved to file: " << filename << std::endl;
    } else {
        std::cerr << "Unable to open file for writing." << std::endl;
        return 1;
    }
    
    return 0;
}