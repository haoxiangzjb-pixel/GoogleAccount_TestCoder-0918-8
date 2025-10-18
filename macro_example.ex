defmodule CompileTimeInfo do
  defmacro print_compile_info do
    # 获取当前模块和函数信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line

    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_string()

    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(8) |> Base.encode16() |> String.downcase()
    filename = "/workspace/#{random_name}.ex"

    # 编译时信息
    info = %{
      module: module,
      file: file,
      line: line,
      timestamp: timestamp,
      random_filename: filename
    }

    # 打印信息到控制台
    IO.puts("Compile-time info:")
    IO.puts("Module: #{inspect(module)}")
    IO.puts("File: #{file}")
    IO.puts("Line: #{line}")
    IO.puts("Timestamp: #{timestamp}")
    IO.puts("Generated random filename: #{filename}")

    # 将信息写入随机命名的.ex文件
    content = """
    # Compile-time information generated at: #{timestamp}
    # From module: #{inspect(module)}
    # From file: #{file}
    # At line: #{line}

    defmodule GeneratedInfo.#{Macro.camelize(random_name)} do
      def compile_info do
        %{
          module: #{inspect(module)},
          file: #{inspect(file)},
          line: #{line},
          timestamp: #{inspect(timestamp)},
          generated_file: #{inspect(filename)}
        }
      end
    end
    """

    File.write!(filename, content)
    IO.puts("Information saved to #{filename}")

    # 返回一个简单的表达式，因为宏必须返回有效的Elixir AST
    quote do
      unquote(Macro.escape(info))
    end
  end
end

# 使用宏的示例
defmodule TestModule do
  require CompileTimeInfo

  def test_function do
    info = CompileTimeInfo.print_compile_info()
    info
  end
end