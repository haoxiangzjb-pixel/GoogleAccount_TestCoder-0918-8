# Demo file to demonstrate the usage of the SimpleCompileInfoMacro
defmodule DemoModule do
  # Import the simple macro
  import SimpleCompileInfoMacro

  # Use the macro to print compile-time information and save to a random file
  print_compile_info(__MODULE__)

  def demo_function do
    IO.puts("Demo function executed")
    :ok
  end
end

# Example of using the macro without specifying a module name
defmodule AnotherDemo do
  import SimpleCompileInfoMacro
  
  print_compile_info()
  
  def another_function do
    :ok
  end
end