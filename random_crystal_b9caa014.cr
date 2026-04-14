# Macro em Crystal para gerar métodos dinamicamente

macro generate_methods(*names)
  {% for name in names %}
    def {{ name.id }}
      puts "Método '{{ name }}' foi chamado!"
    end
  {% end %}
end

# Gerando métodos usando o macro
generate_methods ola, mundo, teste, crystal, programacao

# Chamando os métodos gerados
ola
mundo
teste
crystal
programacao
