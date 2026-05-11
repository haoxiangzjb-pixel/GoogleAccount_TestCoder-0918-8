"""
    solve_linear(a, b)

Resuelve la ecuación lineal a*x = b para x.

# Argumentos
- `a`: Coeficiente de x (debe ser diferente de 0)
- `b`: Término independiente

# Retorna
- El valor de x que satisface la ecuación

# Ejemplo
```julia
julia> solve_linear(2, 6)
3.0

julia> solve_linear(-4, 8)
-2.0
```
"""
function solve_linear(a::Real, b::Real)
    if a == 0
        if b == 0
            error("La ecuación tiene infinitas soluciones (0*x = 0)")
        else
            error("La ecuación no tiene solución (0*x = $b)")
        end
    end
    return b / a
end

# Función adicional para sistemas de ecuaciones lineales Ax = b
"""
    solve_linear(A, b)

Resuelve el sistema de ecuaciones lineales A*x = b para x.

# Argumentos
- `A`: Matriz de coeficientes (n×n)
- `b`: Vector de términos independientes (n)

# Retorna
- El vector x que satisface el sistema

# Ejemplo
```julia
julia> A = [2 1; 1 -1]
julia> b = [5, 1]
julia> solve_linear(A, b)
[2.0, 1.0]
```
"""
function solve_linear(A::AbstractMatrix, b::AbstractVector)
    if size(A, 1) != size(A, 2)
        error("La matriz A debe ser cuadrada")
    end
    if size(A, 1) != length(b)
        error("Las dimensiones de A y b no son compatibles")
    end
    
    # Verificar si la matriz es singular
    if det(A) ≈ 0
        error("La matriz es singular, el sistema no tiene solución única")
    end
    
    return A \ b
end
