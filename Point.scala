// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 4.2)
  
  // 生成随机文件名
  import java.util.UUID
  val randomFileName = s"point_${UUID.randomUUID().toString.substring(0, 8)}.scala"
  
  // 将样例类定义保存到随机命名的文件中
  import java.io.PrintWriter
  val writer = new PrintWriter(randomFileName)
  writer.write(
    s"""// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($$x, $$y)"
}

// 创建一个坐标点实例
val point = Point(3.5, 4.2)
println(point)
""")
  writer.close()
  
  println(s"样例类已保存到文件: $$randomFileName")
  println(s"坐标点: $$point")
}