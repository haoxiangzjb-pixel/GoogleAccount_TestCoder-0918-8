import strutils, random, os

# Initialize random number generator
randomize()

# Define a full name to format
let fullName = "  juan perez gomez  "

# Format the name: trim whitespace and capitalize each word
var words = fullName.strip().splitWhitespace()
var capitalizedWords: seq[string] = @[]
for word in words:
  capitalizedWords.add(word.capitalizeAscii())
let formattedName = capitalizedWords.join(" ")

# Generate a random filename
let randomFileName = "formatted_name_" & $rand(1000000) & ".txt"

# Write the formatted name to the file
writeFile(randomFileName, formattedName)

echo "Nombre formateado: ", formattedName
echo "Guardado en archivo: ", randomFileName