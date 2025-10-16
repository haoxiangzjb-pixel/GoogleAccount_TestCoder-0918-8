import 'dart:convert';
import 'dart:io';
import 'dart:math';
import 'package:http/http.dart' as http;

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave({
  required String url,
  String? directory,
}) async {
  try {
    print('Fetching data from: $url');
    
    // 实际的网络请求
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      final data = response.body;
      
      // 生成随机文件名
      final random = Random();
      final randomFileName = 'data_${random.nextInt(1000000)}.dart';
      final fileName = directory != null 
          ? '$directory/$randomFileName' 
          : randomFileName;
      
      // 创建要写入的内容
      final content = '''// Auto-generated file: ${DateTime.now()}
// Source URL: $url

/// Data fetched from network
class NetworkData {
  static const String rawData = r"""${data.replaceAll('"', '\\"')}""";
  
  /// Parsed data map
  static Map<String, dynamic> get parsedData {
    return jsonDecode(rawData);
  }
  
  /// Get the main message
  static String get message {
    return parsedData['message'] ?? '';
  }
  
  /// Get timestamp
  static String get timestamp {
    return parsedData['timestamp'] ?? '';
  }
  
  /// Get example data
  static Map<String, dynamic>? get exampleData {
    return parsedData['data'] as Map<String, dynamic>?;
  }
}

/// Example usage:
/// 
/// void main() async {
///   final filePath = await fetchNetworkDataAndSave(
///     url: 'https://api.example.com/data'
///   );
///   print('Data saved to: \$filePath');
/// }
''';
      
      // 写入文件
      final file = File(fileName);
      await file.writeAsString(content);
      
      print('Data successfully saved to: $fileName');
      return fileName;
    } else {
      throw Exception('Failed to load data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error fetching or saving network data: $e');
    rethrow;
  }
}

/// 通用网络数据获取函数，可以处理各种API响应
Future<String> fetchApiDataAndSave({
  required String url,
  String? directory,
  String className = 'ApiData',
}) async {
  try {
    print('Fetching API data from: $url');
    
    final response = await http.get(Uri.parse(url));
    
    if (response.statusCode == 200) {
      final data = response.body;
      
      // 生成随机文件名
      final random = Random();
      final randomFileName = '${className.toLowerCase()}_data_${random.nextInt(1000000)}.dart';
      final fileName = directory != null 
          ? '$directory/$randomFileName' 
          : randomFileName;
      
      // 创建Dart类文件内容
      final content = '''// Generated at: ${DateTime.now()}
// Source: $url

/// API Response Data
class $className {
  static const String rawJson = r"""${data.replaceAll('"', '\\"')}""";
  
  static Map<String, dynamic> get jsonData => jsonDecode(rawJson);
  
  static String get status => jsonData['status'] ?? 'unknown';
  static String get fetchedAt => jsonData['fetched_at'] ?? '${DateTime.now().toIso8601String()}';
  static dynamic get data => jsonData['data'] ?? jsonData;
}

// Example usage:
// void main() async {
//   final path = await fetchApiDataAndSave(url: 'https://api.example.com/data');
//   print('File created at: \\$path');
// }
''';
      
      // 写入文件
      final file = File(fileName);
      await file.writeAsString(content);
      
      print('API data saved to: $fileName');
      return fileName;
    } else {
      throw Exception('Failed to fetch API data: ${response.statusCode}');
    }
  } catch (e) {
    print('Error: $e');
    rethrow;
  }
}

// 使用示例
void main() async {
  try {
    // 示例1：获取JSONPlaceholder的帖子数据
    final filePath1 = await fetchNetworkDataAndSave(
      url: 'https://jsonplaceholder.typicode.com/posts/1'
    );
    print('File 1 created at: $filePath1');
    
    // 示例2：获取用户数据
    final filePath2 = await fetchApiDataAndSave(
      url: 'https://jsonplaceholder.typicode.com/users/1',
      className: 'UserData'
    );
    print('File 2 created at: $filePath2');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}