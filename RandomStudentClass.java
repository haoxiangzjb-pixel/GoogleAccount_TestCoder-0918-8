/**
 * 学生类 - 包含学生的基本信息和相关操作方法
 */
public class RandomStudentClass {
    // 私有属性
    private String name;
    private int age;
    private String studentId;
    private String major;
    private double gpa;
    
    // 无参构造函数
    public RandomStudentClass() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.major = "";
        this.gpa = 0.0;
    }
    
    // 有参构造函数
    public RandomStudentClass(String name, int age, String studentId, String major, double gpa) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.major = major;
        this.gpa = gpa;
    }
    
    // Getter方法
    public String getName() {
        return name;
    }
    
    public int getAge() {
        return age;
    }
    
    public String getStudentId() {
        return studentId;
    }
    
    public String getMajor() {
        return major;
    }
    
    public double getGpa() {
        return gpa;
    }
    
    // Setter方法
    public void setName(String name) {
        this.name = name;
    }
    
    public void setAge(int age) {
        if (age > 0 && age < 150) { // 年龄合理性验证
            this.age = age;
        } else {
            System.out.println("输入的年龄不合法！");
        }
    }
    
    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }
    
    public void setMajor(String major) {
        this.major = major;
    }
    
    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) { // GPA合理性验证
            this.gpa = gpa;
        } else {
            System.out.println("GPA应在0.0-4.0之间！");
        }
    }
    
    // 显示学生信息的方法
    public void displayInfo() {
        System.out.println("=== 学生信息 ===");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("专业: " + major);
        System.out.println("GPA: " + gpa);
        System.out.println("===============");
    }
    
    // 计算学术等级的方法
    public String getAcademicLevel() {
        if (gpa >= 3.7) {
            return "优秀";
        } else if (gpa >= 3.0) {
            return "良好";
        } else if (gpa >= 2.0) {
            return "及格";
        } else {
            return "不及格";
        }
    }
    
    // 判断是否为优秀学生
    public boolean isExcellentStudent() {
        return gpa >= 3.7;
    }
    
    // 更新GPA
    public void updateGpa(double newGpa) {
        if (newGpa >= 0.0 && newGpa <= 4.0) {
            this.gpa = newGpa;
            System.out.println("GPA已更新为: " + newGpa);
        } else {
            System.out.println("无效的GPA值！");
        }
    }
    
    // 重写toString方法
    @Override
    public String toString() {
        return "RandomStudentClass{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", major='" + major + '\'' +
                ", gpa=" + gpa +
                '}';
    }
    
    // 主方法，用于测试
    public static void main(String[] args) {
        // 创建学生对象
        RandomStudentClass student1 = new RandomStudentClass("张三", 20, "2021001", "计算机科学", 3.8);
        RandomStudentClass student2 = new RandomStudentClass(); // 使用无参构造函数
        
        // 设置学生2的信息
        student2.setName("李四");
        student2.setAge(19);
        student2.setStudentId("2021002");
        student2.setMajor("软件工程");
        student2.setGpa(3.5);
        
        // 显示学生信息
        student1.displayInfo();
        student2.displayInfo();
        
        // 测试学术等级
        System.out.println(student1.getName() + " 的学术等级: " + student1.getAcademicLevel());
        System.out.println(student2.getName() + " 是否为优秀学生: " + student2.isExcellentStudent());
        
        // 更新GPA
        student2.updateGpa(3.9);
        System.out.println("更新后 " + student2.getName() + " 的学术等级: " + student2.getAcademicLevel());
        
        // 测试toString方法
        System.out.println(student1.toString());
    }
}