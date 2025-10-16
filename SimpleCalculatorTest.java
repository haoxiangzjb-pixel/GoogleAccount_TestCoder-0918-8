public class SimpleCalculatorTest {
    public static void main(String[] args) {
        Calculator calculator = new Calculator();
        int testCount = 0;
        int passCount = 0;
        
        // Test positive numbers
        int result1 = calculator.add(2, 3);
        testCount++;
        if (result1 == 5) {
            System.out.println("Test 1 PASSED: add(2, 3) = " + result1);
            passCount++;
        } else {
            System.out.println("Test 1 FAILED: add(2, 3) expected 5, got " + result1);
        }
        
        // Test negative numbers
        int result2 = calculator.add(-4, 3);
        testCount++;
        if (result2 == -1) {
            System.out.println("Test 2 PASSED: add(-4, 3) = " + result2);
            passCount++;
        } else {
            System.out.println("Test 2 FAILED: add(-4, 3) expected -1, got " + result2);
        }
        
        // Test with zero
        int result3 = calculator.add(7, 0);
        testCount++;
        if (result3 == 7) {
            System.out.println("Test 3 PASSED: add(7, 0) = " + result3);
            passCount++;
        } else {
            System.out.println("Test 3 FAILED: add(7, 0) expected 7, got " + result3);
        }
        
        int result4 = calculator.add(-3, 0);
        testCount++;
        if (result4 == -3) {
            System.out.println("Test 4 PASSED: add(-3, 0) = " + result4);
            passCount++;
        } else {
            System.out.println("Test 4 FAILED: add(-3, 0) expected -3, got " + result4);
        }
        
        // Test both zeros
        int result5 = calculator.add(0, 0);
        testCount++;
        if (result5 == 0) {
            System.out.println("Test 5 PASSED: add(0, 0) = " + result5);
            passCount++;
        } else {
            System.out.println("Test 5 FAILED: add(0, 0) expected 0, got " + result5);
        }
        
        // Test large numbers
        int result6 = calculator.add(100, 100);
        testCount++;
        if (result6 == 200) {
            System.out.println("Test 6 PASSED: add(100, 100) = " + result6);
            passCount++;
        } else {
            System.out.println("Test 6 FAILED: add(100, 100) expected 200, got " + result6);
        }
        
        System.out.println("\nTests run: " + testCount);
        System.out.println("Tests passed: " + passCount);
        System.out.println("Tests failed: " + (testCount - passCount));
        
        if (passCount == testCount) {
            System.out.println("All tests PASSED!");
        } else {
            System.out.println("Some tests FAILED!");
        }
    }
}