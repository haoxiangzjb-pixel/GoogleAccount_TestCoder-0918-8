# Elixir宏：编译时信息收集器

这个项目演示了一个Elixir宏，它在编译时收集信息并将其保存到随机命名的.ex文件中。

## 项目结构

- `macro_example.ex` - 基本的宏定义和使用示例
- `elixir_macro_demo.exs` - 更完整的演示脚本
- 随机命名的.ex文件 - 由宏生成的文件（例如：`e489eec4ba5b242c.ex`）

## 宏的功能

`CompileTimeInfo.print_compile_info/0` 宏具有以下功能：

1. 收集编译时信息：
   - 当前模块名称
   - 当前文件路径
   - 当前行号
   - 时间戳

2. 生成随机文件名：
   - 使用 `:crypto.strong_rand_bytes(8)` 生成8字节随机数据
   - 将其编码为十六进制字符串
   - 创建唯一的文件名

3. 将收集的信息保存到随机命名的.ex文件中

4. 在控制台打印编译时信息

## 使用方法

```elixir
defmodule MyModule do
  require CompileTimeInfo

  def my_function do
    # 这将在编译时执行，并生成一个随机命名的.ex文件
    CompileTimeInfo.print_compile_info()
  end
end
```

## Elixir宏的特点

Elixir宏在编译时执行，允许：

- 在代码编译期间生成代码
- 访问编译时上下文信息（通过 `__CALLER__`）
- 生成文件或执行其他编译时操作
- 返回有效的Elixir AST（抽象语法树）

## 编译时 vs 运行时

- 宏代码在编译时执行，这意味着 `print_compile_info` 的主体在编译时运行
- 生成的文件在编译期间创建，而不是在运行时
- 宏返回的AST成为调用点的一部分，并在运行时执行

这个示例展示了Elixir元编程的强大功能，允许在编译时进行代码生成和信息收集。