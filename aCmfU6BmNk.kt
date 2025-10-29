/**
 * Функция для фильтрации списка строк по заданному критерию
 * @param strings Список строк для фильтрации
 * @param predicate Условие фильтрации строк
 * @return Отфильтрованный список строк
 */
fun filterStrings(strings: List<String>, predicate: (String) -> Boolean): List<String> {
    return strings.filter { predicate(it) }
}

// Пример использования
fun main() {
    val stringList = listOf("apple", "banana", "cherry", "date", "elderberry")
    
    // Фильтрация строк, длина которых больше 5
    val filteredByLength = filterStrings(stringList) { it.length > 5 }
    println("Строки с длиной больше 5: $filteredByLength")
    
    // Фильтрация строк, начинающихся на 'a'
    val filteredByPrefix = filterStrings(stringList) { it.startsWith('a') }
    println("Строки, начинающиеся на 'a': $filteredByPrefix")
    
    // Фильтрация строк, содержащих букву 'e'
    val filteredByContains = filterStrings(stringList) { it.contains('e') }
    println("Строки, содержащие 'e': $filteredByContains")
}