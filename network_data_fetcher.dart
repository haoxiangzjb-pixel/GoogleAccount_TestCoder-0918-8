import 'dart:convert';
import 'dart:io';
import 'dart:math';

/// 异步函数：获取网络数据并保存到随机命名的.dart文件中
Future<String> fetchNetworkDataAndSave({
  required String url,
  String? directory,
}) async {
  try {
    // 导入http包来获取网络数据
    // 注意：在实际使用时，需要在pubspec.yaml中添加 http: ^0.13.5 依赖
    // import 'package:http/http.dart' as http;
    
    // 模拟网络请求 - 在实际使用时替换为真正的网络请求
    print('Fetching data from: $url');
    
    // 这里使用模拟数据，实际应用中应该使用http包
    // final response = await http.get(Uri.parse(url));
    // if (response.statusCode == 200) {
    //   final data = response.body;
    
    // 模拟获取到的数据
    final data = '''
{
  "message": "Successfully fetched data from $url",
  "timestamp": "${DateTime.now()}",
  "data": {
    "example_field": "example_value",
    "count": 42
  }
}
''';
    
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
  static const String rawData = r"""${data.trim()}""";
  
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
  } catch (e) {
    print('Error fetching or saving network data: $e');
    rethrow;
  }
}

/// 实际的网络请求版本（需要添加http依赖）
/// 
/// 要使用这个版本，请：
/// 1. 在pubspec.yaml中添加: http: ^0.13.5
/// 2. 在文件顶部添加: import 'package:http/http.dart' as http;
Future<String> fetchNetworkDataAndSaveReal({
  required String url,
  String? directory,
}) async {
  try {
    // import 'package:http/http.dart' as http;
    // final response = await http.get(Uri.parse(url));
    // 
    // if (response.statusCode == 200) {
    //   final data = response.body;
    
    // 模拟数据，实际应从网络获取
    final data = '''
{
  "api_response": "Sample API response from $url",
  "status": "success",
  "fetched_at": "${DateTime.now().toIso8601String()}"
}
''';
    
    // 生成随机文件名
    final random = Random();
    final randomFileName = 'api_data_${random.nextInt(1000000)}.dart';
    final fileName = directory != null 
        ? '$directory/$randomFileName' 
        : randomFileName;
    
    // 创建Dart文件内容
    final content = '''// Generated at: ${DateTime.now()}
// Source: $url

/// API Response Data
class ApiResponse {
  static const String rawJson = r"""${data.trim()}""";
  
  static Map<String, dynamic> get jsonData => jsonDecode(rawJson);
  
  static String get status => jsonData['status'];
  static String get fetchedAt => jsonData['fetched_at'];
  static String get source => jsonData['api_response'];
}

// Example usage:
// void main() async {
//   final path = await fetchNetworkDataAndSaveReal(url: 'https://api.example.com/data');
//   print('File created at: \$path');
// }
''';
    
    // 写入文件
    final file = File(fileName);
    await file.writeAsString(content);
    
    print('API data saved to: $fileName');
    return fileName;
  } catch (e) {
    print('Error: $e');
    rethrow;
  }
}

// 使用示例
void main() async {
  try {
    final filePath = await fetchNetworkDataAndSave(
      url: 'https://jsonplaceholder.typicode.com/posts/1'
    );
    print('File created at: $filePath');
  } catch (e) {
    print('Failed to fetch and save data: $e');
  }
}