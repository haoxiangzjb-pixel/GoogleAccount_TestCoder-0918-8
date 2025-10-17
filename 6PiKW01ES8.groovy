// Замыкание для фильтрации списка (например, оставляем только четные числа)
def filterClosure = { list ->
    return list.findAll { it % 2 == 0 }
}

// Пример использования
def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
def filteredNumbers = filterClosure(numbers)
println "Original list: $numbers"
println "Filtered list (even numbers only): $filteredNumbers"

// Возвращаем замыкание как результат
filterClosure