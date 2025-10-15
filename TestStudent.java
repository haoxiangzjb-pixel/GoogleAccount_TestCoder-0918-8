public class TestStudent {
    public static void main(String[] args) {
        // 创建Student_660c52ce对象
        Student_660c52ce student1 = new Student_660c52ce();
        student1.setName("张三");
        student1.setAge(20);
        student1.setStudentId("20210001");
        student1.setMajor("计算机科学");
        student1.setGpa(3.8);

        // 使用有参构造函数创建另一个Student_660c52ce对象
        Student_660c52ce student2 = new Student_660c52ce("李四", 19, "20210002", "数学", 3.2);

        // 显示学生信息
        System.out.println("=== 学生1信息 ===");
        student1.displayInfo();
        System.out.println("是否优秀学生: " + student1.isExcellent());
        System.out.println("预计毕业年份: " + student1.getGraduationYear(2023));

        System.out.println("\n=== 学生2信息 ===");
        student2.displayInfo();
        System.out.println("是否优秀学生: " + student2.isExcellent());
        System.out.println("预计毕业年份: " + student2.getGraduationYear(2023));

        // 测试toString方法
        System.out.println("\n=== 使用toString方法 ===");
        System.out.println(student1.toString());
        System.out.println(student2.toString());
    }
}