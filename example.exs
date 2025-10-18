# 引入宏定义
defmodule Example do
  require CompileTimeLogger

  # 使用宏记录编译时信息
  CompileTimeLogger.log_compile_time_info("Hello from compile time!")
  
  def main do
    IO.puts("Runtime execution")
  end
end

# 另一个使用示例
defmodule AnotherExample do
  require CompileTimeLogger

  CompileTimeLogger.log_compile_time_info("Another compile time message")
  
  def test do
    IO.puts("Another runtime execution")
  end
end