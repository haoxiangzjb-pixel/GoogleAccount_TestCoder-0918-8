import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class TestCalculatorAdd_abc123 {
    
    @Test
    public void testAddition() {
        Calculator calculator = new Calculator();
        int result = calculator.add(10, 5);
        assertEquals(15, result, "10 + 5 should equal 15");
    }
    
    @Test
    public void testAdditionWithNegativeNumbers() {
        Calculator calculator = new Calculator();
        int result = calculator.add(-5, -10);
        assertEquals(-15, result, "-5 + (-10) should equal -15");
    }
    
    @Test
    public void testAdditionWithZero() {
        Calculator calculator = new Calculator();
        int result = calculator.add(0, 7);
        assertEquals(7, result, "0 + 7 should equal 7");
    }
}