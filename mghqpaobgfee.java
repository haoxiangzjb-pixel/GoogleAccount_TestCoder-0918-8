import org.junit.Test;
import static org.junit.Assert.*;

public class CalculatorAddTest {
    
    public static class Calculator {
        public int add(int a, int b) {
            return a + b;
        }
    }
    
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3));
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-4, 3));
        
        // Test zero
        assertEquals(7, calculator.add(7, 0));
        assertEquals(-3, calculator.add(0, -3));
        assertEquals(0, calculator.add(0, 0));
        
        // Test large numbers
        assertEquals(200, calculator.add(100, 100));
    }
}