# Elixir宏定义：打印编译时信息并保存到随机命名的.ex文件中
defmodule CompilerInfoMacro do
  @moduledoc """
  模块包含一个宏用于在编译时打印信息并将其保存到随机命名的.ex文件中
  """

  defmacro print_compile_time_info do
    # 获取当前时间戳作为文件名的一部分
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(10000)
    filename = "compile_info_#{timestamp}_#{random_suffix}.ex"

    # 编译时信息
    compile_info = %{
      module: __CALLER__.module,
      file: __CALLER__.file,
      line: __CALLER__.line,
      timestamp: timestamp,
      random_suffix: random_suffix,
      node: Node.self(),
      node_info: Node.info()
    }

    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.inspect(compile_info)

    # 将信息保存到随机命名的文件中
    file_content = """
    # 编译时生成的信息文件
    # 生成时间: #{DateTime.utc_now() |> DateTime.to_string()}
    
    compile_info = #{inspect(compile_info)}
    """
    
    File.write(filename, file_content)
    IO.puts("编译信息已保存到文件: #{filename}")

    # 返回一个简单的值，这样宏可以在代码中使用
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
  
  # 辅助函数：生成带时间戳的随机文件名
  def generate_random_filename(extension \\ ".ex") do
    timestamp = System.system_time(:second)
    random_suffix = :rand.uniform(100000)
    "compile_info_#{timestamp}_#{random_suffix}#{extension}"
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfoMacro

  # 使用宏
  IO.puts("开始编译 TestModule...")
  compile_info = CompilerInfoMacro.print_compile_time_info()
  IO.puts("TestModule 编译完成")
  
  def test_function do
    IO.puts("在运行时调用 test_function")
    # 可以访问编译时捕获的信息
    unquote(Macro.escape(%{
      module: __MODULE__,
      function: "test_function",
      file: __ENV__.file,
      line: __ENV__.line
    }))
  end

  def get_compile_info do
    compile_info
  end
end

# 另一个使用示例
defmodule AnotherTestModule do
  require CompilerInfoMacro
  
  # 使用宏
  compile_info = CompilerInfoMacro.print_compile_time_info()
  
  def hello do
    "Hello from AnotherTestModule!"
  end
end

# 演示宏的使用
IO.puts("\n--- 演示宏的使用 ---")
test_module_info = TestModule.get_compile_info()
IO.inspect(test_module_info)

# 列出当前目录中的所有随机生成的文件
random_files = Path.wildcard("compile_info_*.ex")
IO.puts("\n生成的文件列表:")
Enum.each(random_files, fn file ->
  IO.puts("- #{file}")
end)