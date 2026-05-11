% Script para plotar múltiplas linhas e salvar com nome aleatório

% Dados de exemplo
x = linspace(0, 2*pi, 100);
y1 = sin(x);
y2 = cos(x);
y3 = sin(2*x);
y4 = cos(2*x);

% Criar figura
figure;
hold on;

% Plotar múltiplas linhas
plot(x, y1, 'r-', 'LineWidth', 2, 'DisplayName', 'sin(x)');
plot(x, y2, 'b--', 'LineWidth', 2, 'DisplayName', 'cos(x)');
plot(x, y3, 'g-.', 'LineWidth', 2, 'DisplayName', 'sin(2x)');
plot(x, y4, 'm:', 'LineWidth', 2, 'DisplayName', 'cos(2x)');

% Configurar gráfico
xlabel('x');
ylabel('y');
title('Múltiplas Linhas - Funções Trigonométricas');
legend('show', 'Location', 'best');
grid on;
hold off;

% Gerar nome aleatório para o arquivo
randomName = sprintf('plot_%s.png', char(randi([97 122], 1, 16)));

% Salvar figura
saveas(gcf, randomName);

% Exibir nome do arquivo salvo
fprintf('Gráfico salvo como: %s\n', randomName);
