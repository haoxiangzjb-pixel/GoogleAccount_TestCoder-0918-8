defmodule ConcurrentProcesses do
  @moduledoc """
  Módulo que demonstra concorrência em Elixir usando processos.
  Cria múltiplos processos que trabalham concorrentemente e salva o resultado em um arquivo com nome aleatório.
  """

  @doc """
  Inicia a demonstração de concorrência com processos.
  """
  def run do
    # Número de processos para criar
    num_processes = 5

    IO.puts("Iniciando #{num_processes} processos concorrentes...")

    # Criar uma lista de PIDs dos processos filhos
    pids =
      for i <- 1..num_processes do
        # Spawn de um novo processo que executa a função work/2
        spawn(__MODULE__, :work, [i, self()])
      end

    # Aguardar mensagens de todos os processos
    results =
      for _pid <- pids do
        receive do
          {:result, message} -> message
        after
          5000 -> "Timeout"
        end
      end

    # Gerar nome aleatório para o arquivo
    filename = generate_random_filename()

    # Preparar conteúdo do arquivo
    content = prepare_file_content(results)

    # Salvar no arquivo
    save_to_file(filename, content)

    IO.puts("\nProcessos concluídos! Resultado salvo em: #{filename}")
  end

  @doc """
  Função executada por cada processo filho.
  Realiza um trabalho simulado e envia o resultado de volta ao processo pai.
  """
  def work(id, parent_pid) do
    # Simular algum trabalho (delay aleatório)
    delay = :rand.uniform(1000)
    Process.sleep(delay)

    result = "Processo #{id} completado após #{delay}ms - PID: #{inspect(self())}"
    IO.puts(result)

    # Enviar resultado de volta ao processo pai
    send(parent_pid, {:result, result})
  end

  @doc """
  Gera um nome de arquivo aleatório com extensão .txt
  """
  def generate_random_filename do
    # Gerar string aleatória usando :crypto.strong_rand_bytes
    random_bytes = :crypto.strong_rand_bytes(8)
    random_string = Base.encode16(random_bytes, case: :lower)
    
    "resultado_#{random_string}.txt"
  end

  @doc """
  Prepara o conteúdo do arquivo com os resultados dos processos
  """
  def prepare_file_content(results) do
    header = "=== Resultados dos Processos Concorrentes ===\n"
    timestamp = "Gerado em: #{DateTime.utc_now() |> DateTime.to_string()}\n"
    separator = String.duplicate("-", 50) <> "\n"
    
    body = 
      results
      |> Enum.with_index(1)
      |> Enum.map(fn {result, index} -> "#{index}. #{result}\n" end)
      |> Enum.join("")

    header <> timestamp <> separator <> body <> separator
  end

  @doc """
  Salva o conteúdo em um arquivo
  """
  def save_to_file(filename, content) do
    case File.write(filename, content) do
      :ok -> IO.puts("Arquivo salvo com sucesso!")
      {:error, reason} -> IO.puts("Erro ao salvar arquivo: #{reason}")
    end
  end
end

# Executar o módulo
ConcurrentProcesses.run()
