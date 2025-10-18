fun filterStrings(stringList: List<String>): List<String> {
    return stringList.filter { it.isNotEmpty() && it[0].isUpperCase() }
}

fun main() {
    val strings = listOf("Hello", "world", "Kotlin", "is", "Awesome")
    val filteredStrings = filterStrings(strings)
    println("Filtered strings: $filteredStrings")
}