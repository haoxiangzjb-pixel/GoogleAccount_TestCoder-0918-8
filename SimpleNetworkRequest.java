import java.io.*;
import java.net.*;
import java.time.LocalDateTime;
import java.util.Random;

public class SimpleNetworkRequest {
    public static void main(String[] args) {
        System.out.println("开始执行网络请求...");
        
        // 启动一个新线程来模拟协程行为
        new Thread(() -> {
            try {
                String result = performNetworkRequest();
                
                // 生成随机文件名
                String randomFileName = "random_" + System.currentTimeMillis() + "_" + getRandomNumber() + ".kt";
                
                // 保存结果到随机命名的.kt文件
                saveToFile(randomFileName, result);
                
                System.out.println("结果已成功保存到文件: " + randomFileName);
            } catch (Exception e) {
                System.out.println("发生错误: " + e.getMessage());
                e.printStackTrace();
            }
        }).start();
    }
    
    private static String performNetworkRequest() throws Exception {
        System.out.println("正在发起网络请求...");
        
        URL url = new URL("https://httpbin.org/get?test=java_request");
        HttpURLConnection connection = (HttpURLConnection) url.openConnection();
        connection.setRequestMethod("GET");
        connection.setConnectTimeout(10000); // 10秒连接超时
        connection.setReadTimeout(10000);    // 10秒读取超时
        
        int responseCode = connection.getResponseCode();
        
        BufferedReader reader;
        if (responseCode == HttpURLConnection.HTTP_OK) {
            reader = new BufferedReader(new InputStreamReader(connection.getInputStream()));
        } else {
            reader = new BufferedReader(new InputStreamReader(connection.getErrorStream()));
        }
        
        StringBuilder response = new StringBuilder();
        String line;
        while ((line = reader.readLine()) != null) {
            response.append(line).append("\n");
        }
        reader.close();
        
        // 格式化响应内容
        String formattedResult = String.format(
            "// 网络请求结果 - %s\n" +
            "// URL: https://httpbin.org/get?test=java_request\n" +
            "// Status Code: %d\n" +
            "\n" +
            "val networkResponse = %s",
            LocalDateTime.now(),
            responseCode,
            responseCode == 200 ? 
                (response.length() > 500 ? 
                    response.substring(0, 500) + "\n// ... (truncated for brevity) ..." : 
                    response.toString()) : 
                "Error response: " + response.toString()
        );
        
        return formattedResult;
    }
    
    private static void saveToFile(String fileName, String content) throws IOException {
        File file = new File(fileName);
        try (FileWriter writer = new FileWriter(file)) {
            writer.write(content);
        }
        System.out.println("文件已创建: " + file.getAbsolutePath());
    }
    
    private static int getRandomNumber() {
        Random random = new Random();
        return 1000 + random.nextInt(9000); // 生成1000-9999之间的随机数
    }
}