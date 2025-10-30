# Script de Manipulação de DOM

Este projeto contém scripts JavaScript que manipulam o DOM para alterar o texto de um elemento e salvam em um arquivo com nome aleatório.

## Arquivos

1. **dom-manipulation-script.js** - Script principal para uso no navegador
   - Manipula o DOM para alterar o texto de um elemento
   - Gera um nome de arquivo aleatório
   - Salva o conteúdo em um arquivo

2. **example.html** - Página HTML de exemplo para demonstrar o uso do script
   - Contém um elemento com ID `target-element`
   - Botão para acionar a manipulação do DOM e salvamento

3. **node-version.js** - Versão adaptada para uso com Node.js
   - Simula manipulação de DOM
   - Gera e salva arquivo com nome aleatório

## Como usar

### No navegador:
1. Abra o arquivo `example.html` em um navegador
2. Clique no botão "Alterar Texto e Salvar Arquivo"
3. O texto do parágrafo será alterado e um arquivo será baixado

### Com Node.js:
Execute: `node node-version.js`

O script irá simular a manipulação do DOM e salvar um arquivo com nome aleatório no diretório atual.