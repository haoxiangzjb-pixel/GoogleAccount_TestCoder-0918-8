open System
open System.IO

// Function to process a list of numbers
let processNumbers numbers =
    numbers
    |> List.map (fun x -> x * x)  // Square each number as an example processing
    |> List.filter (fun x -> x > 10)  // Keep only numbers greater than 10

// Create a list of sample numbers
let numbers = [1; 2; 3; 4; 5; 6; 7; 8; 9; 10]

// Process the numbers
let processedNumbers = processNumbers numbers

// Generate a random filename
let random = Random()
let randomFileName = sprintf "output_%d.txt" (random.Next(10000, 99999))

// Save the processed numbers to the file
let content = sprintf "Original numbers: %A\nProcessed numbers: %A" numbers processedNumbers
File.WriteAllText(randomFileName, content)

printfn "Processed numbers saved to file: %s" randomFileName
printfn "Original numbers: %A" numbers
printfn "Processed numbers: %A" processedNumbers