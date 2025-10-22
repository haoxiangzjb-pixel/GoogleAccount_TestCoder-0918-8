// JavaScript函数，用于过滤数组中的偶数，并保存到随机命名的文件中

const fs = require('fs');
const path = require('path');

// 生成随机文件名的辅助函数
function generateRandomFileName(extension = '.txt') {
    const randomString = Math.random().toString(36).substring(2, 15) + Math.random().toString(36).substring(2, 15);
    return randomString + extension;
}

// 过滤偶数的函数
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// 将偶数数组保存到随机命名的文件中
function filterAndSaveEvenNumbers(inputArray, outputDir = './') {
    // 过滤偶数
    const evenNumbers = filterEvenNumbers(inputArray);
    
    // 生成随机文件名
    const randomFileName = generateRandomFileName('.json'); // 使用.json扩展名以方便存储数组
    const filePath = path.join(outputDir, randomFileName);
    
    // 将结果保存到文件
    fs.writeFileSync(filePath, JSON.stringify(evenNumbers, null, 2));
    
    console.log(`偶数过滤完成，结果已保存到: ${filePath}`);
    console.log(`过滤出的偶数:`, evenNumbers);
    
    return {
        filePath: filePath,
        evenNumbers: evenNumbers
    };
}

// 示例用法
const testArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
filterAndSaveEvenNumbers(testArray);

// 导出函数以便在其他地方使用
module.exports = {
    filterEvenNumbers,
    filterAndSaveEvenNumbers,
    generateRandomFileName
};