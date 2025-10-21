public class SABOKWaWQz {
    // 私有成员变量
    private String name;
    private int age;
    private String studentId;
    private double gpa;
    private String major;

    // 构造函数
    public SABOKWaWQz(String name, int age, String studentId, double gpa, String major) {
        this.name = name;
        this.age = age;
        this.studentId = studentId;
        this.gpa = gpa;
        this.major = major;
    }

    // 默认构造函数
    public SABOKWaWQz() {
        this.name = "";
        this.age = 0;
        this.studentId = "";
        this.gpa = 0.0;
        this.major = "";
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

    public double getGpa() {
        return gpa;
    }

    public String getMajor() {
        return major;
    }

    // Setter方法
    public void setName(String name) {
        this.name = name;
    }

    public void setAge(int age) {
        if (age > 0) {  // 确保年龄为正数
            this.age = age;
        }
    }

    public void setStudentId(String studentId) {
        this.studentId = studentId;
    }

    public void setGpa(double gpa) {
        if (gpa >= 0.0 && gpa <= 4.0) {  // GPA通常在0.0到4.0之间
            this.gpa = gpa;
        }
    }

    public void setMajor(String major) {
        this.major = major;
    }

    // 业务方法
    public boolean isHonorStudent() {
        return gpa >= 3.5;
    }

    public String getGradeLevel() {
        if (gpa >= 3.7) {
            return "A+";
        } else if (gpa >= 3.3) {
            return "A";
        } else if (gpa >= 3.0) {
            return "B+";
        } else if (gpa >= 2.7) {
            return "B";
        } else if (gpa >= 2.3) {
            return "C+";
        } else if (gpa >= 2.0) {
            return "C";
        } else {
            return "F";
        }
    }

    public void displayInfo() {
        System.out.println("学生信息:");
        System.out.println("姓名: " + name);
        System.out.println("年龄: " + age);
        System.out.println("学号: " + studentId);
        System.out.println("GPA: " + gpa);
        System.out.println("专业: " + major);
        System.out.println("等级: " + getGradeLevel());
        System.out.println("是否为优秀学生: " + (isHonorStudent() ? "是" : "否"));
    }

    // 重写toString方法
    @Override
    public String toString() {
        return "SABOKWaWQz{" +
                "name='" + name + '\'' +
                ", age=" + age +
                ", studentId='" + studentId + '\'' +
                ", gpa=" + gpa +
                ", major='" + major + '\'' +
                '}';
    }

    // 重写equals方法
    @Override
    public boolean equals(Object obj) {
        if (this == obj) return true;
        if (obj == null || getClass() != obj.getClass()) return false;
        
        SABOKWaWQz student = (SABOKWaWQz) obj;
        
        return studentId != null ? studentId.equals(student.studentId) : student.studentId == null;
    }

    // 重写hashCode方法
    @Override
    public int hashCode() {
        return studentId != null ? studentId.hashCode() : 0;
    }

    // 主方法用于测试
    public static void main(String[] args) {
        // 创建学生对象
        SABOKWaWQz student1 = new SABOKWaWQz("张三", 20, "2021001", 3.8, "计算机科学");
        SABOKWaWQz student2 = new SABOKWaWQz("李四", 19, "2021002", 2.9, "数学");

        // 显示学生信息
        student1.displayInfo();
        System.out.println();
        student2.displayInfo();

        // 测试其他方法
        System.out.println("\n学生1是否为优秀学生: " + student1.isHonorStudent());
        System.out.println("学生2的等级: " + student2.getGradeLevel());
    }
}