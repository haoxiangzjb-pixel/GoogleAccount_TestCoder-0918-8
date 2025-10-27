public class TestCalculatorAdd8732 {
    
    public static void main(String[] args) {
        Calculator calculator = new Calculator();
        
        // Test integer addition
        int result1 = calculator.add(5, 3);
        if (result1 == 8) {
            System.out.println("PASS: 5 + 3 = " + result1);
        } else {
            System.out.println("FAIL: 5 + 3 expected 8, got " + result1);
        }
        
        // Test negative addition
        int result2 = calculator.add(-5, -3);
        if (result2 == -8) {
            System.out.println("PASS: -5 + (-3) = " + result2);
        } else {
            System.out.println("FAIL: -5 + (-3) expected -8, got " + result2);
        }
        
        // Test addition with zero
        int result3 = calculator.add(10, 0);
        if (result3 == 10) {
            System.out.println("PASS: 10 + 0 = " + result3);
        } else {
            System.out.println("FAIL: 10 + 0 expected 10, got " + result3);
        }
        
        // Test double addition
        double result4 = calculator.add(2.5, 3.7);
        if (Math.abs(result4 - 6.2) < 0.001) {
            System.out.println("PASS: 2.5 + 3.7 = " + result4);
        } else {
            System.out.println("FAIL: 2.5 + 3.7 expected 6.2, got " + result4);
        }
        
        System.out.println("All tests completed.");
    }
}