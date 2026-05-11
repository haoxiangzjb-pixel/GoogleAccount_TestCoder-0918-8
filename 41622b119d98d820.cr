# Macro para gerar métodos dinamicamente em Crystal

macro generate_methods(*names)
  {% for name in names %}
    def {{ name.id }}
      puts "Método '{{ name }}' foi chamado!"
    end
  {% end %}
end

class Exemplo
  # Gera os métodos: saudacao, despedida, info, status
  generate_methods saudacao, despedida, info, status
end

# Testando os métodos gerados
obj = Exemplo.new
obj.saudacao
obj.despedida
obj.info
obj.status
