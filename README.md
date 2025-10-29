# Dart 网络数据获取器

这个Dart程序演示了如何使用异步函数从网络获取数据并将其保存到随机命名的.dart文件中。

## 功能特点

- 使用`http`包进行异步网络请求
- 实现了`fetchAndSaveData()`异步函数
- 生成随机文件名以避免冲突
- 包含错误处理机制
- 自动添加User-Agent请求头以避免被某些API拒绝

## 文件说明

- `network_data_fetcher.dart` - 主程序文件
- `pubspec.yaml` - 项目依赖配置文件
- `RnWWZninyY.dart` - 示例输出文件（随机命名）

## 代码结构

- `fetchAndSaveData(String url)` - 异步函数，获取网络数据并保存到随机命名的.dart文件
- `_generateRandomFileName()` - 生成随机文件名的辅助函数
- `main()` - 程序入口点，演示如何使用异步函数

## 使用方法

1. 安装Dart SDK
2. 运行 `dart pub get` 安装依赖
3. 运行 `dart network_data_fetcher.dart` 执行程序

程序将从指定URL获取数据，生成一个随机命名的.dart文件，并将数据保存到该文件中。