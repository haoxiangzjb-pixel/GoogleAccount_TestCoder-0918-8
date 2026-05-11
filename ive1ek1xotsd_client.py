#!/usr/bin/env python3
"""Клиент для тестирования gRPC сервиса профиля."""

import grpc
import ive1ek1xotsd_pb2
import ive1ek1xotsd_pb2_grpc


def get_profile(user_id):
    """Получить профиль пользователя."""
    with grpc.insecure_channel('localhost:50051') as channel:
        stub = ive1ek1xotsd_pb2_grpc.ProfileServiceStub(channel)
        request = ive1ek1xotsd_pb2.ProfileRequest(user_id=user_id)
        response = stub.GetProfile(request)
        return response


def main():
    """Тестирование сервиса."""
    print("=== Тестирование сервиса ProfileService ===\n")
    
    # Тест 1: Получение существующего пользователя
    print("Тест 1: Запрос профиля user123")
    response = get_profile("user123")
    if response.success:
        print(f"  ✓ Успешно получено:")
        print(f"    ID: {response.profile.user_id}")
        print(f"    Имя: {response.profile.name}")
        print(f"    Email: {response.profile.email}")
        print(f"    Возраст: {response.profile.age}")
        print(f"    Биография: {response.profile.bio}")
    else:
        print(f"  ✗ Ошибка: {response.error_message}")
    
    print()
    
    # Тест 2: Несуществующий пользователь
    print("Тест 2: Запрос несуществующего пользователя")
    response = get_profile("nonexistent")
    if response.success:
        print(f"  ✓ Профиль получен")
    else:
        print(f"  ✓ Корректная ошибка: {response.error_message}")
    
    print()
    
    # Тест 3: Другой существующий пользователь
    print("Тест 3: Запрос профиля user456")
    response = get_profile("user456")
    if response.success:
        print(f"  ✓ Успешно получено:")
        print(f"    ID: {response.profile.user_id}")
        print(f"    Имя: {response.profile.name}")
        print(f"    Email: {response.profile.email}")
        print(f"    Возраст: {response.profile.age}")
        print(f"    Биография: {response.profile.bio}")
    else:
        print(f"  ✗ Ошибка: {response.error_message}")
    
    print("\n=== Тестирование завершено ===")


if __name__ == '__main__':
    main()
