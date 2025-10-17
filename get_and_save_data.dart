import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步获取网络数据并保存到随机命名的.dart文件中
Future<String> getAndSaveNetworkData(String url) async {
  try {
    // 导入必要的库
    // 注意：在实际使用中，您需要添加 http 包依赖
    // 在 pubspec.yaml 中添加: http: ^0.13.5
    
    print('正在获取网络数据: $url');
    
    // 实际网络请求，添加请求头以避免403错误
    final response = await http.get(
      Uri.parse(url),
      headers: {
        'User-Agent': 'Dart Network Data Saver',
        'Accept': 'application/json',
      },
    );
    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      print('成功获取网络数据');
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
    
    final jsonData = jsonDecode(response.body);
    
    // 生成随机文件名
    String randomFileName = _generateRandomFileName();
    
    // 将数据转换为字符串格式
    String content = _formatDataForFile(jsonData);
    
    // 创建文件并写入数据
    File file = File(randomFileName);
    await file.writeAsString(content);
    
    print('数据已保存到文件: $randomFileName');
    return randomFileName;
  } catch (e) {
    print('错误: $e');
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

/// 格式化数据为Dart文件内容
String _formatDataForFile(Map<String, dynamic> data) {
  String jsonString = JsonEncoder.withIndent('  ').convert(data);
  
  return '''
// 自动生成的Dart数据文件
// 生成时间: ${DateTime.now().toIso8601String()}

/// 网络数据
class NetworkData {
  static const Map<String, dynamic> data = $jsonString;
  
  /// 获取数据
  static Map<String, dynamic> getData() {
    return data;
  }
  
  /// 获取特定键的值
  static dynamic getValue(String key) {
    return data[key];
  }
}
''';
}

/// 使用示例
void main() async {
  try {
    // 使用示例URL - 使用更通用的API
    String url = 'https://httpbin.org/json';
    
    // 获取网络数据并保存到随机命名的.dart文件
    String fileName = await getAndSaveNetworkData(url);
    
    print('完成！文件已创建: $fileName');
    
    // 列出当前目录的.dart文件
    print('\\n当前目录中的.dart文件:');
    Directory.current.list().listen((FileSystemEntity entity) {
      if (entity.path.endsWith('.dart')) {
        print('- ${entity.path.split('/').last}');
      }
    });
  } catch (e) {
    print('程序执行出错: $e');
  }
}