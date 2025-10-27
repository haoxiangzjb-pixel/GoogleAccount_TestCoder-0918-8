import java.io.FileWriter;
import java.io.IOException;
import java.util.Random;

// 使用Java实现类似Scala样例类功能的坐标点类
public class Point {
    private final double x;
    private final double y;
    
    // 构造函数
    public Point(double x, double y) {
        this.x = x;
        this.y = y;
    }
    
    // Getter方法
    public double getX() {
        return x;
    }
    
    public double getY() {
        return y;
    }
    
    // 重写toString方法，类似Scala样例类的默认行为
    @Override
    public String toString() {
        return String.format("Point(%.1f, %.1f)", x, y);
    }
    
    // 重写equals方法
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        Point point = (Point) obj;
        return Double.compare(point.x, x) == 0 && Double.compare(point.y, y) == 0;
    }
    
    // 重写hashCode方法
    @Override
    public int hashCode() {
        return java.util.Objects.hash(x, y);
    }
    
    // 保存到随机命名的文件的方法
    public void saveToFile() throws IOException {
        // 生成随机文件名
        String fileName = "point_" + System.currentTimeMillis() + "_" + new Random().nextInt(10000) + ".txt";
        
        // 将坐标点信息保存到文件
        try (FileWriter writer = new FileWriter(fileName)) {
            writer.write(this.toString());
        }
        
        System.out.println("坐标点已保存到文件: " + fileName);
        System.out.println("坐标点内容: " + this);
    }
    
    // 主方法用于演示
    public static void main(String[] args) {
        try {
            // 创建一个坐标点实例
            Point point = new Point(3.5, 4.2);
            
            // 保存到随机命名的文件
            point.saveToFile();
        } catch (IOException e) {
            System.err.println("文件操作出错: " + e.getMessage());
        }
    }
}