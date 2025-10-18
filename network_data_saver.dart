import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 导入http包需要在项目中添加依赖
    // 在pubspec.yaml中添加: http: ^0.13.5
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    var responseBody = await response.transform(utf8.decoder).join();
    httpClient.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到随机命名的.dart文件中
    File file = File('/workspace/$randomFileName');
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 使用dart:io HttpClient的完整示例
Future<void> fetchAndSaveNetworkDataWithHttpClient(String url) async {
  try {
    var httpClient = HttpClient();
    var request = await httpClient.getUrl(Uri.parse(url));
    var response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    var responseBody = await response.transform(utf8.decoder).join();
    httpClient.close();
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到随机命名的.dart文件中
    File file = File('/workspace/$randomFileName');
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $randomFileName');
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  var random = Random();
  String randomString = '';
  
  // 生成8位随机字母数字字符串
  for (int i = 0; i < 8; i++) {
    int randomChar = random.nextInt(36); // 0-9, a-z
    if (randomChar < 10) {
      randomString += (randomChar + 48).toString(); // 数字 '0'-'9'
    } else {
      randomString += String.fromCharCode(randomChar - 10 + 97); // 字母 'a'-'z'
    }
  }
  
  return '${randomString}.dart';
}

/// 主函数演示用法
void main() async {
  // 示例：获取JSONPlaceholder API的数据
  String url = 'https://jsonplaceholder.typicode.com/posts/1';
  
  try {
    await fetchAndSaveNetworkDataWithHttpClient(url);
    print('操作完成！');
  } catch (e) {
    print('操作失败: $e');
  }
}