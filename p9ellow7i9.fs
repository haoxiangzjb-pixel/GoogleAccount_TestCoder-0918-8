// F# record type for book information
type Book = {
    Id: int
    Title: string
    Author: string
    ISBN: string
    PublicationYear: int
    Genre: string
    Price: decimal
    InStock: bool
}

// Example of creating a book instance
let sampleBook = {
    Id = 1
    Title = "The F# Programming Language"
    Author = "Microsoft Press"
    ISBN = "978-1234567890"
    PublicationYear = 2023
    Genre = "Programming"
    Price = 49.99m
    InStock = true
}

// Example usage
printfn "Book: %s by %s" sampleBook.Title sampleBook.Author