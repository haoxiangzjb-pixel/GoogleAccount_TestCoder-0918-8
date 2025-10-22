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

// Example usage
let sampleBook = {
    Title = "The F# Programming Language"
    Author = "Microsoft"
    ISBN = "978-1234567890"
    PublicationYear = 2023
    Genre = "Programming"
    Price = 29.99m
    InStock = true
}

printfn "Book Title: %s" sampleBook.Title
printfn "Author: %s" sampleBook.Author
printfn "ISBN: %s" sampleBook.ISBN
printfn "Publication Year: %d" sampleBook.PublicationYear
printfn "Genre: %s" sampleBook.Genre
printfn "Price: $%M" sampleBook.Price
printfn "In Stock: %b" sampleBook.InStock
