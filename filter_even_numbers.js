// Function to filter even numbers from an array
function filterEvenNumbers(arr) {
    return arr.filter(num => num % 2 === 0);
}

// Function to generate a random filename
function generateRandomFilename(extension = '.txt') {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let result = '';
    for (let i = 0; i < 10; i++) {
        result += chars.charAt(Math.floor(Math.random() * chars.length));
    }
    return result + extension;
}

// Function to save filtered even numbers to a randomly named file
function filterAndSaveEvenNumbers(inputArray, fileExtension = '.txt') {
    const evenNumbers = filterEvenNumbers(inputArray);
    const randomFilename = generateRandomFilename(fileExtension);
    
    // Convert the array to a string for saving
    const dataToSave = 'Filtered Even Numbers:\n' + evenNumbers.join(', ');
    
    // Using Node.js file system to write the file
    const fs = require('fs');
    
    fs.writeFileSync(randomFilename, dataToSave);
    
    console.log(`Even numbers filtered and saved to ${randomFilename}`);
    console.log('Even numbers:', evenNumbers);
    
    return {
        filename: randomFilename,
        evenNumbers: evenNumbers
    };
}

// Example usage:
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
filterAndSaveEvenNumbers(numbers);

// Export the main function for potential reuse
module.exports = { filterEvenNumbers, filterAndSaveEvenNumbers };