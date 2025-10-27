// Example usage of the filterEvenNumbersAndSave function
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

// Test with different arrays
console.log("Testing with array [1, 3, 5, 7, 8, 9, 10]");
const result1 = filterEvenNumbersAndSave([1, 3, 5, 7, 8, 9, 10]);
console.log('Result:', result1);

console.log("\nTesting with array [2, 4, 6, 8]");
const result2 = filterEvenNumbersAndSave([2, 4, 6, 8]);
console.log('Result:', result2);

console.log("\nTesting with array [1, 3, 5, 7]");
const result3 = filterEvenNumbersAndSave([1, 3, 5, 7]);
console.log('Result:', result3);