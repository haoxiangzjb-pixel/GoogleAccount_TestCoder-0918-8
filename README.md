# 网络数据获取与保存程序

这个Dart程序包含一个异步函数，用于获取网络数据并将其保存到随机命名的.dart文件中。

## 功能说明

- `fetchAndSaveNetworkData(String url)`：异步函数，获取指定URL的数据并保存到随机命名的.dart文件
- `_generateRandomFileName()`：生成随机文件名，格式为时间戳_随机字符串.dart
- 包含错误处理机制

## 使用方法

1. 确保已安装Dart SDK
2. 在项目根目录运行 `dart pub get` 安装依赖
3. 运行程序：`dart network_data_saver.dart`

## 依赖

- `http: ^0.13.5` - 用于发起HTTP请求

## 文件说明

- `network_data_saver.dart` - 主程序文件
- `pubspec.yaml` - 项目配置文件

## 示例输出

程序会输出类似以下内容：
```
数据已保存到文件: 1678886452345_abc123def4.dart
成功保存数据到: 1678886452345_abc123def4.dart
```

生成的.dart文件将包含从网络获取的数据内容。