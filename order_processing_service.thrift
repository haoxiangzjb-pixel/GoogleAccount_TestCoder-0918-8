// Order Processing Service Definition
namespace java com.example.order
namespace py order_service
namespace cpp order_service

// Product structure
struct Product {
  1: i32 id,
  2: string name,
  3: double price,
  4: i32 quantity
}

// Address structure
struct Address {
  1: string street,
  2: string city,
  3: string state,
  4: string zipCode,
  5: string country
}

// Order item structure
struct OrderItem {
  1: i32 productId,
  2: string productName,
  3: double unitPrice,
  4: i32 quantity,
  5: double totalPrice
}

// Order structure
struct Order {
  1: i64 orderId,
  2: i64 userId,
  3: list<OrderItem> items,
  4: Address shippingAddress,
  5: double totalAmount,
  6: string status,
  7: i64 createdAt,
  8: i64 updatedAt
}

// Exception for order processing errors
exception OrderProcessingException {
  1: string message,
  2: i32 errorCode
}

// Main service definition
service OrderService {
  // Create a new order
  i64 createOrder(1: Order order) throws (1: OrderProcessingException ex),
  
  // Get order by ID
  Order getOrder(1: i64 orderId) throws (1: OrderProcessingException ex),
  
  // Update order status
  bool updateOrderStatus(1: i64 orderId, 2: string status) throws (1: OrderProcessingException ex),
  
  // Cancel order
  bool cancelOrder(1: i64 orderId) throws (1: OrderProcessingException ex),
  
  // List orders for a user
  list<Order> getUserOrders(1: i64 userId) throws (1: OrderProcessingException ex),
  
  // Process payment for an order
  bool processPayment(1: i64 orderId) throws (1: OrderProcessingException ex)
}