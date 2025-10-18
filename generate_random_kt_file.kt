import kotlinx.coroutines.*
import java.io.File
import java.util.*

// 模拟网络请求函数
suspend fun makeNetworkRequest(): String {
    println("发起网络请求...")
    delay(1000) // 模拟网络延迟
    
    // 返回模拟的网络响应
    return "网络请求成功！响应数据：{\"status\": \"success\", \"data\": \"Hello from network request\", \"timestamp\": \"${System.currentTimeMillis()}\"}"
}

// 生成随机文件名的函数
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    val fileName = StringBuilder()
    
    // 生成12个字符的随机名称
    for (i in 0 until 12) {
        fileName.append(chars[random.nextInt(chars.length)])
    }
    
    return "${fileName}.$extension"
}

fun main() = runBlocking {
    // 发起网络请求
    val result = withTimeout(5000) { // 设置5秒超时
        makeNetworkRequest()
    }
    
    println("网络请求完成，结果: $result")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName("kt")
    println("生成的随机文件名: $randomFileName")
    
    // 将结果保存到随机命名的.kt文件中
    val fileContent = """
        /*
         * 网络请求结果保存文件
         * 生成时间: ${java.util.Date()}
         * 
         * 以下是网络请求的结果：
         */
        
        fun getNetworkResult(): String {
            return "$result"
        }
        
        fun main() {
            println("从文件获取网络请求结果:")
            println(getNetworkResult())
            
            // 显示请求时间
            val currentTime = java.time.LocalDateTime.now()
            println("文件生成时间: $currentTime")
        }
        
        // 数据类定义（如果需要）
        data class NetworkResponse(
            val status: String = "success",
            val data: String = "Hello from network request",
            val timestamp: Long = ${System.currentTimeMillis()}
        )
    """.trimIndent()
    
    File(randomFileName).writeText(fileContent)
    println("结果已保存到文件: $randomFileName")
    
    // 验证文件是否创建成功
    val createdFile = File(randomFileName)
    if (createdFile.exists()) {
        println("\n文件创建成功！文件大小: ${createdFile.length()} 字节")
        println("文件内容预览:")
        println("=========================================")
        println(createdFile.readText())
        println("=========================================")
    } else {
        println("文件创建失败！")
    }
}