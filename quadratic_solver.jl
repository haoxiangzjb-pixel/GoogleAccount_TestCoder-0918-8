# Function to solve quadratic equations of the form ax^2 + bx + c = 0
function solve_quadratic(a::Float64, b::Float64, c::Float64)
    # Calculate the discriminant
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Two real roots
        root1 = (-b + sqrt(discriminant)) / (2*a)
        root2 = (-b - sqrt(discriminant)) / (2*a)
        return ("real", root1, root2)
    elseif discriminant == 0
        # One real root
        root = -b / (2*a)
        return ("real", root, root)
    else
        # Complex roots
        real_part = -b / (2*a)
        imaginary_part = sqrt(-discriminant) / (2*a)
        return ("complex", complex(real_part, imaginary_part), complex(real_part, -imaginary_part))
    end
end

# Example usage:
# result = solve_quadratic(1.0, -5.0, 6.0)
# println(result)