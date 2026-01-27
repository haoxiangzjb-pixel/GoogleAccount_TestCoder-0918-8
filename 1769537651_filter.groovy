// Создание замыкания для фильтрации списка в Groovy

def numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]

// Замыкание для фильтрации четных чисел
def filterEven = { list ->
    list.findAll { it % 2 == 0 }
}

// Использование замыкания
def evenNumbers = filterEven(numbers)

println "Исходный список: $numbers"
println "Четные числа: $evenNumbers"

// Другое замыкание для фильтрации чисел больше 5
def filterGreaterThan = { threshold ->
    { list ->
        list.findAll { it > threshold }
    }
}

// Создаем конкретное замыкание с порогом 5
def filterOverFive = filterGreaterThan(5)
def overFiveNumbers = filterOverFive(numbers)

println "Числа больше 5: $overFiveNumbers"