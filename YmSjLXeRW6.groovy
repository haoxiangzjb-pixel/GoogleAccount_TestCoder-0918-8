// Замыкание для фильтрации списка
def filterClosure = { list, condition ->
    return list.findAll(condition)
}

// Пример использования:
// def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
// def evenNumbers = filterClosure(numbers) { it % 2 == 0 }
// println evenNumbers  // Выведет: [2, 4, 6, 8, 10]

// Замыкание для фильтрации строк по длине
def filterByStringLength = { stringList, minLength ->
    return stringList.findAll { it.length() >= minLength }
}

// Пример использования:
// def words = ["hello", "hi", "groovy", "code", "programming"]
// def longWords = filterByStringLength(words, 5)
// println longWords  // Выведет: [hello, groovy, programming]