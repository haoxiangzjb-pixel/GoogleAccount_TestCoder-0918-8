// F# Record Type for Book Information
type Book = {
    Title: string
    Author: string
    ISBN: string
    PublicationYear: int
    Genre: string
    Price: decimal
    InStock: bool
}

// Example of creating a book record
let sampleBook = {
    Title = "The F# Programming Language"
    Author = "Microsoft"
    ISBN = "978-1234567890"
    PublicationYear = 2023
    Genre = "Programming"
    Price = 29.99m
    InStock = true
}

// Print the book information
printfn "Book: %s by %s" sampleBook.Title sampleBook.Author
printfn "ISBN: %s" sampleBook.ISBN
printfn "Published: %d" sampleBook.PublicationYear
printfn "Genre: %s" sampleBook.Genre
printfn "Price: $%.2f" sampleBook.Price
printfn "In Stock: %b" sampleBook.InStock