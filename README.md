# Elixir编译时信息宏

## 概述
本项目定义了一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 代码说明

### 宏定义
`CompilerMacro` 模块定义了两个宏：

1. `print_and_save_compile_info/2` - 主宏，接收模块名和消息，生成编译时信息
2. `log_compilation/1` - 辅助宏，简化调用过程

### 功能
- 在编译时获取当前模块信息
- 生成包含时间戳、模块名、消息、文件和行号的信息
- 创建随机命名的.ex文件保存这些信息
- 在编译时打印信息到控制台

## 代码

```elixir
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
      "Message: #{inspect(compile_info.message)}\n" <>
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
```

## 使用方法

1. 安装Elixir (如果尚未安装)
2. 将代码保存为 `.ex` 文件
3. 编译文件：`elixir filename.ex`
4. 编译时会生成一个随机命名的.ex文件，其中包含编译时信息

## 生成的文件

宏会创建一个随机命名的文件（如 `a1b2c3d4e5.ex`），其中包含以下信息：
- 模块名
- 自定义消息
- 时间戳
- 源文件路径
- 行号

## 注意事项

- 需要先安装Elixir才能运行此代码
- 随机文件名使用 `:crypto.strong_rand_bytes/1` 生成，确保唯一性
- 所有操作在编译时完成