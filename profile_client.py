import grpc
import profile_pb2
import profile_pb2_grpc


def get_profile(user_id):
    """Получить профиль пользователя"""
    with grpc.insecure_channel('localhost:50051') as channel:
        stub = profile_pb2_grpc.ProfileServiceStub(channel)
        request = profile_pb2.ProfileRequest(user_id=user_id)
        response = stub.GetProfile(request)
        return response


if __name__ == '__main__':
    # Тестирование сервиса
    print("Тестирование gRPC сервиса профилей...")
    
    # Тест 1: существующий пользователь
    print("\n--- Тест 1: Получение профиля user123 ---")
    response = get_profile("user123")
    if response.success:
        print(f"User ID: {response.profile.user_id}")
        print(f"Имя: {response.profile.name}")
        print(f"Email: {response.profile.email}")
        print(f"Возраст: {response.profile.age}")
        print(f"Биография: {response.profile.bio}")
    else:
        print(f"Ошибка: {response.error_message}")
    
    # Тест 2: несуществующий пользователь
    print("\n--- Тест 2: Получение профиля nonexistent ---")
    response = get_profile("nonexistent")
    if response.success:
        print(f"User ID: {response.profile.user_id}")
        print(f"Имя: {response.profile.name}")
    else:
        print(f"Ошибка: {response.error_message}")
    
    # Тест 3: другой существующий пользователь
    print("\n--- Тест 3: Получение профиля user456 ---")
    response = get_profile("user456")
    if response.success:
        print(f"User ID: {response.profile.user_id}")
        print(f"Имя: {response.profile.name}")
        print(f"Email: {response.profile.email}")
        print(f"Возраст: {response.profile.age}")
        print(f"Биография: {response.profile.bio}")
    else:
        print(f"Ошибка: {response.error_message}")
