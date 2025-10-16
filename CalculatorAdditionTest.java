import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.assertEquals;

public class CalculatorAdditionTest {
    private Calculator calculator = new Calculator();

    @Test
    public void testAddPositiveNumbers() {
        assertEquals(5, calculator.add(2, 3));
    }

    @Test
    public void testAddNegativeNumbers() {
        assertEquals(-8, calculator.add(-3, -5));
    }

    @Test
    public void testAddPositiveAndNegativeNumber() {
        assertEquals(0, calculator.add(5, -5));
    }

    @Test
    public void testAddWithZero() {
        assertEquals(7, calculator.add(0, 7));
        assertEquals(7, calculator.add(7, 0));
    }
}