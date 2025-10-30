defmodule PrintCompilationInfo do
  @moduledoc """
  提供一个宏用于在编译时打印信息并保存到文件中
  """

  defmacro print_compilation_info(message) do
    # 获取当前时间戳
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601()
    
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = "/workspace/#{random_name}.ex"
    
    # 编译时信息
    compilation_info = %{
      message: message,
      file: __CALLER__.file,
      line: __CALLER__.line,
      timestamp: timestamp,
      module: __CALLER__.module
    }
    
    # 将信息保存到文件
    File.write!(filename, 
      """
      # 编译时信息
      # 文件: #{compilation_info.file}
      # 行号: #{compilation_info.line}
      # 时间戳: #{compilation_info.timestamp}
      # 模块: #{compilation_info.module}
      # 消息: #{compilation_info.message}
      """
    )
    
    quote do
      IO.puts("编译时信息已保存到文件: #{unquote(filename)}")
      IO.puts("消息: #{unquote(message)}")
      IO.puts("时间戳: #{unquote(timestamp)}")
      IO.puts("当前模块: #{inspect(__MODULE__)}")
    end
  end
  
  defmacro print_compilation_info(message, options) do
    timestamp = DateTime.utc_now() |> DateTime.to_iso8601()
    
    # 生成随机文件名
    random_name = :crypto.strong_rand_bytes(10) |> Base.encode16(case: :lower)
    filename = "/workspace/#{random_name}.ex"
    
    # 编译时信息
    compilation_info = %{
      message: message,
      file: __CALLER__.file,
      line: __CALLER__.line,
      timestamp: timestamp,
      module: __CALLER__.module,
      options: options
    }
    
    # 将信息保存到文件
    info_content = """
    # 编译时信息
    # 文件: #{compilation_info.file}
    # 行号: #{compilation_info.line}
    # 时间戳: #{compilation_info.timestamp}
    # 模块: #{compilation_info.module}
    # 消息: #{compilation_info.message}
    # 选项: #{inspect(compilation_info.options)}
    """
    
    File.write!(filename, info_content)
    
    quote do
      IO.puts("编译时信息已保存到文件: #{unquote(filename)}")
      IO.puts("消息: #{unquote(message)}")
      IO.puts("时间戳: #{unquote(timestamp)}")
      IO.puts("当前模块: #{inspect(__MODULE__)}")
      IO.puts("选项: #{inspect(unquote(Macro.escape(options)))}")
    end
  end
end

defmodule ExampleModule do
  require PrintCompilationInfo

  # 使用宏打印编译时信息
  PrintCompilationInfo.print_compilation_info("这是第一个编译时信息")

  # 使用带选项的宏
  PrintCompilationInfo.print_compilation_info("这是带选项的编译时信息", [type: :debug, priority: :high])

  def example_function do
    IO.puts("这是一个示例函数")
  end
end

# 编译模块以触发宏执行
ExampleModule.example_function()