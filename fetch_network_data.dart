import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
/// 
/// 这个函数演示了Dart中异步网络请求和文件操作的使用
Future<String> fetchAndSaveNetworkData(String url) async {
  HttpClient client = HttpClient();
  
  try {
    print('正在获取网络数据: $url');
    
    // 发起网络请求
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    // 检查响应状态
    if (response.statusCode != 200) {
      throw HttpException('HTTP请求失败，状态码: ${response.statusCode}');
    }
    
    // 读取响应数据
    final responseBody = await response.transform(utf8.decoder).join();
    
    // 生成随机文件名
    final randomFileName = _generateRandomFileName();
    
    // 将数据写入文件
    final file = File(randomFileName);
    await file.writeAsString(responseBody);
    
    print('数据已成功保存到: $randomFileName (大小: ${responseBody.length} 字符)');
    
    return randomFileName;
  } on SocketException {
    print('网络连接错误，请检查网络连接和URL');
    rethrow;
  } on HttpException {
    print('HTTP请求错误');
    rethrow;
  } catch (e) {
    print('获取网络数据时出错: $e');
    rethrow;
  } finally {
    // 确保关闭HTTP客户端
    client.close();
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
    // 示例1：获取GET请求数据
    String fileName1 = await fetchAndSaveNetworkData('https://httpbin.org/get?example=1');
    print('示例1 - 成功获取数据并保存到文件: $fileName1\n');
    
    // 示例2：获取JSON数据
    String fileName2 = await fetchAndSaveNetworkData('https://httpbin.org/json');
    print('示例2 - 成功获取数据并保存到文件: $fileName2\n');
    
    // 示例3：获取用户代理信息
    String fileName3 = await fetchAndSaveNetworkData('https://httpbin.org/user-agent');
    print('示例3 - 成功获取数据并保存到文件: $fileName3');
    
  } catch (e) {
    print('程序执行失败: $e');
  }
}