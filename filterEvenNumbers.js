// Function to filter even numbers from an array and save to a randomly named file
const fs = require('fs');
const path = require('path');

function filterAndSaveEvenNumbers(numbers) {
  // Filter even numbers from the input array
  const evenNumbers = numbers.filter(num => num % 2 === 0);
  
  // Generate a random filename
  const randomFileName = `even_numbers_${Math.floor(Math.random() * 1000000)}.json`;
  const filePath = path.join(__dirname, randomFileName);
  
  // Convert the even numbers array to JSON string
  const dataToSave = JSON.stringify(evenNumbers, null, 2);
  
  // Write the filtered even numbers to the randomly named file
  fs.writeFileSync(filePath, dataToSave);
  
  console.log(`Filtered even numbers saved to: ${filePath}`);
  console.log('Even numbers:', evenNumbers);
  
  return filePath;
}

// Example usage
const sampleArray = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15];
filterAndSaveEvenNumbers(sampleArray);

module.exports = { filterAndSaveEvenNumbers };