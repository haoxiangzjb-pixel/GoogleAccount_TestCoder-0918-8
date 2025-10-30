// Enum com casos associados em Swift
enum Resultado<T> {
    case sucesso(T)
    case falha(String)
    case carregando(Progresso?)
}

struct Progresso {
    let atual: Int
    let total: Int
}

// Exemplo de uso
let resultado1: Resultado<Int> = .sucesso(42)
let resultado2: Resultado<String> = .falha("Erro de conexão")
let resultado3: Resultado<Double> = .carregando(Progresso(atual: 5, total: 10))