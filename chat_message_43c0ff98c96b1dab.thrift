namespace java com.example.chat
namespace py chat_service

struct ChatMessage {
    1: string id,
    2: string sender,
    3: string content,
    4: i64 timestamp,
    5: optional string replyToId,
    6: optional map<string, string> metadata
}
