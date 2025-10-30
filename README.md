# Programa Haskell: Leitor e Gravador de Entrada com Nome de Arquivo Aleatório

Este diretório contém um programa Haskell que lê entrada do usuário e salva em um arquivo com nome aleatório.

## Arquivos

- `random_file_writer.hs`: Código-fonte do programa Haskell
- Este arquivo README.md

## Como Executar

Para executar este programa, você precisa ter o compilador Haskell (GHC) instalado. Se você tiver o GHC instalado, execute:

```bash
runhaskell random_file_writer.hs
```

Ou compile e execute:

```bash
ghc random_file_writer.hs
./random_file_writer
```

## Funcionalidade

O programa:
1. Pede ao usuário para digitar uma entrada
2. Gera um nome de arquivo aleatório no formato `user_input_xxxxxxxxxx.txt`
3. Salva a entrada do usuário nesse arquivo
4. Informa ao usuário o nome do arquivo onde a entrada foi salva

## Dependências

O programa usa apenas módulos padrão do Haskell:
- System.Random (para geração de números aleatórios)
- System.IO (para operações de entrada/saída)
- Control.Monad (funções monádicas)
- Data.Char (funções relacionadas a caracteres)
- Data.List (funções relacionadas a listas)

## Nota

Este programa foi desenvolvido para ler uma única linha de entrada do usuário. Se você quiser ler múltiplas linhas, o programa pode ser modificado para continuar lendo até que o usuário digite uma linha específica para terminar.