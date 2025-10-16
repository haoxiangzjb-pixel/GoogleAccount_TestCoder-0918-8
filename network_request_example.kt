import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求的函数
suspend fun fetchDataFromNetwork(): String {
    return withContext(Dispatchers.IO) {
        // 模拟网络延迟
        delay(1000)
        // 返回模拟数据
        "{'status': 'success', 'data': 'Sample data from network request', 'timestamp': '${Date()}' }"
    }
}

// 生成随机文件名的函数
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val randomNum = random.nextInt(900000) + 100000 // 生成6位随机数
    return "random_file_${randomNum}.$extension"
}

// 主函数
fun main() = runBlocking {
    try {
        println("发起网络请求...")
        
        // 发起网络请求
        val result = fetchDataFromNetwork()
        
        println("收到响应: $result")
        
        // 生成随机文件名
        val randomFileName = generateRandomFileName("kt")
        
        // 将结果保存到随机命名的.kt文件中
        val file = File(randomFileName)
        file.writeText("""
            // 随机生成的文件 - ${Date()}
            
            object NetworkData {
                const val RESPONSE = "$result"
                
                fun getResponse(): String {
                    return RESPONSE
                }
            }
            
            fun main() {
                println("从网络获取的数据: \${NetworkData.getResponse()}")
            }
        """.trimIndent())
        
        println("数据已保存到文件: $randomFileName")
        
    } catch (e: Exception) {
        println("发生错误: ${e.message}")
    }
}