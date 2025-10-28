import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：从网络获取数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url, {String? directory}) async {
  try {
    // 使用http包获取数据
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    String data = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String savePath = directory != null 
        ? '$directory/$randomFileName' 
        : './$randomFileName';
    
    // 将数据写入文件
    File file = File(savePath);
    await file.writeAsString(data);
    
    print('数据已成功保存到: $savePath');
    return savePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)])
      .join();
  
  return '${randomString}.dart';
}

/// 使用http包的替代实现（需要添加http依赖）
/// 为了演示，这里提供一个使用HttpClient的完整示例
Future<String> fetchAndSaveDataWithHttpClient(String url, {String? directory}) async {
  try {
    var client = HttpClient();
    var request = await client.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    // 读取响应数据
    var dataBytes = await response.fold<List<int>>(<int>[], (dynamic previous, element) => previous..addAll(element));
    String data = String.fromCharCodes(dataBytes);
    client.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String savePath = directory != null 
        ? '$directory/$randomFileName' 
        : './$randomFileName';
    
    // 将数据写入文件
    File file = File(savePath);
    await file.writeAsString(data);
    
    print('数据已成功保存到: $savePath');
    return savePath;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

void main() async {
  // 示例用法
  try {
    // 获取网络数据并保存
    String savedFilePath = await fetchAndSaveData(
      'https://httpbin.org/json', // 示例API
      directory: '/workspace/dart_async_project', // 指定保存目录
    );
    
    print('文件保存成功: $savedFilePath');
    
    // 也可以使用示例URL获取其他类型的数据
    // String savedFilePath2 = await fetchAndSaveData(
    //   'https://jsonplaceholder.typicode.com/posts/1',
    //   directory: './output',
    // );
    
  } catch (e) {
    print('主函数执行出错: $e');
  }
}

// 额外的工具函数：批量获取多个URL的数据
Future<List<String>> fetchMultipleAndSaveData(List<String> urls, {String? directory}) async {
  List<Future<String>> futures = urls.map((url) => 
    fetchAndSaveData(url, directory: directory)
  ).toList();
  
  List<String> results = await Future.wait(futures);
  return results;
}