#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

int main() {
    // Initialize array with some values
    std::vector<int> arr = {15, 3, 42, 8, 27, 1, 99, 63, 11, 5};
    
    std::cout << "Array elements: ";
    for (int num : arr) {
        std::cout << num << " ";
    }
    std::cout << std::endl;
    
    // Find the maximum element
    int max_value = *std::max_element(arr.begin(), arr.end());
    std::cout << "Maximum value in the array: " << max_value << std::endl;
    
    // Generate a random filename
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(1000, 9999);
    int random_num = dis(gen);
    
    std::string filename = "result_" + std::to_string(random_num) + ".txt";
    
    // Write the maximum value to the file
    std::ofstream file(filename);
    if (file.is_open()) {
        file << "Maximum value in the array: " << max_value << std::endl;
        file.close();
        std::cout << "Result saved to file: " << filename << std::endl;
    } else {
        std::cout << "Unable to open file for writing." << std::endl;
        return 1;
    }
    
    return 0;
}