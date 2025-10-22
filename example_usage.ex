# 引入宏定义
defmodule Example do
  require CompilerMacro

  # 使用宏打印编译时信息并保存到随机文件
  def test_function do
    CompilerMacro.print_and_save_compile_info("This is a test message from Example module")
    :ok
  end

  def another_function do
    CompilerMacro.print_and_save_compile_info("Another message from Example module")
    :done
  end
end