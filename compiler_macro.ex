defmodule CompilerMacro do
  @moduledoc """
  定义一个宏用于在编译时打印信息并保存到随机命名的.ex文件中
  """

  defmacro print_and_save_compile_info(module_name, message) do
    # 获取编译时信息
    compile_info = %{
      module: module_name,
      message: message,
      timestamp: DateTime.utc_now(),
      file: __CALLER__.file,
      line: __CALLER__.line
    }

    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16() |> String.downcase()
    filename = "/workspace/#{random_name}.ex"

    # 将信息格式化为字符串
    info_string = 
      "Compile Time Info:\n" <>
      "Module: #{inspect(compile_info.module)}\n" <>
      "Message: #{inspect(compile_info.message)}\n" <<
      "Timestamp: #{inspect(compile_info.timestamp)}\n" <>
      "File: #{compile_info.file}\n" <>
      "Line: #{compile_info.line}\n"

    # 写入文件
    File.write!(filename, info_string)

    # 在编译时打印信息
    IO.puts("Compile-time info saved to: #{filename}")
    IO.puts(info_string)

    quote do
      unquote(module_name)
    end
  end

  # 一个辅助宏，用于更简单地调用
  defmacro log_compilation(message) do
    quote do
      require unquote(__MODULE__)
      unquote(__MODULE__).print_and_save_compile_info(__MODULE__, unquote(message))
    end
  end
end

# 示例使用
defmodule TestModule do
  require CompilerMacro

  CompilerMacro.log_compilation("This is a test compilation message")

  def hello do
    "Hello from TestModule"
  end
end