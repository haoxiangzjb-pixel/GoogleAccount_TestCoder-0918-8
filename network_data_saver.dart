import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 使用http包发起GET请求
    http.Response response = await http.get(Uri.parse(url));
    
    // 检查响应状态
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    String responseBody = response.body;
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据保存到.dart文件
    File file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('获取或保存数据时出错: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  String chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = List.generate(10, (index) => chars[random.nextInt(chars.length)]).join();
  
  return '${DateTime.now().millisecondsSinceEpoch}_$randomString.dart';
}

/// 使用示例
void main() async {
  try {
    // 示例URL - 这里使用一个JSON API作为示例
    String url = 'https://jsonplaceholder.typicode.com/posts/1';
    String savedFileName = await fetchAndSaveNetworkData(url);
    print('成功保存数据到: $savedFileName');
  } catch (e) {
    print('执行失败: $e');
  }
}