// Script para manipular o DOM e salvar em arquivo com nome aleatório

function manipulateDOMAndSave() {
    // Seleciona um elemento do DOM (vamos usar um elemento com id 'target' como exemplo)
    const targetElement = document.getElementById('target');
    
    if (targetElement) {
        // Altera o texto do elemento
        const newText = 'Texto alterado pelo script DOM!';
        targetElement.textContent = newText;
        
        // Gera um nome de arquivo aleatório
        const randomFileName = 'arquivo-' + Math.random().toString(36).substring(2, 10) + '.txt';
        
        // Cria o conteúdo a ser salvo
        const content = `Texto alterado: ${newText}\nData: ${new Date().toISOString()}`;
        
        // Cria um Blob com o conteúdo
        const blob = new Blob([content], { type: 'text/plain' });
        
        // Cria um objeto URL para o blob
        const url = URL.createObjectURL(blob);
        
        // Cria um elemento <a> para download
        const a = document.createElement('a');
        a.href = url;
        a.download = randomFileName;
        
        // Simula o clique para baixar o arquivo
        document.body.appendChild(a);
        a.click();
        
        // Limpa o elemento e o objeto URL
        document.body.removeChild(a);
        URL.revokeObjectURL(url);
        
        console.log('DOM manipulado e arquivo salvo como:', randomFileName);
    } else {
        console.log('Elemento com id "target" não encontrado no DOM');
    }
}

// Função para usar o script em uma página web
function setupDOMManipulation() {
    // Aguarda o carregamento completo do DOM
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', manipulateDOMAndSave);
    } else {
        manipulateDOMAndSave();
    }
}

// Executa a função de configuração
setupDOMManipulation();

// Exporta a função para uso em outros contextos, se necessário
if (typeof module !== 'undefined' && module.exports) {
    module.exports = { manipulateDOMAndSave, setupDOMManipulation };
}