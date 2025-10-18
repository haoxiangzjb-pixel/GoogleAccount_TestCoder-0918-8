# CompileTimeDemo

**CompileTimeLogger** 是一个Elixir宏，用于在编译时打印信息并将其保存到随机命名的.ex文件中。

## 功能

- 在编译时打印指定的消息
- 将编译时信息保存到随机命名的.ex文件中
- 记录以下信息：
  - 消息内容
  - 文件路径
  - 行号
  - 模块名
  - 生成时间

## 使用方法

```elixir
defmodule Example do
  require CompileTimeLogger

  CompileTimeLogger.log_compile_time_info("Hello from compile time!")

  def main do
    IO.puts("Runtime execution")
  end
end
```

## 示例输出

当编译包含此宏的代码时，将在控制台中看到类似以下的输出：

```
Compile-time message: "Hello from compile time!"
Saved compile-time info to: 252c0b3620a4f4f4c648abf8c6820c1a.ex
```

同时，将在项目目录中创建一个随机命名的.ex文件，内容如下：

```elixir
# 编译时日志文件
# 生成时间: 2025-10-18 20:09:30.578654Z

Message: "Hello from compile time!"
File: /path/to/your/file.ex
Line: 12
Module: Example
```

## 依赖

此宏使用了Erlang的`:crypto`应用来生成安全的随机数，因此需要在`mix.exs`中添加`:crypto`到`extra_applications`中：

```elixir
def application do
  [
    extra_applications: [:logger, :crypto]
  ]
end
```

## 安装

这个宏包含在当前项目中，只需在您的模块中使用 `require CompileTimeLogger` 即可使用。

## Installation

If [available in Hex](https://hex.pm/docs/publish), the package can be installed
by adding `compile_time_demo` to your list of dependencies in `mix.exs`:

```elixir
def deps do
  [
    {:compile_time_demo, "~> 0.1.0"}
  ]
end
```

Documentation can be generated with [ExDoc](https://github.com/elixir-lang/ex_doc)
and published on [HexDocs](https://hexdocs.pm). Once published, the docs can
be found at <https://hexdocs.pm/compile_time_demo>.

