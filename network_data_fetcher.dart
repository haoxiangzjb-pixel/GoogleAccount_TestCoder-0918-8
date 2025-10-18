import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 获取网络数据并保存到随机命名的.dart文件中的异步函数
Future<void> fetchAndSaveNetworkData(String url, {String? directory}) async {
  try {
    // 导入http包（需要在pubspec.yaml中添加依赖）
    print('正在从 $url 获取数据...');
    
    // 使用HttpClient获取网络数据
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    print('数据获取成功，长度: ${responseBody.length} 字符');
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(1000000)}.dart';
    final targetDirectory = directory ?? Directory.current.path;
    final filePath = '$targetDirectory/$randomFileName';
    
    // 将数据保存到.dart文件中
    final file = File(filePath);
    await file.writeAsString(responseBody);
    
    print('数据已保存到: $filePath');
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 使用http包的版本（需要添加http依赖）
/// 要使用此版本，需要在pubspec.yaml中添加: http: ^0.13.5
Future<void> fetchAndSaveNetworkDataWithHttp(String url, {String? directory}) async {
  try {
    // 导入http包（需要先添加依赖）
    // import 'package:http/http.dart' as http;
    
    // 注意：由于我们无法在此环境中动态导入包，这里提供代码示例
    // 实际使用时，需要取消注释下面的代码并确保已添加http依赖
    
    /*
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      final random = Random();
      final randomFileName = 'data_${random.nextInt(1000000)}.dart';
      final targetDirectory = directory ?? Directory.current.path;
      final filePath = '$targetDirectory/$randomFileName';
      
      final file = File(filePath);
      await file.writeAsString(response.body);
      
      print('数据已保存到: $filePath');
    } else {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    */
    
    print('要使用http包版本，请先运行: dart pub get');
    print('然后取消注释代码中的http相关部分');
  } catch (e) {
    print('错误: $e');
    rethrow;
  }
}

/// 示例用法
void main() async {
  // 示例：获取JSONPlaceholder的用户数据
  const url = 'https://jsonplaceholder.typicode.com/users';
  
  print('使用HttpClient获取网络数据并保存到随机命名的.dart文件:');
  try {
    await fetchAndSaveNetworkData(url);
  } catch (e) {
    print('执行失败: $e');
  }
  
  print('\n如需使用http包版本，请:');
  print('1. 运行: dart pub get');
  print('2. 取消注释http相关代码');
  print('3. 调用fetchAndSaveNetworkDataWithHttp函数');
}