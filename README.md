# Script de Manipulação de DOM com Salvamento em Arquivo Aleatório

Este projeto contém um script JavaScript que demonstra como manipular o DOM para alterar o texto de um elemento e salvar o conteúdo em um arquivo com nome aleatório.

## Arquivos criados:

1. **index.html** - Página HTML de exemplo com elementos para testar a manipulação do DOM
2. **script.js** - Script principal com as funcionalidades de manipulação do DOM e salvamento em arquivo
3. **teste_apenas_funcoes.js** - Script de teste para verificar as funções de geração de nome aleatório e salvamento em arquivo

## Funcionalidades do script.js:

- `gerarNomeArquivoAleatorio()` - Gera um nome de arquivo aleatório com 10 caracteres
- `alterarTextoElemento(id, novoTexto)` - Altera o texto de um elemento com base no ID
- `salvarEmArquivo(nomeArquivo, conteudo)` - Salva conteúdo em um arquivo usando a API do navegador
- `manipularDOMSalvarArquivo(idElemento, novoTexto)` - Combina as operações de alteração de texto e salvamento

## Como usar no navegador:

1. Abra o arquivo `index.html` em um navegador
2. Clique no botão "Alterar Texto"
3. O texto do parágrafo será alterado e um arquivo com nome aleatório será baixado automaticamente

## Como testar as funções (Node.js):

Execute o script de teste para verificar a funcionalidade de geração de nomes aleatórios e salvamento em arquivo:

```bash
node teste_apenas_funcoes.js
```

## Observações:

- A funcionalidade completa (manipulação DOM + salvamento) funciona apenas no navegador
- No ambiente Node.js, apenas as funções de geração de nome e salvamento podem ser testadas
- O script inclui tratamento de erros e mensagens de log para facilitar o debug