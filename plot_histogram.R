# Função R que gera um histograma e salva em um arquivo com nome aleatório
gerar_histograma = function(dados = NULL, titulo = "Histograma", xlabel = "Valores", ylabel = "Frequência") {
  # Se não for fornecido um conjunto de dados, gerar dados aleatórios
  if (is.null(dados)) {
    dados = rnorm(1000, mean = 50, sd = 15)  # 1000 valores normais com média 50 e desvio padrão 15
  }
  
  # Gerar um nome de arquivo aleatório
  nome_arquivo = paste0("histograma_", sample(10000:99999, 1), ".png")
  
  # Criar o histograma e salvar no arquivo
  png(nome_arquivo, width = 800, height = 600)
  hist(dados, 
       main = titulo,
       xlab = xlabel,
       ylab = ylabel,
       col = "lightblue",
       border = "black")
  dev.off()
  
  # Retornar o nome do arquivo salvo
  cat("Histograma salvo em:", nome_arquivo, "\n")
  return(nome_arquivo)
}

# Exemplo de uso:
# gerar_histograma()
# gerar_histograma(rnorm(500), "Meu Histograma Personalizado", "Valores", "Frequência")