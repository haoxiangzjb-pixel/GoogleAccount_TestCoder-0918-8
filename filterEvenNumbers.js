/**
 * Filters even numbers from an array and saves them to a randomly named file
 * @param {number[]} array - The input array of numbers
 * @param {string} [directory="./"] - Optional directory to save the file (default is current directory)
 * @returns {string} The name of the file where even numbers were saved
 */
function filterAndSaveEvenNumbers(array, directory = "./") {
    // Filter even numbers from the array
    const evenNumbers = array.filter(num => num % 2 === 0);
    
    // Generate a random filename
    const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
    const filePath = `${directory}/${randomFileName}`;
    
    // Convert the even numbers array to JSON string
    const jsonString = JSON.stringify(evenNumbers, null, 2);
    
    // Save to file using Node.js fs module
    const fs = require('fs');
    fs.writeFileSync(filePath, jsonString);
    
    console.log(`Even numbers [${evenNumbers}] have been saved to ${filePath}`);
    return randomFileName;
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
const savedFileName = filterAndSaveEvenNumbers(numbers);
console.log(`File saved as: ${savedFileName}`);