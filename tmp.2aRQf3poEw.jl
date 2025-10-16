function solve_quadratic(a, b, c)
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Два различных действительных корня
        sqrt_discriminant = sqrt(discriminant)
        root1 = (-b + sqrt_discriminant) / (2*a)
        root2 = (-b - sqrt_discriminant) / (2*a)
        return (root1, root2)
    elseif discriminant == 0
        # Один действительный корень (кратный корень)
        root = -b / (2*a)
        return (root,)
    else
        # Комплексные корни
        sqrt_discriminant = sqrt(Complex(discriminant))
        root1 = (-b + sqrt_discriminant) / (2*a)
        root2 = (-b - sqrt_discriminant) / (2*a)
        return (root1, root2)
    end
end

# Пример использования:
# a, b, c = 1, -3, 2
# roots = solve_quadratic(a, b, c)
# println("Корни: ", roots)