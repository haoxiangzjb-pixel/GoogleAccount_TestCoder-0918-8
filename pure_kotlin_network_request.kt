import kotlin.concurrent.thread
import java.io.File
import java.net.URL
import java.util.*

// 使用Kotlin协程发起网络请求并保存到随机命名的.kt文件中
// 注意：这个版本使用Java内置的网络功能，不需要额外的依赖

fun main() {
    println("开始执行网络请求...")
    
    // 使用Kotlin的thread函数模拟协程行为
    thread {
        try {
            val result = performNetworkRequest()
            
            // 生成随机文件名
            val randomFileName = "random_${System.currentTimeMillis()}_${(1000..9999).random()}.kt"
            
            // 保存结果到随机命名的.kt文件
            saveToFile(randomFileName, result)
            
            println("结果已成功保存到文件: $randomFileName")
        } catch (e: Exception) {
            println("发生错误: ${e.message}")
            e.printStackTrace()
        }
    }
}

fun performNetworkRequest(): String {
    println("正在发起网络请求...")
    
    try {
        // 使用Java内置的URL类发起HTTP请求
        val url = URL("https://httpbin.org/get?test=kotlin_request")
        val connection = url.openConnection()
        val response = connection.getInputStream.bufferedReader().readText()
        
        // 格式化响应内容
        val formattedResult = """
            // 网络请求结果 - ${Date()}
            // URL: https://httpbin.org/get?test=kotlin_request
            // Response:
            
            val networkResponse = ${
                if (response.length > 500) response.substring(0, 500) + "\n// ... (truncated for brevity) ..."
                else response
            }
        """.trimIndent()
        
        return formattedResult
    } catch (e: Exception) {
        return "网络请求失败: ${e.message}"
    }
}

fun saveToFile(fileName: String, content: String) {
    val file = File(fileName)
    file.writeText(content)
    println("文件已创建: ${file.absolutePath}")
}

// 扩展函数用于生成随机数
fun IntRange.random(): Int {
    return Random().nextInt((endInclusive + 1) - start) + start
}