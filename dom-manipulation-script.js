// Script para manipular o DOM e salvar em arquivo com nome aleatório

function manipulateDOMAndSave() {
    // Função para alterar o texto de um elemento
    function changeElementText(selector, newText) {
        const element = document.querySelector(selector);
        if (element) {
            element.textContent = newText;
            return true;
        }
        console.warn(`Elemento com seletor "${selector}" não encontrado.`);
        return false;
    }

    // Função para gerar nome de arquivo aleatório
    function generateRandomFileName(extension = 'txt') {
        const timestamp = Date.now();
        const randomNum = Math.floor(Math.random() * 10000);
        return `arquivo_${timestamp}_${randomNum}.${extension}`;
    }

    // Função para salvar conteúdo em arquivo
    function saveToFile(content, filename) {
        const blob = new Blob([content], { type: 'text/plain' });
        const url = URL.createObjectURL(blob);
        
        const a = document.createElement('a');
        a.href = url;
        a.download = filename;
        
        document.body.appendChild(a);
        a.click();
        
        // Limpar após o download
        setTimeout(() => {
            document.body.removeChild(a);
            window.URL.revokeObjectURL(url);
        }, 100);
    }

    // Exemplo de uso
    const newContent = "Texto alterado via script DOM!";
    const elementSelector = "#target-element"; // ou qualquer seletor CSS
    
    // Alterar o texto do elemento (se existir)
    const success = changeElementText(elementSelector, newContent);
    
    // Preparar conteúdo para salvar
    let contentToSave = `Texto alterado: ${newContent}\n`;
    contentToSave += `Data: ${new Date().toISOString()}\n`;
    contentToSave += `Elemento alvo: ${elementSelector}\n`;
    contentToSave += `Alteração bem-sucedida: ${success ? 'Sim' : 'Não'}\n`;
    
    // Gerar nome de arquivo aleatório
    const randomFileName = generateRandomFileName('txt');
    
    // Salvar conteúdo em arquivo
    saveToFile(contentToSave, randomFileName);
    
    console.log(`Arquivo "${randomFileName}" salvo com sucesso!`);
}

// Tornar a função disponível globalmente para uso no navegador
window.manipulateDOMAndSave = manipulateDOMAndSave;

// Executar automaticamente se desejado (descomente a linha abaixo)
// manipulateDOMAndSave();