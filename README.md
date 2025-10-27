# Scala坐标点样例类实现

## 项目概述
这个项目实现了一个Scala样例类来表示坐标点，并将其保存到随机命名的文件中。

## 代码结构
- `Point.scala`: 包含定义的样例类和主应用程序

## Scala样例类特性
- `case class Point(x: Double, y: Double)`: 定义了一个不可变的坐标点类
- 样例类自动提供了以下功能：
  - 构造函数参数自动成为val字段
  - 自动生成toString、equals和hashCode方法
  - 支持模式匹配
  - 自动生成copy方法

## 功能说明
- 创建坐标点实例：`Point(3.5, 4.2)`
- 生成随机文件名：使用时间戳和随机数确保唯一性
- 将坐标点信息保存到文件中

## 运行结果
程序成功运行并生成了类似`point_1761579030444_3284.txt`的文件，内容为`Point(3.5,4.2)`。

## 编译和运行命令
```bash
scalac Point.scala
scala PointApp
```