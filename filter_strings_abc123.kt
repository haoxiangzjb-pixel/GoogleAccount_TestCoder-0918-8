fun filterStrings(stringList: List<String>, filterCondition: (String) -> Boolean): List<String> {
    return stringList.filter(filterCondition)
}

// Example usage
fun main() {
    val strings = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Filter strings that have length greater than 5
    val longStrings = filterStrings(strings) { it.length > 5 }
    println("Strings with length > 5: $longStrings")
    
    // Filter strings that start with 'a'
    val aStrings = filterStrings(strings) { it.startsWith('a') }
    println("Strings starting with 'a': $aStrings")
    
    // Filter strings that contain the letter 'e'
    val eStrings = filterStrings(strings) { it.contains('e') }
    println("Strings containing 'e': $eStrings")
}