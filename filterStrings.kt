fun filterStrings(list: List<String>, minLength: Int = 3): List<String> {
    return list.filter { it.length > minLength }
}

fun main() {
    val strings = listOf("a", "hello", "hi", "world", "kotlin", "")
    val filtered = filterStrings(strings)
    println(filtered) // Выведет: [hello, world, kotlin]
}