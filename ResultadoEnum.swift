// Enum com casos associados em Swift
enum Resultado<T> {
    case sucesso(T)
    case falha(String)
    case carregando(Progresso?)
}

struct Progresso {
    let valor: Double
    let mensagem: String
}

// Exemplo de uso
let resultado1: Resultado<Int> = .sucesso(42)
let resultado2: Resultado<String> = .falha("Ocorreu um erro inesperado")
let resultado3: Resultado<Double> = .carregando(Progresso(valor: 0.5, mensagem: "Processando..."))

// Função para demonstrar o uso do enum com switch
func exibirResultado<T>(_ resultado: Resultado<T>) {
    switch resultado {
    case .sucesso(let valor):
        print("Operação bem-sucedida com valor: \(valor)")
    case .falha(let mensagem):
        print("Falha na operação: \(mensagem)")
    case .carregando(let progresso?):
        print("Carregando... \(progresso.mensagem) - \(Int(progresso.valor * 100))% completo")
    case .carregando(nil):
        print("Carregando...")
    }
}