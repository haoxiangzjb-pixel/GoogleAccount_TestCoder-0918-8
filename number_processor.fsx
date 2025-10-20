open System
open System.IO

// Function to process a list of numbers (for example, square each number and filter even numbers)
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number
    |> List.filter (fun x -> x % 2 = 0)  // Keep only even squares

// Sample list of numbers to process
let originalNumbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers originalNumbers

// Generate a random filename
let random = Random()
let randomFileName = sprintf "processed_numbers_%d.txt" (random.Next(100000, 999999))

// Save the processed numbers to the file
let content = sprintf "Original numbers: %A\nProcessed numbers: %A" originalNumbers processedNumbers
File.WriteAllText(randomFileName, content)

printfn "Original numbers: %A" originalNumbers
printfn "Processed numbers: %A" processedNumbers
printfn "Results saved to: %s" randomFileName