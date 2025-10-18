function solve_quadratic(a, b, c)
    """
    Решает квадратное уравнение ax² + bx + c = 0
    Возвращает кортеж из двух корней (x1, x2)
    """
    # Проверяем, является ли уравнение квадратным
    if a == 0
        if b == 0
            # Если a и b равны 0, то уравнение не имеет решения (если c ≠ 0) или имеет бесконечное количество решений (если c = 0)
            if c == 0
                return ("Бесконечное количество решений", "Бесконечное количество решений")
            else
                return ("Нет решений", "Нет решений")
            end
        else
            # Линейное уравнение bx + c = 0
            x = -c / b
            return (x, x)  # Возвращаем одинаковые значения, так как это линейное уравнение
        end
    end
    
    # Вычисляем дискриминант
    discriminant = b^2 - 4*a*c
    
    if discriminant > 0
        # Два различных вещественных корня
        sqrt_discriminant = sqrt(discriminant)
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    elseif discriminant == 0
        # Один вещественный корень (кратный корень)
        x = -b / (2*a)
        return (x, x)
    else
        # Комплексные корни
        sqrt_discriminant = sqrt(complex(discriminant))
        x1 = (-b + sqrt_discriminant) / (2*a)
        x2 = (-b - sqrt_discriminant) / (2*a)
        return (x1, x2)
    end
end

# Пример использования:
# a, b, c = 1, -5, 6  # Уравнение x² - 5x + 6 = 0
# roots = solve_quadratic(a, b, c)
# println("Корни уравнения: ", roots)