# Elixir 编译时信息宏

这个项目定义了一个Elixir宏，用于在编译时打印系统信息并将这些信息保存到随机命名的.ex文件中。

## 功能

- 在编译时捕获并打印系统信息
- 信息包括：
  - 描述信息
  - 编译时间
  - 源文件路径和行号
  - 当前模块
  - 节点信息
  - Elixir版本
  - OTP版本
- 将信息保存到随机命名的.ex文件中

## 使用方法

1. 引入 `CompilerInfoMacro` 模块
2. 在任何模块中使用 `print_compile_info/1` 宏
3. 宏会在编译时执行并生成一个随机命名的.ex文件

## 示例

```elixir
defmodule MyApp do
  import CompilerInfoMacro
  
  # 使用宏来打印和保存编译时信息
  print_compile_info("MyApp module compilation")
  
  def hello do
    "Hello from MyApp!"
  end
end
```

这将在编译时生成一个类似 `compile_info_abc123def456.ex` 的文件，其中包含编译时捕获的所有信息。

## 实现细节

- 使用 `__CALLER__` 获取编译时上下文信息
- 使用 `:crypto.strong_rand_bytes/1` 生成随机后缀
- 生成的文件为有效的Elixir代码，可以被再次执行