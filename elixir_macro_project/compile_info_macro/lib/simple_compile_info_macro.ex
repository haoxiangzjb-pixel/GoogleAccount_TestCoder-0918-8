defmodule SimpleCompileInfoMacro do
  @moduledoc """
  A simplified module that defines a macro to print compile-time information 
  and save it to a randomly named .ex file.
  """

  defmacro print_compile_info(module_name \\ nil) do
    # Get compile-time information
    file = __CALLER__.file
    line = __CALLER__.line
    module = module_name || __CALLER__.module
    time = :calendar.universal_time() |> :calendar.datetime_to_gregorian_seconds() |> Integer.to_string()
    
    # Generate random filename using timestamp and random number
    random_string = "#{time}_#{:rand.uniform(1000000)}"
    random_name = "compile_info_#{random_string}.ex"
    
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
    IO.puts("  Compile time (seconds since year 0): #{info.compile_time}")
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
    
    # Return the info for potential use
    quote do
      unquote(Macro.escape(info))
    end
  end
end