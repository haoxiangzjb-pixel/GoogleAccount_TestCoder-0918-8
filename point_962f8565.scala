// 定义一个Scala样例类表示坐标点
case class Point(x: Double, y: Double) {
  override def toString: String = s"Point($x, $y)"
}

// 创建一个坐标点实例
val point = Point(3.5, 4.2)
println(point)
