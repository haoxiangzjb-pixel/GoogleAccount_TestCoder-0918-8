import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 简单的网络请求示例（使用模拟数据，因为实际网络请求需要依赖库）
suspend fun performNetworkRequest(): String {
    delay(1000) // 模拟网络延迟
    return """
        {
            "status": "success",
            "data": {
                "message": "Hello from network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "random_number": ${Random().nextInt(1000)}
            }
        }
    """.trimIndent()
}

suspend fun saveResponseToFile(response: String): String {
    val fileName = "Response_${System.currentTimeMillis()}_${Random().nextInt(1000)}.kt"
    val file = File(fileName)
    
    file.writeText("""
        // Generated file with network response
        package generated
        
        val networkResponse = ${'"' + response + '"'}
        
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
        val response = withTimeout(5000) { // 5秒超时
            performNetworkRequest()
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