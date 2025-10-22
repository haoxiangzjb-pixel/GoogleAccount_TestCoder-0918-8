# Julia function to solve quadratic equations
# Solves equations of the form ax^2 + bx + c = 0

function solve_quadratic(a, b, c)
    # Check if 'a' is zero (which would make it a linear equation)
    if a == 0
        if b == 0
            # If both a and b are zero, there's no solution unless c is also zero
            if c == 0
                println("Infinite solutions (any x satisfies the equation)")
                return []
            else
                println("No solution exists")
                return []
            end
        else
            # Linear equation: bx + c = 0, so x = -c/b
            x = -c / b
            println("This is a linear equation. Solution: x = $x")
            return [x]
        end
    end

    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        x1 = (-b + sqrt(discriminant)) / (2*a)
        x2 = (-b - sqrt(discriminant)) / (2*a)
        println("Two real roots: x1 = $x1, x2 = $x2")
        return [x1, x2]
    elseif discriminant == 0
        # One repeated root
        x = -b / (2*a)
        println("One repeated root: x = $x")
        return [x]
    else
        # Complex roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        x1 = complex(real_part, imaginary_part)
        x2 = complex(real_part, -imaginary_part)
        println("Two complex roots: x1 = $x1, x2 = $x2")
        return [x1, x2]
    end
end

# Example usage:
println("Example: x^2 - 5x + 6 = 0")
roots = solve_quadratic(1, -5, 6)

println("\nExample: x^2 - 2x + 1 = 0")
roots = solve_quadratic(1, -2, 1)

println("\nExample: x^2 + 1 = 0")
roots = solve_quadratic(1, 0, 1)