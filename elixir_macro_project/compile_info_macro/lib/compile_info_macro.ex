defmodule CompileInfoMacro do
  @moduledoc """
  A module that defines a macro to print compile-time information 
  and save it to a randomly named .ex file.
  """

  defmacro print_compile_info(module_name \\ nil) do
    # Get compile-time information
    file = __CALLER__.file
    line = __CALLER__.line
    module = module_name || __CALLER__.module
    time = DateTime.utc_now() |> DateTime.to_string()
    
    # Generate random filename
    random_name = generate_random_filename()
    
    # Prepare compile information
    info = %{
      module: module,
      file: file,
      line: line,
      compile_time: time,
      random_filename: random_name
    }
    
    # Print compile-time information
    IO.puts("Compile-time information:")
    IO.puts("  Module: #{inspect(info.module)}")
    IO.puts("  File: #{info.file}")
    IO.puts("  Line: #{info.line}")
    IO.puts("  Compile time: #{info.compile_time}")
    IO.puts("  Random filename: #{info.random_filename}")
    
    # Create content to save
    content = """
    # Compile-time information saved at: #{info.compile_time}
    # Generated for module: #{inspect(info.module)}
    # Source file: #{info.file}
    # At line: #{info.line}
    
    defmodule CompileInfo do
      def get_info do
        %{
          module: #{inspect(info.module)},
          file: #{inspect(info.file)},
          line: #{info.line},
          compile_time: #{inspect(info.compile_time)},
          random_filename: #{inspect(info.random_filename)}
        }
      end
    end
    """
    
    # Write to randomly named file
    File.write!(random_name, content)
    IO.puts("Compile-time information saved to: #{random_name}")
    
    # Return nil as we're just printing and saving info
    quote do
      unquote(Macro.escape(info))
    end
  end
  
  defp generate_random_filename do
    # Generate a random string for the filename
    random_string = 
      16
      |> :crypto.strong_rand_bytes()
      |> Base.encode16()
      |> String.downcase()
    
    "compile_info_#{random_string}.ex"
  end
end