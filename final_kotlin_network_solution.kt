/*
 * Kotlin协程网络请求示例
 * 此脚本演示如何使用Kotlin协程发起网络请求，并将结果保存到随机命名的.kt文件中
 */

import kotlinx.coroutines.*
import kotlinx.serialization.*
import kotlinx.serialization.json.Json
import io.ktor.client.*
import io.ktor.client.call.*
import io.ktor.client.engine.cio.*
import io.ktor.client.plugins.*
import io.ktor.client.plugins.contentnegotiation.*
import io.ktor.client.request.*
import io.ktor.http.*
import io.ktor.serialization.kotlinx.json.*
import java.io.File
import java.util.*

// 数据类用于解析API响应
@Serializable
data class Post(
    val userId: Int,
    val id: Int,
    val title: String,
    val body: String
)

// 使用Ktor和协程发起网络请求
suspend fun fetchPost(): String {
    val client = HttpClient(CIO) {
        install(ContentNegotiation) {
            json(Json {
                ignoreUnknownKeys = true
            })
        }
        install(HttpTimeout) {
            requestTimeoutMillis = 10_000
            connectTimeoutMillis = 5_000
            socketTimeoutMillis = 5_000
        }
    }

    return try {
        val post: Post = client.get("https://jsonplaceholder.typicode.com/posts/1").body()
        client.close()
        "成功获取帖子: {id=${post.id}, title='${post.title'}}"
    } catch (e: Exception) {
        client.close()
        "网络请求失败: ${e.message}"
    }
}

// 生成随机文件名
fun generateRandomFileName(extension: String = "kt"): String {
    val random = Random()
    val chars = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789"
    val sb = StringBuilder()
    
    repeat(16) { // 生成16个字符的随机名称
        sb.append(chars[random.nextInt(chars.length)])
    }
    
    return "${sb}.$extension"
}

// 主函数
fun main() = runBlocking {
    println("开始使用Kotlin协程发起网络请求...")
    
    // 发起网络请求
    val result = withTimeout(15_000) { // 15秒超时
        fetchPost()
    }
    
    println("网络请求完成: $result")
    
    // 生成随机文件名
    val randomFileName = generateRandomFileName()
    println("生成的随机文件名: $randomFileName")
    
    // 创建要保存到文件的内容
    val fileContent = """// 由Kotlin协程网络请求脚本生成的文件
// 生成时间: ${java.util.Date()}
// 网络请求结果: $result

fun getNetworkResult(): String {
    return "$result"
}

data class NetworkResult(
    val success: Boolean = ${!result.contains("失败")},
    val message: String = "$result",
    val timestamp: Long = ${System.currentTimeMillis()}
)

fun main() {
    println("网络请求结果: ${'$'}{getNetworkResult()}")
    println("时间戳: ${'$'}{System.currentTimeMillis()}")
}
"""
    
    // 保存到随机命名的文件
    File(randomFileName).writeText(fileContent)
    println("结果已保存到文件: $randomFileName")
    
    // 验证文件
    val file = File(randomFileName)
    if (file.exists()) {
        println("\n文件创建成功！大小: ${file.length()} 字节")
        println("\n文件内容预览:")
        println("=".repeat(50))
        println(file.readText())
        println("=".repeat(50))
        
        // 顺便也创建一个说明文件
        val readmeContent = """# 网络请求结果文件

此目录包含使用Kotlin协程发起网络请求后生成的文件。

- 随机生成的文件: $randomFileName
- 请求时间: ${java.util.Date()}
- 请求结果: $result

## 文件说明

生成的.kt文件包含:
1. 网络请求的结果
2. 一个数据类用于封装结果
3. 一个main函数用于展示结果

## 代码结构

- 使用了Kotlin协程 (kotlinx.coroutines)
- 使用了Ktor客户端进行HTTP请求
- 使用了 kotlinx.serialization 进行JSON处理
- 使用了随机文件名生成器
"""
        File("NETWORK_REQUEST_README.md").writeText(readmeContent)
        println("说明文件 NETWORK_REQUEST_README.md 也已创建")
    }
}