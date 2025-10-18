proc printMultiplicationTable(n: int) =
  ## Выводит таблицу умножения размером n x n
  # Вывод заголовка
  stdout.write("    ")
  for j in 1..n:
    stdout.write(j, " ")
  stdout.write("\n")

  # Вывод горизонтальной линии
  stdout.write("   ")
  for j in 1..n:
    stdout.write("--")
  stdout.write("\n")

  # Вывод строк таблицы
  for i in 1..n:
    stdout.write(i, " | ")
    for j in 1..n:
      stdout.write(i * j, " ")
    stdout.write("\n")

# Пример использования
printMultiplicationTable(10)