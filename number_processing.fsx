// F# program to process a list of numbers

open System

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; -5; -3; 15; 20]

printfn "Original list: %A" numbers

// Filter even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers
printfn "Even numbers: %A" evenNumbers

// Filter positive numbers
let positiveNumbers = List.filter (fun x -> x > 0) numbers
printfn "Positive numbers: %A" positiveNumbers

// Square each number
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Squared numbers: %A" squaredNumbers

// Calculate sum of all numbers
let sum = List.sum numbers
printfn "Sum of all numbers: %d" sum

// Calculate average
let average = List.average (List.map float numbers)
printfn "Average of all numbers: %.2f" average

// Find maximum and minimum
let maxNum = List.max numbers
let minNum = List.min numbers
printfn "Maximum: %d, Minimum: %d" maxNum minNum

// Count of numbers greater than 5
let countGreaterThan5 = List.filter (fun x -> x > 5) numbers |> List.length
printfn "Count of numbers greater than 5: %d" countGreaterThan5

// Process the list with a more complex operation: sum of squares of even numbers
let sumOfSquaredEvens = 
    numbers
    |> List.filter (fun x -> x % 2 = 0)
    |> List.map (fun x -> x * x)
    |> List.sum
printfn "Sum of squares of even numbers: %d" sumOfSquaredEvens

// Create a function that demonstrates folding/reducing
let productOfAllNumbers = List.fold (*) 1 (List.filter (fun x -> x <> 0) numbers) // exclude 0 to avoid zero product
printfn "Product of all non-zero numbers: %d" productOfAllNumbers

printfn "\nProcessing complete!"