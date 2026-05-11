"""
    solve_linear(a, b)

Resuelve una ecuación lineal de la forma a*x = b.

# Argumentos
- `a`: Coeficiente de x (número real)
- `b`: Término independiente (número real)

# Retorna
- El valor de x que satisface la ecuación, o lanza un error si no hay solución única.

# Ejemplos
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
            error("Infinitas soluciones: 0*x = 0")
        else
            error("Sin solución: 0*x = $b")
        end
    end
    return b / a
end

"""
    solve_linear(A, b)

Resuelve un sistema de ecuaciones lineales A*x = b.

# Argumentos
- `A`: Matriz de coeficientes (n×n)
- `b`: Vector de términos independientes (n)

# Retorna
- Vector x que satisface el sistema A*x = b.

# Ejemplos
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
        error("La matriz es singular, no hay solución única")
    end
    
    return A \ b
end
