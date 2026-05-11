import grpc
from concurrent import futures
import profile_pb2
import profile_pb2_grpc


class ProfileServicer(profile_pb2_grpc.ProfileServiceServicer):
    """Реализация сервиса профилей"""
    
    def GetProfile(self, request, context):
        """Получить профиль пользователя"""
        # Пример данных профиля (в реальном приложении - из БД)
        profiles_db = {
            "user123": {
                "user_id": "user123",
                "name": "Иван Петров",
                "email": "ivan@example.com",
                "age": 30,
                "bio": "Разработчик программного обеспечения"
            },
            "user456": {
                "user_id": "user456",
                "name": "Анна Смирнова",
                "email": "anna@example.com",
                "age": 25,
                "bio": "Дизайнер UX/UI"
            }
        }
        
        user_id = request.user_id
        
        if user_id in profiles_db:
            profile_data = profiles_db[user_id]
            profile = profile_pb2.Profile(
                user_id=profile_data["user_id"],
                name=profile_data["name"],
                email=profile_data["email"],
                age=profile_data["age"],
                bio=profile_data["bio"]
            )
            return profile_pb2.ProfileResponse(
                profile=profile,
                success=True,
                error_message=""
            )
        else:
            return profile_pb2.ProfileResponse(
                profile=profile_pb2.Profile(),
                success=False,
                error_message=f"Пользователь с ID {user_id} не найден"
            )


def serve():
    """Запуск gRPC сервера"""
    server = grpc.server(futures.ThreadPoolExecutor(max_workers=10))
    profile_pb2_grpc.add_ProfileServiceServicer_to_server(ProfileServicer(), server)
    server.add_insecure_port('[::]:50051')
    server.start()
    print("gRPC сервер запущен на порту 50051")
    server.wait_for_termination()


if __name__ == '__main__':
    serve()
