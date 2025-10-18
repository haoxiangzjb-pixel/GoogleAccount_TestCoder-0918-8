defmodule CompileTimeDemo do
  @moduledoc """
  Documentation for `CompileTimeDemo`.
  """
  
  require CompileTimeLogger

  @doc """
  Hello world.
  """
  def hello do
    CompileTimeLogger.log_compile_time_info("Hello from compile time!")
    :world
  end
  
  def test do
    CompileTimeLogger.log_compile_time_info("Another compile time message")
    :test
  end
end
