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