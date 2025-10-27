# Filter Even Numbers Utility

This utility provides a JavaScript function to filter even numbers from an array and save them to a randomly named JSON file.

## Function: `filterEvenNumbersAndSave(inputArray)`

- Takes an array of numbers as input
- Filters out the even numbers
- Saves the even numbers to a randomly named JSON file
- Returns an object containing the filtered even numbers and the filename

## Usage

```javascript
const { filterEvenNumbersAndSave } = require('./filterEvenNumbers.js');

// Example usage
const numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
const result = filterEvenNumbersAndSave(numbers);
console.log(`Saved even numbers to: ${result.fileName}`);
```

## File Output

The function creates a JSON file with a name in the format `even_numbers_[random_number].json` containing the filtered even numbers.