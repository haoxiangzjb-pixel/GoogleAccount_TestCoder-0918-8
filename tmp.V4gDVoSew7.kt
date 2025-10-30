/**
 * Функция, которая фильтрует список строк, оставляя только те,
 * которые начинаются с буквы 'A' (в любом регистре).
 *
 * @param strings Список строк для фильтрации
 * @return Отфильтрованный список строк
 */
fun filterStringsStartingWithA(strings: List<String>): List<String> {
    return strings.filter { it.startsWith("A", ignoreCase = true) }
}

// Пример использования
fun main() {
    val inputList = listOf("Apple", "banana", "Avocado", "cherry", "apricot", "Grape")
    val filteredList = filterStringsStartingWithA(inputList)
    println("Оригинальный список: $inputList")
    println("Отфильтрованный список: $filteredList")
}