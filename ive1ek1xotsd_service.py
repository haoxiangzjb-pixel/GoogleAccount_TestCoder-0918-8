#!/usr/bin/env python3
"""gRPC сервис для получения профиля пользователя."""

from concurrent import futures
import grpc
import ive1ek1xotsd_pb2
import ive1ek1xotsd_pb2_grpc


class ProfileServiceServicer(ive1ek1xotsd_pb2_grpc.ProfileServiceServicer):
    """Реализация сервиса ProfileService."""

    def __init__(self):
        # Демо-база пользователей
        self.profiles = {
            "user123": ive1ek1xotsd_pb2.Profile(
                user_id="user123",
                name="Иван Петров",
                email="ivan@example.com",
                age=30,
                bio="Разработчик программного обеспечения"
            ),
            "user456": ive1ek1xotsd_pb2.Profile(
                user_id="user456",
                name="Анна Смирнова",
                email="anna@example.com",
                age=28,
                bio="Дизайнер UX/UI"
            )
        }

    def GetProfile(self, request, context):
        """Получить профиль пользователя по ID."""
        user_id = request.user_id
        
        if user_id in self.profiles:
            return ive1ek1xotsd_pb2.ProfileResponse(
                profile=self.profiles[user_id],
                success=True,
                error_message=""
            )
        else:
            return ive1ek1xotsd_pb2.ProfileResponse(
                profile=ive1ek1xotsd_pb2.Profile(),
                success=False,
                error_message=f"Пользователь с ID '{user_id}' не найден"
            )


def serve():
    """Запуск gRPC сервера."""
    server = grpc.server(futures.ThreadPoolExecutor(max_workers=10))
    ive1ek1xotsd_pb2_grpc.add_ProfileServiceServicer_to_server(
        ProfileServiceServicer(), server
    )
    server.add_insecure_port('[::]:50051')
    server.start()
    print("Сервер запущен на порту 50051")
    server.wait_for_termination()


if __name__ == '__main__':
    serve()
