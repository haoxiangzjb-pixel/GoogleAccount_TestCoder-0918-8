import java.io.File;
import java.io.IOException;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.time.Duration;
import java.util.Random;

public class NetworkRequestDemo {
    
    public static String performNetworkRequest() throws IOException, InterruptedException {
        HttpClient client = HttpClient.newBuilder()
                .connectTimeout(Duration.ofSeconds(5))
                .build();
        
        HttpRequest request = HttpRequest.newBuilder()
                .uri(URI.create("https://httpbin.org/get"))
                .timeout(Duration.ofSeconds(10))
                .header("Accept", "application/json")
                .GET()
                .build();
        
        try {
            HttpResponse<String> response = client.send(request, HttpResponse.BodyHandlers.ofString());
            return response.body();
        } catch (Exception e) {
            // 如果真实请求失败，返回模拟响应
            System.out.println("真实网络请求失败，使用模拟响应: " + e.getMessage());
            return "{\n" +
                   "    \"status\": \"success\",\n" +
                   "    \"data\": {\n" +
                   "        \"message\": \"Hello from simulated network request!\",\n" +
                   "        \"timestamp\": \"" + System.currentTimeMillis() + "\",\n" +
                   "        \"random_number\": " + new Random().nextInt(1000) + ",\n" +
                   "        \"error\": \"" + e.getMessage() + "\"\n" +
                   "    }\n" +
                   "}";
        }
    }
    
    public static String saveResponseToFile(String response) throws IOException {
        String fileName = "Response_" + System.currentTimeMillis() + "_" + new Random().nextInt(1000) + ".java";
        File file = new File(fileName);
        
        String content = "// Generated file with network response\n" +
                         "public class GeneratedResponse {\n" +
                         "    public static final String networkResponse = \"" + 
                         response.replace("\"", "\\\"").replace("\n", "\\n") + "\";\n" +
                         "    \n" +
                         "    public static void printResponse() {\n" +
                         "        System.out.println(\"Network Response:\");\n" +
                         "        System.out.println(networkResponse);\n" +
                         "    }\n" +
                         "}";
        
        java.nio.file.Files.write(file.toPath(), content.getBytes());
        return fileName;
    }
    
    public static void main(String[] args) {
        System.out.println("发起网络请求...");
        
        try {
            String response = performNetworkRequest();
            String fileName = saveResponseToFile(response);
            System.out.println("响应已保存到文件: " + fileName);
            
            // 验证文件内容
            File savedFile = new File(fileName);
            if (savedFile.exists()) {
                System.out.println("\n文件内容预览:");
                System.out.println(new String(java.nio.file.Files.readAllBytes(savedFile.toPath())));
            }
        } catch (Exception e) {
            System.out.println("发生错误: " + e.getMessage());
            e.printStackTrace();
        }
    }
}