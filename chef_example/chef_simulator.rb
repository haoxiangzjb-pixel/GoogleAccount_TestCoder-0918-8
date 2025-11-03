#!/usr/bin/env ruby

# Simulador simples para demonstrar como o Chef usaria o template
require 'securerandom'
require 'erb'

# Definindo as variáveis que seriam usadas no template
template_variables = {
  database_host: 'localhost',
  database_port: 5432,
  database_name: 'myapp',
  server_host: '0.0.0.0',
  server_port: 8080,
  debug_mode: true
}

# Lendo o template
template_content = File.read('/workspace/chef_example/templates/config.erb')

# Criando um binding com as variáveis
b = binding
template_variables.each { |key, value| eval("#{key} = #{value.inspect}", b) }

# Processando o template
renderer = ERB.new(template_content)
rendered_config = renderer.result(b)

# Gerando um nome aleatório para o arquivo de configuração
random_filename = "/tmp/config_#{SecureRandom.hex(8)}.conf"

# Escrevendo o arquivo de configuração
File.write(random_filename, rendered_config)

puts "Arquivo de configuração gerado: #{random_filename}"
puts "Conteúdo do arquivo:"
puts "-" * 40
puts rendered_config
puts "-" * 40