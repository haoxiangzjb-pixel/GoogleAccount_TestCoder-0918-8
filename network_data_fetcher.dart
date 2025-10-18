import 'dart:io';
import 'dart:convert';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入http包来获取网络数据
    // 注意：在实际使用中，您需要在pubspec.yaml中添加 http: ^0.13.5 依赖
    print('Fetching data from: $url');
    
    // 模拟网络请求（在实际应用中替换为真实的HTTP请求）
    // 这里使用HttpClient进行演示
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    print('Data fetched successfully. Length: ${responseBody.length} characters');
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 确定保存目录
    String saveDirectory = directory ?? Directory.current.path;
    String fullPath = '$saveDirectory/$randomFileName';
    
    // 将数据写入文件
    File file = File(fullPath);
    await file.writeAsString(responseBody);
    
    print('Data saved to: $fullPath');
    return fullPath;
  } catch (e) {
    print('Error fetching or saving data: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  
  // 生成8位随机字符的文件名
  String randomString = List.generate(8, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${randomString}_data.dart';
}

/// 使用示例
Future<void> main() async {
  try {
    // 示例URL - 在实际使用中替换为您需要的URL
    String url = 'https://httpbin.org/json'; // 返回JSON数据的测试API
    
    String savedFilePath = await fetchAndSaveNetworkData(url);
    print('File saved at: $savedFilePath');
  } catch (e) {
    print('An error occurred: $e');
  }
}