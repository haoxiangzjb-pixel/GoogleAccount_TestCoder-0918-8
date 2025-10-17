import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.URI
import java.time.Duration

// 使用Java 11+ HttpClient发起网络请求
suspend fun performRealNetworkRequest(): String = withContext(Dispatchers.IO) {
    val client = HttpClient.newBuilder()
        .connectTimeout(Duration.ofSeconds(5))
        .build()
    
    val request = HttpRequest.newBuilder()
        .uri(URI("https://httpbin.org/get"))
        .timeout(Duration.ofSeconds(10))
        .header("Accept", "application/json")
        .GET()
        .build()
    
    try {
        val response = client.send(request, java.net.http.HttpResponse.BodyHandlers.ofString())
        response.body()
    } catch (e: Exception) {
        // 如果真实请求失败，返回模拟响应
        println("真实网络请求失败，使用模拟响应: ${e.message}")
        """
        {
            "status": "success",
            "data": {
                "message": "Hello from simulated network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "random_number": ${Random().nextInt(1000)},
                "error": "${e.message}"
            }
        }
        """.trimIndent()
    }
}

suspend fun saveResponseToFile(response: String): String {
    val fileName = "Response_${System.currentTimeMillis()}_${Random().nextInt(1000)}.kt"
    val file = File(fileName)
    
    file.writeText("""
        // Generated file with network response
        package generated
        
        val networkResponse = ${'"' + response.replace("\"", "\\\"") + '"'}
        
        fun printResponse() {
            println("Network Response:")
            println(networkResponse)
        }
    """.trimIndent())
    
    return fileName
}

fun main() = runBlocking {
    println("发起网络请求...")
    
    try {
        val response = withTimeout(15000) { // 15秒超时
            performRealNetworkRequest()
        }
        
        val fileName = saveResponseToFile(response)
        println("响应已保存到文件: $fileName")
        
        // 验证文件内容
        val savedFile = File(fileName)
        if (savedFile.exists()) {
            println("\n文件内容预览:")
            println(savedFile.readText())
        }
    } catch (e: TimeoutCancellationException) {
        println("请求超时: ${e.message}")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}