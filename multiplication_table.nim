# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Выводим заголовок
  stdout.write("    ")
  for i in 1..size:
    stdout.write(i, " ")
  stdout.write("\n")
  
  # Выводим горизонтальную линию
  stdout.write("    ")
  for i in 1..size:
    stdout.write("---")
  stdout.write("\n")
  
  # Выводим таблицу умножения
  for i in 1..size:
    stdout.write(i, " | ")
    for j in 1..size:
      stdout.write(i * j, " ")
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)