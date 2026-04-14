// Trait Scala com métodos abstratos e concretos
trait Calculadora {
  // Método abstrato: deve ser implementado pelas classes que usarem o trait
  def executarOperacao(a: Double, b: Double): Double

  // Método abstrato: descrição da operação
  def descricaoOperacao: String

  // Método concreto: implementação padrão que usa os métodos abstratos
  def calcular(a: Double, b: Double): Unit = {
    val resultado = executarOperacao(a, b)
    println(s"$descricaoOperacao: $a + $b = $resultado")
  }

  // Método concreto: validação de entrada
  def validarEntrada(a: Double, b: Double): Boolean = {
    !a.isNaN && !b.isNaN && !a.isInfinity && !b.isInfinity
  }

  // Método concreto: cálculo com validação
  def calcularSeguro(a: Double, b: Double): Option[Double] = {
    if (validarEntrada(a, b)) {
      Some(executarOperacao(a, b))
    } else {
      None
    }
  }
}

// Exemplo de classe que implementa o trait
class Soma extends Calculadora {
  override def executarOperacao(a: Double, b: Double): Double = a + b
  override def descricaoOperacao: String = "Soma"
}

class Multiplicacao extends Calculadora {
  override def executarOperacao(a: Double, b: Double): Double = a * b
  override def descricaoOperacao: String = "Multiplicação"
}
