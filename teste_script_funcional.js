
// Versão adaptada para testes em Node.js
// Função para gerar um nome de arquivo aleatório
function gerarNomeArquivoAleatorio() {
    const caracteres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let nome = '';
    for (let i = 0; i < 10; i++) {
        nome += caracteres.charAt(Math.floor(Math.random() * caracteres.length));
    }
    return nome + '.txt';
}

// Função para alterar o texto de um elemento
function alterarTextoElemento(id, novoTexto) {
    const elemento = ({
    'titulo': { textContent: 'Título Original', setAttribute: () => {} },
    'paragrafo': { textContent: 'Texto original do parágrafo', setAttribute: () => {} },
    'botao': { addEventListener: () => {} }
}[id]);
    if (elemento) {
        elemento.textContent = novoTexto;
        return true;
    }
    return false;
}

// Função para salvar o conteúdo em um arquivo
function salvarEmArquivo(nomeArquivo, conteudo) {
    // Criar um Blob com o conteúdo
    const blob = new Blob([conteudo], { type: 'text/plain' });
    
    // Criar um link temporário para download
    const link = document.createElement('a');
    link.href = URL.createObjectURL(blob);
    link.download = nomeArquivo;
    
    // Simular o clique para download
    document.body.appendChild(link);
    link.click();
    document.body.removeChild(link);
}

// Função principal que combina as operações
function manipularDOMSalvarArquivo(idElemento, novoTexto) {
    // Alterar o texto do elemento
    const sucesso = alterarTextoElemento(idElemento, novoTexto);
    
    if (sucesso) {
        // Gerar nome de arquivo aleatório
        const nomeArquivo = gerarNomeArquivoAleatorio();
        
        // Obter o conteúdo do elemento alterado
        const conteudo = document.getElementById(idElemento).textContent;
        
        // Salvar em arquivo
        salvarEmArquivo(nomeArquivo, `Conteúdo salvo: ${conteudo}\n\nGerado em: ${new Date().toLocaleString()}`);
        
        console.log(`Texto alterado com sucesso e salvo em: ${nomeArquivo}`);
        return true;
    } else {
        console.error(`Elemento com ID '${idElemento}' não encontrado.`);
        return false;
    }
}

// Adicionar evento ao botão para testar a funcionalidade
document.addEventListener('DOMContentLoaded', function() {
    const botao = document.getElementById('botao');
    if (botao) {
        botao.addEventListener('click', function() {
            manipularDOMSalvarArquivo('paragrafo', 'Texto alterado via script!');
        });
    }
});

// Exportar funções para uso em outros contextos (quando possível)
if (typeof module !== 'undefined' && module.exports) {
    module.exports = {
        gerarNomeArquivoAleatorio,
        alterarTextoElemento,
        salvarEmArquivo,
        manipularDOMSalvarArquivo
    };
}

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
    console.log(`Alterando texto do elemento ${id} para: ${novoTexto}`);
    return true;
}

// Simulação de salvamento em arquivo
function salvarEmArquivo(nomeArquivo, conteudo) {
    // Em ambiente Node.js, vamos realmente salvar o arquivo
    fs.writeFileSync(nomeArquivo, conteudo);
    console.log(`Arquivo ${nomeArquivo} salvo com sucesso!`);
}

// Testar as funções
console.log('Testando geração de nome de arquivo aleatório:');
for (let i = 0; i < 3; i++) {
    console.log('- ' + gerarNomeArquivoAleatorio());
}

console.log('\nTestando alteração de texto e salvamento:');
const nomeArquivo = gerarNomeArquivoAleatorio();
salvarEmArquivo(nomeArquivo, 'Conteúdo de teste\nGerado em: ' + new Date().toLocaleString());
