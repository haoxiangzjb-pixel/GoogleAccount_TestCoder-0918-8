// Este arquivo demonstra o uso do script em ambiente Node.js
// Para manipulação DOM real, o script principal deve ser usado no navegador

// Simulando funções DOM para ambiente Node.js
global.document = {
    getElementById: function(id) {
        // Simulando elementos DOM
        if (id === 'titulo') {
            return { textContent: 'Título Original', setAttribute: () => {} };
        } else if (id === 'paragrafo') {
            return { textContent: 'Texto original do parágrafo', setAttribute: () => {} };
        } else if (id === 'botao') {
            return { addEventListener: () => {} };
        }
        return null;
    },
    addEventListener: () => {},
    createElement: function(tag) {
        return {
            href: '',
            download: '',
            click: () => console.log('Simulando clique para download'),
            setAttribute: () => {}
        };
    },
    body: {
        appendChild: () => {},
        removeChild: () => {}
    }
};

global.URL = {
    createObjectURL: () => 'blob:test-url'
};

// Importar o script criado
const fs = require('fs');
const path = require('path');

// Lendo o conteúdo do script original
const scriptContent = fs.readFileSync('./script.js', 'utf8');

// Removendo a parte que depende do DOM e criando uma versão adaptada para teste
const testScript = `
// Versão adaptada para testes em Node.js
${scriptContent.replace(/document\.getElementById\(id\)/g, `({
    'titulo': { textContent: 'Título Original', setAttribute: () => {} },
    'paragrafo': { textContent: 'Texto original do parágrafo', setAttribute: () => {} },
    'botao': { addEventListener: () => {} }
}[id])`)}

// Função para gerar nome de arquivo aleatório
function gerarNomeArquivoAleatorio() {
    const caracteres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let nome = '';
    for (let i = 0; i < 10; i++) {
        nome += caracteres.charAt(Math.floor(Math.random() * caracteres.length));
    }
    return nome + '.txt';
}

// Simulação de alteração de texto
function alterarTextoElemento(id, novoTexto) {
    console.log(\`Alterando texto do elemento \${id} para: \${novoTexto}\`);
    return true;
}

// Simulação de salvamento em arquivo
function salvarEmArquivo(nomeArquivo, conteudo) {
    // Em ambiente Node.js, vamos realmente salvar o arquivo
    fs.writeFileSync(nomeArquivo, conteudo);
    console.log(\`Arquivo \${nomeArquivo} salvo com sucesso!\`);
}

// Testar as funções
console.log('Testando geração de nome de arquivo aleatório:');
for (let i = 0; i < 3; i++) {
    console.log('- ' + gerarNomeArquivoAleatorio());
}

console.log('\\nTestando alteração de texto e salvamento:');
const nomeArquivo = gerarNomeArquivoAleatorio();
salvarEmArquivo(nomeArquivo, 'Conteúdo de teste\\nGerado em: ' + new Date().toLocaleString());
`;

// Escrever o script de teste
fs.writeFileSync('./teste_script_funcional.js', testScript);

console.log('Script de teste criado com sucesso!');
console.log('Para testar no navegador, use os arquivos index.html e script.js');