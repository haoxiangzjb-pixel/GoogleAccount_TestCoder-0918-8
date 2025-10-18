/**
 * 使用Kotlin协程发起网络请求并将结果保存到随机命名的.kt文件中
 * 
 * 该程序演示了以下概念：
 * 1. 使用Kotlin协程进行异步编程
 * 2. 发起HTTP网络请求
 * 3. 生成随机文件名
 * 4. 将响应数据保存到.kt文件中
 */
import kotlinx.coroutines.*
import java.io.File
import java.util.*
import java.net.http.HttpClient
import java.net.http.HttpRequest
import java.net.http.HttpResponse
import java.net.URI

fun main() = runBlocking {
    try {
        println("发起网络请求...")
        
        // 使用Java的HttpClient进行网络请求（协程中使用withContext包装）
        val responseData = withContext(Dispatchers.IO) {
            val client = HttpClient.newHttpClient()
            val request = HttpRequest.newBuilder()
                .uri(URI("https://httpbin.org/json"))
                .build()
            
            val response = client.send(request, HttpResponse.BodyHandlers.ofString())
            response.body()
        }
        
        println("收到响应数据:")
        println(responseData)
        
        // 生成随机文件名
        val randomFileName = "Response_${UUID.randomUUID()}.kt"
        val file = File(randomFileName)
        
        // 将响应数据保存到随机命名的.kt文件中
        file.writeText("// 网络请求响应数据\n")
        file.appendText("val responseData = \"\"\"\n")
        file.appendText(responseData)
        file.appendText("\n\"\"\"")
        
        println("\n响应数据已保存到文件: $randomFileName")
        println("文件大小: ${file.length()} 字节")
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}