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
      random_suffix: random_suffix
    }

    # 打印编译时信息
    IO.puts("编译时信息:")
    IO.inspect(compile_info)

    # 将信息保存到随机命名的文件中
    File.write(filename, inspect(compile_info))
    IO.puts("编译信息已保存到文件: #{filename}")

    # 返回一个简单的值，这样宏可以在代码中使用
    quote do
      unquote(Macro.escape(compile_info))
    end
  end
end

# 使用示例
defmodule TestModule do
  require CompilerInfoMacro

  # 使用宏
  compile_info = CompilerInfoMacro.print_compile_time_info()

  def get_compile_info do
    unquote(Macro.escape(%{
      module: __MODULE__,
      file: __ENV__.file,
      line: __ENV__.line
    }))
  end
end