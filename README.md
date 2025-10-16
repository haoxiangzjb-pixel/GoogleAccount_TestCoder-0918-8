# Dart 网络数据获取器

这个Dart程序包含一个异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 功能

- 异步获取网络数据
- 生成随机文件名
- 将数据保存到.dart文件中
- 错误处理机制

## 文件说明

- `network_data_fetcher.dart`: 主程序文件，包含异步获取网络数据的函数
- `pubspec.yaml`: 项目依赖配置文件

## 安装和使用

1. 确保已安装Dart SDK
2. 在项目目录下运行以下命令获取依赖：
   ```bash
   dart pub get
   ```
3. 运行程序：
   ```bash
   dart network_data_fetcher.dart
   ```

## 代码说明

`fetchAndSaveNetworkData` 函数接收一个URL参数，异步获取该URL的数据，并将其保存到一个随机命名的.dart文件中。函数会返回保存文件的路径。

随机文件名生成器使用字母和数字的组合创建10个字符长度的随机名称。

## 示例

程序包含一个示例，演示如何获取JSONPlaceholder API的数据并保存到文件中。

## 依赖

- `http`: 用于网络请求（虽然当前实现使用了Dart内置的HttpClient，但pubspec.yaml中也包含了此依赖以备扩展使用）