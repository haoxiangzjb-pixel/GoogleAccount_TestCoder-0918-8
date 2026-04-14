case class Point(x: Double, y: Double)

object Main extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 7.2)
  
  // 生成随机文件名
  val randomName = scala.util.Random.alphanumeric.take(8).mkString
  val fileName = s"point_$randomName.txt"
  
  // 将坐标点保存到文件
  val content = s"${point.x},${point.y}"
  val writer = new java.io.PrintWriter(new java.io.File(fileName))
  try {
    writer.write(content)
    println(s"坐标点 $point 已保存到文件: $fileName")
  } finally {
    writer.close()
  }
}
