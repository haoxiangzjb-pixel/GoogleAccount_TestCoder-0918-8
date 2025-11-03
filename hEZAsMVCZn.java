import org.junit.Test;
import static org.junit.Assert.assertEquals;

public class hEZAsMVCZn {
    @Test
    public void testAdd() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3));
        
        // Test negative numbers
        assertEquals(-1, calculator.add(-4, 3));
        
        // Test with zero
        assertEquals(7, calculator.add(7, 0));
        assertEquals(-3, calculator.add(0, -3));
        
        // Test two zeros
        assertEquals(0, calculator.add(0, 0));
    }
}