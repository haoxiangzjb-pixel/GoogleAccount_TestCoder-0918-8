# Elixir 编译时信息记录宏

这个项目定义了一个Elixir宏，用于在编译时记录和保存信息到随机命名的.ex文件中。

## 宏定义

`MacroLogger.log_compile_info/1` 宏在编译时捕获以下信息：

- 消息内容（以AST形式）
- 文件路径
- 行号
- 模块名称
- 函数名称
- 时间戳
- 生成的随机文件名

## 使用方法

1. 引入 `MacroLogger` 模块
2. 在代码中使用 `log_compile_info/1` 宏

示例：
```elixir
defmodule TestModule do
  import MacroLogger

  def test_function do
    log_compile_info("This is a test message")
    :ok
  end
end
```

## 功能特点

- 在编译时捕获信息并打印到控制台
- 将信息保存到随机命名的.ex文件中
- 支持各种类型的消息（字符串、符号、表达式等）
- 使用加密安全的随机数生成器生成文件名

## 文件说明

- `macro_logger.ex` - 包含宏定义的文件
- `test_macro.exs` - 测试宏的示例文件
- 随机命名的.ex文件 - 保存编译时信息的文件

## 输出示例

当运行测试文件时，会看到类似以下的输出：

```
Compile-time Info:
=================
Message AST: "This is a test message from test_function"
File: /workspace/test_macro.exs
Line: 8
Module: TestModule
Function: test_function
Timestamp: 2025-10-18 16:53:40.444323Z
Output File: 3641fbc18c245b425670.ex
```

同时会生成一个包含相同信息的随机命名.ex文件。