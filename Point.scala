// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double)

object PointApp extends App {
  // 创建一个坐标点实例
  val point = Point(3.5, 4.2)
  
  // 生成随机文件名（使用时间戳和随机数确保唯一性）
  val fileName = s"point_${System.currentTimeMillis()}_${scala.util.Random.nextInt(10000)}.txt"
  
  // 将坐标点信息保存到文件
  import java.io.PrintWriter
  val writer = new PrintWriter(fileName)
  writer.write(point.toString)
  writer.close()
  
  println(s"坐标点已保存到文件: $fileName")
  println(s"坐标点内容: $point")
}