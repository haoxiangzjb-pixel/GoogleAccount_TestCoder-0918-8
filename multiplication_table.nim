import strutils

# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  ## Выводит таблицу умножения размером size x size
  # Определяем ширину самого большого числа для правильного форматирования
  let maxVal = size * size
  let cellWidth = len($maxVal) + 1  # +1 для пробела
  
  # Выводим заголовок
  stdout.write(" " & " ".repeat(cellWidth - 1))
  for i in 1..size:
    stdout.write.align(i, cellWidth)
  stdout.write("\n")
  
  # Выводим линию разделителя
  stdout.write(" " & " ".repeat(cellWidth - 1))
  for i in 1..size:
    stdout.write("-".repeat(cellWidth))
  stdout.write("\n")
  
  # Выводим таблицу
  for i in 1..size:
    stdout.write.align(i, cellWidth - 1).write(" |")
    for j in 1..size:
      stdout.write.align(i * j, cellWidth)
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)