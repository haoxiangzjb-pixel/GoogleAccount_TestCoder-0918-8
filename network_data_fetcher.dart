import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave() async {
  try {
    // 模拟网络请求 - 这里使用一个公开的API作为示例
    // 在实际应用中，你可以替换为任何你需要的URL
    final url = 'https://jsonplaceholder.typicode.com/posts/1';
    
    // 使用HttpClient进行网络请求
    final client = HttpClient();
    final request = await client.getUrl(Uri.parse(url));
    final response = await request.close();
    
    if (response.statusCode != 200) {
      throw Exception('请求失败，状态码: ${response.statusCode}');
    }
    
    final responseBody = await response.transform(utf8.decoder).join();
    client.close();
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'data_${random.nextInt(100000)}.dart';
    final filePath = '/workspace/$randomFileName';
    
    // 创建.dart文件并写入数据
    final file = File(filePath);
    await file.writeAsString(
      '// 网络数据获取结果\n'
      '// 获取时间: ${DateTime.now()}\n\n'
      'const networkData = r\'\'\'\n'
      '$responseBody\n'
      '\'\'\';\n',
    );
    
    print('数据已保存到文件: $filePath');
    return filePath;
  } catch (e) {
    print('获取网络数据时发生错误: $e');
    rethrow;
  }
}

void main() async {
  try {
    final savedFilePath = await fetchNetworkDataAndSave();
    print('完成！数据已保存到: $savedFilePath');
  } catch (e) {
    print('程序执行失败: $e');
  }
}