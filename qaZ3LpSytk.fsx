// F# script for processing a list of numbers
open System

// Sample list of numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10; 15; 20; 25; 30]

// Function to calculate sum
let sum = List.sum numbers

// Function to calculate average
let average = List.average (List.map float numbers)

// Function to filter even numbers
let evenNumbers = List.filter (fun x -> x % 2 = 0) numbers

// Function to find maximum value
let maxValue = List.max numbers

// Function to find minimum value
let minValue = List.min numbers

// Display results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" average
printfn "Even numbers: %A" evenNumbers
printfn "Maximum value: %d" maxValue
printfn "Minimum value: %d" minValue

// Additional processing: square each number
let squaredNumbers = List.map (fun x -> x * x) numbers
printfn "Squared numbers: %A" squaredNumbers

// Function to calculate standard deviation
let stdDev = 
    let mean = List.average (List.map float numbers)
    let variance = numbers |> List.map (fun x -> (float x - mean) ** 2.0) |> List.average
    sqrt variance

printfn "Standard deviation: %.2f" stdDev