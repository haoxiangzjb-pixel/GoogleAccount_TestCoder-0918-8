macro generate_methods(*names)
  {% for name in names %}
    def {{ name.id }}
      puts "Método {{ name.id }} executado!"
    end
  {% end %}
end

class MinhaClasse
  generate_methods metodo1, metodo2, metodo3, saudacao
end

obj = MinhaClasse.new
obj.metodo1
obj.metodo2
obj.metodo3
obj.saudacao
