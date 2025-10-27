import java.io.PrintWriter;
import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

// 模拟Scala样例类的Java实现
class PointClass {
    private final double x;
    private final double y;

    public PointClass(double x, double y) {
        this.x = x;
        this.y = y;
    }

    public double getX() {
        return x;
    }

    public double getY() {
        return y;
    }

    @Override
    public String toString() {
        return String.format("Point(%f, %f)", x, y);
    }
    
    // 模拟Scala样例类的copy方法
    public PointClass copy(double newX, double newY) {
        return new PointClass(newX, newY);
    }
}

public class Point {
    public static void main(String[] args) {
        // 创建一个坐标点实例
        PointClass point = new PointClass(3.5, 7.2);
        
        // 生成随机文件名
        Random random = new Random();
        String randomFileName = "point_" + random.nextInt(10000) + ".txt";
        
        try {
            // 将坐标点保存到随机命名的文件中
            PrintWriter writer = new PrintWriter(new FileWriter(randomFileName));
            writer.write(point.toString());
            writer.close();
            
            System.out.println("坐标点 " + point + " 已保存到文件: " + randomFileName);
        } catch (IOException e) {
            System.err.println("写入文件时出错: " + e.getMessage());
        }
    }
}