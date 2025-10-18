# Dart网络数据获取器

这个项目包含一个Dart异步函数，用于获取网络数据并保存到随机命名的.dart文件中。

## 文件说明

- `network_data_fetcher.dart` - 主要的Dart源代码文件，包含异步网络请求和文件保存功能
- `pubspec.yaml` - Dart项目的依赖配置文件

## 功能特性

1. 异步获取网络数据
2. 随机生成.dart文件名以避免冲突
3. 错误处理机制
4. 支持自定义保存目录

## 使用方法

### 1. 安装Dart SDK

确保您的系统已安装Dart SDK。可以从 [dart.dev](https://dart.dev/get-dart) 下载安装。

### 2. 获取依赖

如果要使用http包版本，请运行：

```bash
dart pub get
```

### 3. 运行程序

```bash
dart network_data_fetcher.dart
```

## 代码说明

### 主要函数

`fetchAndSaveNetworkData(String url, {String? directory})` - 使用Dart内置HttpClient获取网络数据并保存

`fetchAndSaveNetworkDataWithHttp(String url, {String? directory})` - 使用http包获取网络数据（需要额外依赖）

### 随机文件名生成

程序使用`Random`类生成随机数字，创建格式为`data_[随机数].dart`的文件名。

## 注意事项

- 确保有网络连接
- 确保目标目录有写入权限
- 如果使用http包版本，需要先运行`dart pub get`安装依赖