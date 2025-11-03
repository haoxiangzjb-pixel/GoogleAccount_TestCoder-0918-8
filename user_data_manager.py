import json
import random
import string
import os


def salvar_dados_usuario(dados_usuario, diretorio_destino="./dados_usuarios/"):
    """
    Função que manipula um dicionário com dados de usuário e salva em um arquivo com nome aleatório.
    
    Args:
        dados_usuario (dict): Dicionário contendo os dados do usuário
        diretorio_destino (str): Diretório onde o arquivo será salvo (padrão: "./dados_usuarios/")
    
    Returns:
        str: Caminho completo do arquivo salvo
    """
    # Garantir que o diretório de destino exista
    os.makedirs(diretorio_destino, exist_ok=True)
    
    # Gerar um nome de arquivo aleatório
    nome_arquivo = ''.join(random.choices(string.ascii_letters + string.digits, k=10)) + '.json'
    caminho_arquivo = os.path.join(diretorio_destino, nome_arquivo)
    
    # Salvar o dicionário em formato JSON no arquivo
    with open(caminho_arquivo, 'w', encoding='utf-8') as arquivo:
        json.dump(dados_usuario, arquivo, ensure_ascii=False, indent=4)
    
    return caminho_arquivo


def carregar_dados_usuario(caminho_arquivo):
    """
    Função auxiliar para carregar dados de usuário de um arquivo JSON.
    
    Args:
        caminho_arquivo (str): Caminho completo do arquivo a ser carregado
    
    Returns:
        dict: Dicionário com os dados do usuário
    """
    with open(caminho_arquivo, 'r', encoding='utf-8') as arquivo:
        dados = json.load(arquivo)
    return dados


# Exemplo de uso
if __name__ == "__main__":
    # Exemplo de dados de usuário
    dados_usuario = {
        "nome": "João Silva",
        "email": "joao.silva@example.com",
        "idade": 30,
        "cidade": "São Paulo",
        "profissao": "Desenvolvedor"
    }
    
    # Salvar os dados em um arquivo com nome aleatório
    caminho_salvo = salvar_dados_usuario(dados_usuario)
    print(f"Dados do usuário salvos em: {caminho_salvo}")
    
    # Carregar e exibir os dados para verificar
    dados_carregados = carregar_dados_usuario(caminho_salvo)
    print("Dados carregados do arquivo:")
    print(json.dumps(dados_carregados, indent=4, ensure_ascii=False))