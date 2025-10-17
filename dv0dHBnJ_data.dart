// 自动生成的Dart数据文件
// 生成时间: 2025-10-17T05:17:26.523329

/// 网络数据
class NetworkData {
  static const Map<String, dynamic> data = {
  "slideshow": {
    "author": "Yours Truly",
    "date": "date of publication",
    "slides": [
      {
        "title": "Wake up to WonderWidgets!",
        "type": "all"
      },
      {
        "items": [
          "Why <em>WonderWidgets</em> are great",
          "Who <em>buys</em> WonderWidgets"
        ],
        "title": "Overview",
        "type": "all"
      }
    ],
    "title": "Sample Slide Show"
  }
};
  
  /// 获取数据
  static Map<String, dynamic> getData() {
    return data;
  }
  
  /// 获取特定键的值
  static dynamic getValue(String key) {
    return data[key];
  }
}
