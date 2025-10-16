"""
Function to solve quadratic equations of the form ax² + bx + c = 0
Returns a tuple of the two solutions (x1, x2), or appropriate values for edge cases
"""
function solve_quadratic(a::Number, b::Number, c::Number)
    # Handle the case where 'a' is zero (not a quadratic equation)
    if a == 0
        if b == 0
            # If both a and b are zero, there's no variable to solve for
            if c == 0
                return ("Infinite solutions", "Infinite solutions")  # 0 = 0
            else
                return ("No solution", "No solution")  # Contradiction like 5 = 0
            end
        else
            # Linear equation bx + c = 0
            x = -c / b
            return (x, x)  # Return the same value twice to maintain tuple format
        end
    end
    
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two distinct real solutions
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # One repeated real solution
        x = -b / (2*a)
        return (x, x)
    else
        # Complex solutions
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        return (x1, x2)
    end
end

# Example usage:
# a, b, c = 1, -5, 6  # x² - 5x + 6 = 0
# solutions = solve_quadratic(a, b, c)
# println("Solutions: $(solutions[1]), $(solutions[2])")