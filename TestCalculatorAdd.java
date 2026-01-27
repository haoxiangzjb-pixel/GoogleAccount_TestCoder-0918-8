import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class TestCalculatorAdd {

    @Test
    public void testAddPositiveNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(2, 3));
    }

    @Test
    public void testAddNegativeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(-5, calculator.add(-2, -3));
    }

    @Test
    public void testAddPositiveAndNegativeNumbers() {
        Calculator calculator = new Calculator();
        assertEquals(1, calculator.add(3, -2));
    }

    @Test
    public void testAddZero() {
        Calculator calculator = new Calculator();
        assertEquals(5, calculator.add(5, 0));
    }
}