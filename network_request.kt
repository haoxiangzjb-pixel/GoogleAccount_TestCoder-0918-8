import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 网络请求示例函数
suspend fun makeNetworkRequest(): String {
    // 模拟网络请求 - 实际应用中您会使用像Ktor或OkHttp这样的库
    delay(1000) // 模拟网络延迟
    return "网络请求成功！响应数据：{\"status\": \"success\", \"data\": \"Hello from network request\"}"
}

// 生成随机文件名的函数
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    val fileName = StringBuilder()
    
    for (i in 0 until 10) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "${fileName}.$extension"
}

fun main() = runBlocking {
    println("开始网络请求...")
    
    // 发起网络请求
    val result = withTimeout(5000) { // 设置5秒超时
        makeNetworkRequest()
    }
    
    println("请求完成，结果: $result")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName("kt")
    println("生成的随机文件名: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    val fileContent = """
        // 网络请求结果保存文件
        // 生成时间: ${Date()}
        
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println(getNetworkResult())
        }
    """.trimIndent()
    
    File(randomFileName).writeText(fileContent)
    println("结果已保存到文件: $randomFileName")
}