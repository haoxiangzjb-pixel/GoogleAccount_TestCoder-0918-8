import io.ktor.client.*
import io.ktor.client.call.*
import io.ktor.client.engine.cio.*
import io.ktor.client.plugins.*
import io.ktor.client.plugins.contentnegotiation.*
import io.ktor.client.request.*
import io.ktor.http.*
import io.ktor.serialization.kotlinx.json.*
import kotlinx.coroutines.*
import kotlinx.serialization.*
import kotlinx.serialization.json.Json
import java.io.File
import java.util.*

// 数据类用于解析API响应
@Serializable
data class ApiResult(
    val title: String? = null,
    val body: String? = null,
    val userId: Int? = null,
    val id: Int? = null
)

// 网络请求函数
suspend fun makeNetworkRequest(): String {
    val client = HttpClient(CIO) {
        install(ContentNegotiation) {
            json(Json {
                ignoreUnknownKeys = true
            })
        }
        install(HttpTimeout) {
            requestTimeoutMillis = 5000
            connectTimeoutMillis = 5000
            socketTimeoutMillis = 5000
        }
    }

    return try {
        // 发起一个GET请求到JSONPlaceholder API
        val response: ApiResult = client.get("https://jsonplaceholder.typicode.com/posts/1") {
            contentType(ContentType.Application.Json)
        }.body()

        client.close()
        "网络请求成功！获取到的数据: ${response.toString()}"
    } catch (e: Exception) {
        client.close()
        "网络请求失败: ${e.message}"
    }
}

// 生成随机文件名的函数
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    val fileName = StringBuilder()
    
    for (i in 0 until 12) { // 生成12个字符的随机名称
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "${fileName}.$extension"
}

fun main() = runBlocking {
    println("开始网络请求...")
    
    // 发起网络请求
    val result = withTimeout(10000) { // 设置10秒超时
        makeNetworkRequest()
    }
    
    println("请求完成，结果: $result")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName("kt")
    println("生成的随机文件名: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    val fileContent = """
        /*
         * 网络请求结果保存文件
         * 生成时间: ${Date()}
         */
        
        fun getNetworkResult(): String {
            return "$result"
        }
        
        @OptIn(ExperimentalStdlibApi::class)
        fun main() {
            println("网络请求结果:")
            println(getNetworkResult())
            
            // 显示请求时间
            val currentTime = java.time.LocalDateTime.now()
            println("请求时间: $currentTime")
        }
    """.trimIndent()
    
    File(randomFileName).writeText(fileContent)
    println("结果已保存到文件: $randomFileName")
    
    // 显示新创建的文件内容
    println("\n新创建的文件内容预览:")
    println(File(randomFileName).readText())
}