import kotlinx.coroutines.*
import java.io.File
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

fun main() = runBlocking {
    try {
        val result = performSimpleNetworkRequest()
        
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

suspend fun performSimpleNetworkRequest(): String = withContext(Dispatchers.IO) {
    try {
        val client = HttpClient.newHttpClient()
        val request = HttpRequest.newBuilder()
            .uri(URI("https://httpbin.org/get?test=kotlin_coroutine"))
            .timeout(Duration.ofSeconds(10))
            .build()
        
        val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
        val responseBody = response.body()
        
        // 格式化响应内容
        val formattedResult = """
            // 网络请求结果 - ${java.util.Date()}
            // URL: https://httpbin.org/get?test=kotlin_coroutine
            // Status Code: ${response.statusCode()}
            
            val networkResponse = ${
                if (responseBody.length > 500) responseBody.substring(0, 500) + "\n// ... (truncated for brevity) ..."
                else responseBody
            }
        """.trimIndent()
        
        formattedResult
    } catch (e: Exception) {
        "网络请求失败: ${e.message}"
    }
}

fun saveToFile(fileName: String, content: String) {
    val file = File(fileName)
    file.writeText(content)
    println("文件已创建: ${file.absolutePath}")
}

// 扩展函数用于生成随机数
fun IntRange.random(): Int {
    return java.util.Random().nextInt((endInclusive + 1) - start) + start
}