# Receita do Chef para gerar um arquivo de configuração com nome aleatório
require 'securerandom'

# Gerar um nome aleatório para o arquivo de configuração
random_filename = "/tmp/config_#{SecureRandom.hex(8)}.conf"

# Usar o template para gerar o arquivo de configuração
template random_filename do
  source 'config.erb'
  variables(
    database_host: 'localhost',
    database_port: 5432,
    database_name: 'myapp',
    server_host: '0.0.0.0',
    server_port: 8080,
    debug_mode: true
  )
  owner 'root'
  group 'root'
  mode '0644'
  action :create
end

# Exibir o nome do arquivo gerado
ruby_block 'display_filename' do
  block do
    puts "Arquivo de configuração gerado: #{random_filename}"
  end
  action :run
end