#include <iostream>
#include <fstream>
#include <vector>
#include <algorithm>
#include <random>
#include <string>

std::string generateRandomFileName(const std::string& extension = ".txt") {
    const std::string characters = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    std::random_device rd;
    std::mt19937 gen(rd());
    std::uniform_int_distribution<> dis(0, characters.size() - 1);

    std::string fileName = "random_";
    for (int i = 0; i < 10; ++i) {
        fileName += characters[dis(gen)];
    }
    fileName += extension;

    return fileName;
}

int main() {
    // Пример массива - можно изменить или сделать вводом
    std::vector<int> arr = {3, 7, 2, 9, 1};

    if (arr.empty()) {
        std::cerr << "Массив пуст!" << std::endl;
        return 1;
    }

    int maxElement = *std::max_element(arr.begin(), arr.end());

    std::string fileName = generateRandomFileName();
    std::ofstream outFile(fileName);
    if (!outFile) {
        std::cerr << "Не удалось создать файл: " << fileName << std::endl;
        return 1;
    }

    outFile << maxElement << std::endl;
    outFile.close();

    std::cout << "Максимальное значение " << maxElement << " записано в файл " << fileName << std::endl;

    return 0;
}