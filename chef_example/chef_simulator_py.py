#!/usr/bin/env python3

import random
import string
from datetime import datetime
import os

def generate_random_filename():
    """Gera um nome de arquivo aleatório"""
    random_part = ''.join(random.choices(string.ascii_lowercase + string.digits, k=16))
    return f"/tmp/config_{random_part}.conf"

def render_template(**variables):
    """Simula o processamento de um template ERB do Chef"""
    # Template original
    template = """# Arquivo de configuração gerado pelo Chef
# Criado em <%= Time.now %>

[database]
host = <%= @database_host %>
port = <%= @database_port %>
name = <%= @database_name %>

[server]
host = <%= @server_host %>
port = <%= @server_port %>
debug = <%= @debug_mode %>
"""
    
    # Substitui as variáveis no template (simulando ERB)
    rendered = template.replace("<%= Time.now %>", str(datetime.now()))
    rendered = rendered.replace("<%= @database_host %>", variables.get('database_host', ''))
    rendered = rendered.replace("<%= @database_port %>", str(variables.get('database_port', '')))
    rendered = rendered.replace("<%= @database_name %>", variables.get('database_name', ''))
    rendered = rendered.replace("<%= @server_host %>", variables.get('server_host', ''))
    rendered = rendered.replace("<%= @server_port %>", str(variables.get('server_port', '')))
    rendered = rendered.replace("<%= @debug_mode %>", str(variables.get('debug_mode', '')))
    
    return rendered

# Variáveis que seriam usadas no template
template_variables = {
    'database_host': 'localhost',
    'database_port': 5432,
    'database_name': 'myapp',
    'server_host': '0.0.0.0',
    'server_port': 8080,
    'debug_mode': True
}

# Processa o template
rendered_config = render_template(**template_variables)

# Gera um nome aleatório para o arquivo de configuração
random_filename = generate_random_filename()

# Escreve o arquivo de configuração
with open(random_filename, 'w') as f:
    f.write(rendered_config)

print(f"Arquivo de configuração gerado: {random_filename}")
print("Conteúdo do arquivo:")
print("-" * 40)
print(rendered_config)
print("-" * 40)