/**
 * Функция для фильтрации списка строк.
 * В данном примере фильтрует строки, начинающиеся с буквы 'A' (без учета регистра).
 * @param inputList Список строк для фильтрации
 * @return Отфильтрованный список строк
 */
fun filterStrings(inputList: List<String>): List<String> {
    return inputList.filter { it.startsWith("A", ignoreCase = true) }
}

// Пример использования
fun main() {
    val strings = listOf("Apple", "banana", "Avocado", "cherry", "apricot")
    val filtered = filterStrings(strings)
    println(filtered) // Выведет: [Apple, Avocado, apricot]
}