fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.length > 3 }
}

fun main() {
    val strings = listOf("hi", "hello", "cat", "elephant", "dog", "butterfly")
    val filtered = filterStrings(strings)
    println("Original: $strings")
    println("Filtered: $filtered")
}