object NumberSummer {
  // Function to sum a list of numbers
  def sumNumbers(numbers: List[Int]): Int = {
    numbers.sum
  }
  
  // Alternative implementation using fold
  def sumNumbersFold(numbers: List[Int]): Int = {
    numbers.foldLeft(0)(_ + _)
  }
  
  // Generic version that works with any numeric type
  def sumNumbersGeneric[T](numbers: List[T])(implicit numeric: Numeric[T]): T = {
    numbers.foldLeft(numeric.zero)(numeric.plus)
  }

  // Example usage
  def main(args: Array[String]): Unit = {
    val numbers = List(1, 2, 3, 4, 5)
    println(s"Sum of $numbers is: ${sumNumbers(numbers)}")
    
    val moreNumbers = List(10, 20, 30)
    println(s"Sum of $moreNumbers is: ${sumNumbersFold(moreNumbers)}")
    
    val doubleNumbers = List(1.5, 2.5, 3.0)
    println(s"Sum of $doubleNumbers is: ${sumNumbersGeneric(doubleNumbers)}")
  }
}