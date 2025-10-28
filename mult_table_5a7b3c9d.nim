# Процедура для вывода таблицы умножения
proc printMultiplicationTable(size: int = 10) =
  # Вывод заголовка таблицы
  stdout.write("   |")
  for j in 1..size:
    stdout.write(" ", j, " ")
  echo ""
  
  # Вывод разделительной линии
  stdout.write("---|")
  for j in 1..size:
    stdout.write("---")
  echo ""
  
  # Вывод строк таблицы умножения
  for i in 1..size:
    stdout.write(i, "  |")
    for j in 1..size:
      stdout.write(" ", i * j, " ")
    echo ""

# Пример использования процедуры
printMultiplicationTable(10)