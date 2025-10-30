// Este script testa apenas as funções que não dependem do DOM

// Função para gerar um nome de arquivo aleatório
function gerarNomeArquivoAleatorio() {
    const caracteres = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789';
    let nome = '';
    for (let i = 0; i < 10; i++) {
        nome += caracteres.charAt(Math.floor(Math.random() * caracteres.length));
    }
    return nome + '.txt';
}

// Simulação de salvamento em arquivo
function salvarEmArquivo(nomeArquivo, conteudo) {
    const fs = require('fs');
    fs.writeFileSync(nomeArquivo, conteudo);
    console.log(`Arquivo ${nomeArquivo} salvo com sucesso!`);
}

// Testar as funções
console.log('Testando geração de nome de arquivo aleatório:');
for (let i = 0; i < 5; i++) {
    console.log('- ' + gerarNomeArquivoAleatorio());
}

console.log('\nTestando salvamento em arquivo:');
const nomeArquivo = gerarNomeArquivoAleatorio();
salvarEmArquivo(nomeArquivo, `Conteúdo de teste\nGerado em: ${new Date().toLocaleString()}`);

console.log('\nTeste concluído com sucesso!');