import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveData(String url) async {
  try {
    print('正在从 $url 获取数据...');
    
    // 创建带用户代理的请求头
    Map<String, String> headers = {
      'User-Agent': 'Dart Network Data Fetcher 1.0'
    };
    
    // 发送HTTP GET请求
    final response = await http.get(Uri.parse(url), headers: headers);
    
    if (response.statusCode == 200) {
      // 生成随机文件名
      String randomFileName = _generateRandomFileName();
      String filePath = '/workspace/$randomFileName.dart';
      
      // 将数据写入文件
      await File(filePath).writeAsString(response.body);
      
      print('数据已成功保存到: $filePath');
      return filePath;
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
  } catch (e) {
    print('获取数据时发生错误: $e');
    rethrow;
  }
}

/// 生成随机文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  Random random = Random();
  String randomString = '';
  
  // 生成10位随机字符
  for (int i = 0; i < 10; i++) {
    randomString += chars[random.nextInt(chars.length)];
  }
  
  return randomString;
}

/// 主函数示例
void main() async {
  // 示例URL - 使用一个公开的API获取一些示例数据
  String exampleUrl = 'https://httpbin.org/json';
  
  try {
    String savedFilePath = await fetchAndSaveData(exampleUrl);
    print('文件保存成功: $savedFilePath');
    
    // 读取并显示保存的文件内容（验证）
    String fileContent = await File(savedFilePath).readAsString();
    print('\n保存的文件内容:');
    print(fileContent);
  } catch (e) {
    print('程序执行失败: $e');
  }
}