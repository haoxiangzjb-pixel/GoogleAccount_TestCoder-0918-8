# Test file to demonstrate the usage of the CompileInfoMacro
defmodule TestModule do
  # Import the macro
  import CompileInfoMacro

  # Use the macro to print compile-time information and save to a random file
  print_compile_info(__MODULE__)

  def test_function do
    :ok
  end
end