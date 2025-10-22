defmodule CompilerMacro do
  defmacro print_and_save_compile_info(message) do
    # 获取编译时信息
    compile_info = %{
      module: __CALLER__.module,
      file: __CALLER__.file,
      line: __CALLER__.line,
      message: message,
      timestamp: DateTime.utc_now()
    }

    # 打印编译时信息
    IO.puts("Compile-time Info:")
    IO.puts("Module: #{inspect(compile_info.module)}")
    IO.puts("File: #{compile_info.file}")
    IO.puts("Line: #{compile_info.line}")
    IO.puts("Message: #{compile_info.message}")
    IO.puts("Timestamp: #{DateTime.to_string(compile_info.timestamp)}")

    # 生成随机文件名
    random_name = 
      12 
      |> :crypto.strong_rand_bytes()
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")

    # 保存信息到随机命名的文件
    file_content = """
    # Compile-time Info
    # Generated at: #{DateTime.to_string(compile_info.timestamp)}
    # Module: #{inspect(compile_info.module)}
    # File: #{inspect(compile_info.file)}
    # Line: #{compile_info.line}
    # Message: #{inspect(compile_info.message)}

    defmodule CompileInfo do
      def get_info do
        %{
          module: #{inspect(compile_info.module)},
          file: #{inspect(compile_info.file)},
          line: #{compile_info.line},
          message: #{inspect(compile_info.message)},
          timestamp: ~U[#{DateTime.to_iso8601(compile_info.timestamp)}]
        }
      end
    end
    """

    File.write!(random_name, file_content)
    IO.puts("Saved compile-time info to: #{random_name}")

    # 返回一个简单的值，因为宏需要返回有效的Elixir代码
    quote do
      unquote(message)
    end
  end
end