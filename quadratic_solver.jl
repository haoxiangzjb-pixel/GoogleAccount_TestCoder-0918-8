function solve_quadratic(a, b, c)
    """
    Solve quadratic equation ax^2 + bx + c = 0
    Returns a tuple of the two solutions (real or complex)
    """
    discriminant = b^2 - 4a*c
    
    if discriminant > 0
        # Two real solutions
        x1 = (-b + sqrt(discriminant)) / (2a)
        x2 = (-b - sqrt(discriminant)) / (2a)
        return (x1, x2)
    elseif discriminant == 0
        # One real solution (repeated root)
        x = -b / (2a)
        return (x, x)
    else
        # Complex solutions
        real_part = -b / (2a)
        imag_part = sqrt(-discriminant) / (2a)
        x1 = complex(real_part, imag_part)
        x2 = complex(real_part, -imag_part)
        return (x1, x2)
    end
end

# Example usage:
# a, b, c = 1, -5, 6  # x^2 - 5x + 6 = 0
# solutions = solve_quadratic(a, b, c)
# println("Solutions: ", solutions)