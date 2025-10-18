# Elixir宏示例：打印编译时信息并保存到随机命名的.ex文件中

defmodule CompileTimeInfo do
  @doc """
  定义一个宏，用于在编译时收集信息并将其保存到随机命名的.ex文件中
  """
  defmacro print_compile_info do
    # 获取当前模块和函数信息
    module = __CALLER__.module
    file = __CALLER__.file
    line = __CALLER__.line

    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_string()

    # 生成随机文件名（使用8字节随机数据生成十六进制字符串）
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
    # From file: #{inspect(file)}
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
    IO.puts("\n--- Calling macro from TestModule.test_function ---")
    info = CompileTimeInfo.print_compile_info()
    IO.puts("Macro returned info: #{inspect(info)}")
    info
  end
end

defmodule AnotherModule do
  require CompileTimeInfo

  def another_function do
    IO.puts("\n--- Calling macro from AnotherModule.another_function ---")
    info = CompileTimeInfo.print_compile_info()
    IO.puts("Macro returned info: #{inspect(info)}")
    info
  end
end

# 调用函数以触发宏的执行
IO.puts("=== Testing the macro ===")
TestModule.test_function()
AnotherModule.another_function()

# 列出所有新生成的随机命名.ex文件
generated_files = System.cmd("ls", ["-la", "/workspace/*.ex"])
|> elem(0)
|> String.split("\n")
|> Enum.filter(&(&1 =~ ~r/[a-f0-9]{16}\.ex/))
|> Enum.map(&(String.split(&1, " ") |> List.last() |> String.trim()))

IO.puts("\n=== Generated random-named files ===")
Enum.each(generated_files, fn file ->
  IO.puts("- #{file}")
end)

IO.puts("\n=== Demo completed ===")