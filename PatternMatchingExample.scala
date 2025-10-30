object PatternMatchingExample {
  def matchExample(x: Any): String = x match {
    case 1 => "Uno"
    case "dos" => "Dos como cadena"
    case n: Int if n > 10 => s"Un número entero mayor que 10: $n"
    case s: String => s"Una cadena: $s"
    case lst: List[_] => s"Una lista con ${lst.length} elementos"
    case _ => "Algo más"
  }

  def main(args: Array[String]): Unit = {
    println(matchExample(1))                    // Uno
    println(matchExample("dos"))                // Dos como cadena
    println(matchExample(15))                   // Un número entero mayor que 10: 15
    println(matchExample("hola"))               // Una cadena: hola
    println(matchExample(List(1, 2, 3)))        // Una lista con 3 elementos
    println(matchExample(3.14))                 // Algo más
  }
}