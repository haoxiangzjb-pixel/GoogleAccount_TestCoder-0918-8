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

# 示例：使用宏
defmodule DemoModule do
  require PrintCompilationInfo

  # 基本用法
  PrintCompilationInfo.print_compilation_info("编译时的基本信息")

  # 带选项的用法
  PrintCompilationInfo.print_compilation_info("编译时的详细信息", [
    type: :debug, 
    priority: :high, 
    author: "Developer", 
    version: "1.0.0"
  ])

  # 在函数内部使用（注意：宏在编译时执行，不是运行时）
  PrintCompilationInfo.print_compilation_info("来自函数定义前的宏调用")

  def demo_function do
    IO.puts("这是一个演示函数")
  end
end

IO.puts("\n=== 执行演示函数 ===")
DemoModule.demo_function()
IO.puts("=== 演示完成 ===")