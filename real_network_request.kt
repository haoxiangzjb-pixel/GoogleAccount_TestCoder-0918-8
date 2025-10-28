import kotlinx.coroutines.*
import okhttp3.*
import java.io.File
import java.util.*

// 需要添加以下依赖到项目中:
// implementation 'org.jetbrains.kotlinx:kotlinx-coroutines-core:1.6.4'
// implementation 'com.squareup.okhttp3:okhttp:4.10.0'

fun main() = runBlocking {
    try {
        // 发起网络请求
        val result = performRealNetworkRequest()
        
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

suspend fun performRealNetworkRequest(): String = withContext(Dispatchers.IO) {
    val client = OkHttpClient()
    
    // 使用HTTP bin服务进行测试
    val request = Request.Builder()
        .url("https://httpbin.org/get?test=coroutine")
        .build()
    
    try {
        val response = client.newCall(request).execute()
        val responseBody = response.body?.string() ?: "Empty response body"
        response.close()
        
        // 格式化响应内容
        val formattedResult = """
            // 网络请求结果 - ${Date()}
            // URL: https://httpbin.org/get?test=coroutine
            // Status Code: ${response.code}
            
            val networkResponse = """
            $responseBody
            """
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
    return Random().nextInt((endInclusive + 1) - start) + start
}