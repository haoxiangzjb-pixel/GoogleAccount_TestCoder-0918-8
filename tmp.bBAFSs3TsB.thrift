namespace java com.example.orderservice
namespace py order_service

// Статус заказа
enum OrderStatus {
  PENDING = 1,
  CONFIRMED = 2,
  SHIPPED = 3,
  DELIVERED = 4,
  CANCELLED = 5
}

// Структура заказа
struct Order {
  1: i64 id,
  2: string customerId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: OrderStatus status,
  6: i64 createdAt,
  7: i64 updatedAt
}

// Элемент заказа
struct OrderItem {
  1: i64 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Ответ для операций
struct OrderResponse {
  1: bool success,
  2: string message,
  3: optional Order order
}

// Аргументы для создания заказа
struct CreateOrderRequest {
  1: string customerId,
  2: list<OrderItem> items
}

// Сервис для обработки заказов
service OrderService {
  // Создать новый заказ
  OrderResponse createOrder(1: CreateOrderRequest request),
  
  // Получить заказ по ID
  OrderResponse getOrder(1: i64 orderId),
  
  // Обновить статус заказа
  OrderResponse updateOrderStatus(1: i64 orderId, 2: OrderStatus newStatus),
  
  // Получить все заказы клиента
  list<Order> getCustomerOrders(1: string customerId)
}