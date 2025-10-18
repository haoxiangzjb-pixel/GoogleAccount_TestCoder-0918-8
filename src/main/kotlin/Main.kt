import kotlinx.coroutines.*
import io.ktor.client.*
import io.ktor.client.request.*
import io.ktor.client.statement.*
import java.io.File
import java.util.*

fun main() = runBlocking {
    // 创建HTTP客户端
    val client = HttpClient {
        expectSuccess = true
    }
    
    try {
        // 发起网络请求
        println("发起网络请求...")
        val response: HttpResponse = client.get("https://httpbin.org/json")
        val responseData = response.bodyAsText()
        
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
    } finally {
        client.close()
    }
}