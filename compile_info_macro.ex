defmodule CompileInfoMacro do
  @moduledoc """
  定义一个宏来打印编译时信息并保存到随机命名的.ex文件中
  """

  defmacro print_compile_info do
    # 获取编译时信息
    file = __CALLER__.file
    module = __CALLER__.module
    function = __CALLER__.function
    line = __CALLER__.line

    # 生成随机文件名
    random_name = generate_random_filename()
    
    # 收集编译时信息
    compile_info = %{
      file: file,
      module: module,
      function: function,
      line: line,
      timestamp: unquote(DateTime.utc_now() |> DateTime.to_string())
    }

    # 将信息保存到随机命名的文件中
    save_compile_info_to_file(compile_info, random_name)

    # 在编译时打印信息
    quote do
      IO.puts("编译时信息: #{inspect(unquote(Macro.escape(compile_info)))}")
      IO.puts("信息已保存到文件: #{unquote(random_name)}")
    end
  end

  defp generate_random_filename do
    # 生成随机文件名
    random_string = 
      12 
      |> :crypto.strong_rand_bytes()
      |> Base.encode16()
      |> String.downcase()
    
    "compile_info_#{random_string}.ex"
  end

  defp save_compile_info_to_file(compile_info, filename) do
    # 将编译信息保存到文件
    content = """
    # 编译时信息
    # 文件: #{compile_info.file}
    # 模块: #{inspect(compile_info.module)}
    # 函数: #{inspect(compile_info.function)}
    # 行号: #{compile_info.line}
    # 时间戳: #{compile_info.timestamp}

    # 编译信息映射
    #{inspect(compile_info)}
    """
    
    File.write(filename, content)
    IO.puts("编译时信息已保存到: #{filename}")
  end
end