namespace java com.example.orderservice
namespace py order_service
namespace cpp order_service

// Define an order item
struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: i32 quantity,
  4: double price
}

// Define an order
struct Order {
  1: i64 orderId,
  2: i64 userId,
  3: list<OrderItem> items,
  4: double totalAmount,
  5: string status,
  6: string createdAt
}

// Define the response for order operations
struct OrderResponse {
  1: bool success,
  2: string message,
  3: Order order
}

// Define the service
service OrderService {
  // Create a new order
  OrderResponse createOrder(1: Order order),
  
  // Get order by ID
  OrderResponse getOrder(1: i64 orderId),
  
  // Update order status
  OrderResponse updateOrderStatus(1: i64 orderId, 2: string status),
  
  // Cancel order
  OrderResponse cancelOrder(1: i64 orderId),
  
  // List orders for a user
  list<Order> getUserOrders(1: i64 userId)
}