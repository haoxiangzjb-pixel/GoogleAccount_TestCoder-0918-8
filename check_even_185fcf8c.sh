#!/bin/bash

# Função para verificar se um número é par
is_even() {
    local num=$1
    
    # Verifica se o argumento é um número válido
    if ! [[ "$num" =~ ^-?[0-9]+$ ]]; then
        echo "Erro: Por favor, forneça um número válido."
        return 1
    fi
    
    # Verifica se o número é par (resto da divisão por 2 é zero)
    if [ $((num % 2)) -eq 0 ]; then
        echo "$num é PAR"
        return 0
    else
        echo "$num é ÍMPAR"
        return 1
    fi
}

# Exemplo de uso
if [ $# -eq 1 ]; then
    is_even "$1"
else
    echo "Uso: $0 <número>"
    echo "Exemplo: $0 10"
fi
