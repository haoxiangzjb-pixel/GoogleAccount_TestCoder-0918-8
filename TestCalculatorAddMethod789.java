import org.junit.Test;
import static org.junit.Assert.*;

public class TestCalculatorAddMethod789 {
    
    @Test
    public void testAddIntegers() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5, calculator.add(2, 3));
        
        // Test negative numbers
        assertEquals(-5, calculator.add(-2, -3));
        
        // Test mixed positive and negative
        assertEquals(0, calculator.add(-5, 5));
        
        // Test with zero
        assertEquals(42, calculator.add(42, 0));
        assertEquals(42, calculator.add(0, 42));
    }
    
    @Test
    public void testAddDoubles() {
        Calculator calculator = new Calculator();
        
        // Test positive numbers
        assertEquals(5.5, calculator.add(2.2, 3.3), 0.01);
        
        // Test negative numbers
        assertEquals(-5.5, calculator.add(-2.2, -3.3), 0.01);
        
        // Test mixed positive and negative
        assertEquals(0.0, calculator.add(-5.5, 5.5), 0.01);
        
        // Test with zero
        assertEquals(42.5, calculator.add(42.5, 0.0), 0.01);
        assertEquals(42.5, calculator.add(0.0, 42.5), 0.01);
    }
    
    @Test
    public void testAddEdgeCases() {
        Calculator calculator = new Calculator();
        
        // Test maximum and minimum integer values
        assertEquals(Integer.MAX_VALUE, calculator.add(Integer.MAX_VALUE, 0));
        assertEquals(Integer.MIN_VALUE, calculator.add(Integer.MIN_VALUE, 0));
    }
}