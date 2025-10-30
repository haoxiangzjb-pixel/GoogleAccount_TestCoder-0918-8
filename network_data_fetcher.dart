import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchAndSaveNetworkData(String url) async {
  try {
    // 创建HTTP客户端
    final client = HttpClient();
    
    // 发起网络请求
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    final randomFileName = _generateRandomFileName();
    
    // 将数据写入文件
    final file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $randomFileName');
    
    // 关闭HTTP客户端
    client.close();
    
    return randomFileName;
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  }
}

/// 生成随机.dart文件名
String _generateRandomFileName() {
  const chars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
  final random = Random();
  final buffer = StringBuffer();
  
  // 生成8个随机字符的文件名
  for (int i = 0; i < 8; i++) {
    buffer.write(chars[random.nextInt(chars.length)]);
  }
  
  return '${buffer.toString()}.dart';
}

/// 使用示例
void main() async {
  try {
    // 示例：获取一个简单的文本数据
    final fileName = await fetchAndSaveNetworkData('https://httpbin.org/get?test=data');
    print('成功获取数据并保存到文件: $fileName');
  } catch (e) {
    print('执行失败: $e');
  }
}