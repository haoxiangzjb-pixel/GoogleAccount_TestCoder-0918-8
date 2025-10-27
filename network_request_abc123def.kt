import kotlinx.coroutines.*
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL
import kotlin.system.exitProcess

// 使用Kotlin协程发起网络请求的示例
class NetworkRequestWithCoroutines {
    // 网络请求函数
    suspend fun fetchDataFromApi(url: String): String = withContext(Dispatchers.IO) {
        try {
            val connection = URL(url).openConnection() as HttpURLConnection
            connection.requestMethod = "GET"
            connection.setRequestProperty("User-Agent", "Kotlin App")
            
            val response = StringBuilder()
            BufferedReader(InputStreamReader(connection.inputStream)).use { reader ->
                var line: String?
                while (reader.readLine().also { line = it } != null) {
                    response.append(line)
                }
            }
            
            connection.disconnect()
            response.toString()
        } catch (e: Exception) {
            "Error: ${e.message}"
        }
    }
    
    // 使用协程发起多个网络请求
    suspend fun performMultipleRequests() {
        println("发起多个网络请求...")
        
        // 使用async并发发起请求
        val deferredResults = listOf(
            async { fetchDataFromApi("https://httpbin.org/get") },
            async { fetchDataFromApi("https://httpbin.org/headers") },
            async { fetchDataFromApi("https://jsonplaceholder.typicode.com/posts/1") }
        )
        
        // 等待所有请求完成
        deferredResults.awaitAll().forEachIndexed { index, result ->
            println("请求 ${index + 1} 结果: ${result.take(100)}...") // 只打印前100个字符
        }
    }
}

// 主函数
fun main() = runBlocking {
    val networkRequest = NetworkRequestWithCoroutines()
    
    println("开始网络请求...")
    
    try {
        // 执行网络请求
        networkRequest.performMultipleRequests()
        
        println("所有请求完成")
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
        e.printStackTrace()
    }
}