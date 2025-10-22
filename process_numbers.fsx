// F# program to process a list of numbers
open System

// Function to calculate sum of a list
let sumList lst = List.sum lst

// Function to calculate average of a list
let averageList lst = 
    if List.isEmpty lst then 0.0
    else (float (sumList lst)) / (float (List.length lst))

// Function to find maximum value in a list
let maxList lst = 
    if List.isEmpty lst then None
    else Some (List.max lst)

// Function to find minimum value in a list
let minList lst = 
    if List.isEmpty lst then None
    else Some (List.min lst)

// Function to filter even numbers
let filterEven lst = List.filter (fun x -> x % 2 = 0) lst

// Function to square each number in the list
let squareList lst = List.map (fun x -> x * x) lst

// Sample list of numbers to process
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the list
let sum = sumList numbers
let avg = averageList numbers
let max = maxList numbers
let min = minList numbers
let evens = filterEven numbers
let squared = squareList numbers

// Print results
printfn "Original list: %A" numbers
printfn "Sum: %d" sum
printfn "Average: %.2f" avg
printfn "Max: %A" max
printfn "Min: %A" min
printfn "Even numbers: %A" evens
printfn "Squared numbers: %A" squared

// Create a summary string
let summary = sprintf """List Processing Results:
Original list: %A
Sum: %d
Average: %.2f
Max: %A
Min: %A
Even numbers: %A
Squared numbers: %A""" numbers sum (averageList numbers) max min evens squared

// Save results to a file with a random name
let random = Random()
let randomFileName = sprintf "/workspace/processed_numbers_%d.txt" (random.Next(10000, 99999))
System.IO.File.WriteAllText(randomFileName, summary)

printfn "\nResults saved to: %s" randomFileName