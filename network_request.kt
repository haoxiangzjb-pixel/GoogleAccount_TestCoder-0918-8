import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 添加依赖库的说明
fun main() = runBlocking {
    // 模拟网络请求
    val result = performNetworkRequest()
    
    // 生成随机文件名
    val randomFileName = "random_${System.currentTimeMillis()}.kt"
    
    // 保存结果到随机命名的.kt文件
    saveToFile(randomFileName, result)
    
    println("结果已保存到文件: $randomFileName")
}

suspend fun performNetworkRequest(): String = withContext(Dispatchers.IO) {
    // 模拟网络请求 - 在实际应用中这里会是真正的网络调用
    delay(1000) // 模拟网络延迟
    
    // 这里我们模拟获取一些数据
    val simulatedResponse = """
        {
            "status": "success",
            "data": {
                "message": "Hello from simulated network request!",
                "timestamp": "${System.currentTimeMillis()}",
                "coroutine_id": "${Thread.currentThread().name}"
            }
        }
    """.trimIndent()
    
    simulatedResponse
}

fun saveToFile(fileName: String, content: String) {
    val file = File(fileName)
    file.writeText(content)
    println("文件已创建: ${file.absolutePath}")
}