defmodule CompileTimeLogger do
  @moduledoc """
  提供一个宏用于在编译时打印信息并将其保存到随机命名的.ex文件中
  """

  defmacro log_compile_time_info(message) do
    # 生成随机文件名
    random_filename = 
      :crypto.strong_rand_bytes(16) 
      |> Base.encode16(case: :lower)
      |> Kernel.<>(".ex")
    
    # 编译时打印信息
    IO.puts("Compile-time message: #{inspect(message)}")
    
    # 准备要保存的内容
    content = ~s"""
    # 编译时日志文件
    # 生成时间: #{DateTime.utc_now() |> DateTime.to_string()}
    
    Message: #{inspect(message)}
    File: #{__CALLER__.file}
    Line: #{__CALLER__.line}
    Module: #{inspect(__CALLER__.module)}
    """
    
    # 保存到随机命名的文件
    File.write(random_filename, content)
    IO.puts("Saved compile-time info to: #{random_filename}")
    
    # 返回宏的结果（通常是一个简单的值）
    quote do
      unquote(message)
    end
  end
end