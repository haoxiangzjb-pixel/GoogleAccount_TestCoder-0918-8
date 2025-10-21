# 引入宏定义
defmodule Example do
  require CompileInfoMacro

  def test_function do
    # 使用宏打印编译时信息
    CompileInfoMacro.print_compile_info()
    IO.puts("这是示例函数")
  end

  def another_function do
    # 再次使用宏，将生成另一个随机命名的文件
    CompileInfoMacro.print_compile_info()
    IO.puts("这是另一个示例函数")
  end
end