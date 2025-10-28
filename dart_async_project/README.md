# Dart 异步网络数据获取项目

这个项目演示了如何使用Dart异步函数获取网络数据并将其保存到随机命名的.dart文件中。

## 项目结构

- `main.dart`: 包含异步网络请求和文件保存的主要代码
- `pubspec.yaml`: 项目依赖配置文件

## 功能特点

1. 使用`http`包进行异步网络请求
2. 生成随机命名的.dart文件
3. 将获取的数据保存到文件中
4. 支持指定保存目录
5. 包含错误处理机制
6. 提供批量获取多个URL的函数

## 使用方法

### 安装Dart SDK

在运行此项目之前，您需要安装Dart SDK。您可以从 [Dart官网](https://dart.dev/get-dart) 下载并安装。

### 安装依赖

```bash
cd dart_async_project
dart pub get
```

### 运行项目

```bash
dart run
```

## 代码说明

### 主要函数

- `fetchAndSaveData(String url, {String? directory})`: 异步获取网络数据并保存到随机命名的.dart文件中
- `_generateRandomFileName()`: 生成随机的.dart文件名
- `fetchMultipleAndSaveData(List<String> urls, {String? directory})`: 批量获取多个URL的数据并保存

### 示例用法

```dart
void main() async {
  try {
    // 获取网络数据并保存
    String savedFilePath = await fetchAndSaveData(
      'https://httpbin.org/json', // 示例API
      directory: './output', // 指定保存目录
    );
    
    print('文件保存成功: $savedFilePath');
  } catch (e) {
    print('主函数执行出错: $e');
  }
}
```

## 注意事项

- 需要网络连接来获取远程数据
- 请确保指定的保存目录存在且有写入权限
- 随机文件名由字母和数字组成，长度为10个字符