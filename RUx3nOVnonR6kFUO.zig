// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x_val: f32, y_val: f32) Point {
        return Point{ .x = x_val, .y = y_val };
    }
    
    // Метод для получения расстояния от начала координат
    pub fn distance_from_origin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};

// Пример использования структуры
pub fn main() void {
    const point = Point.init(3.0, 4.0);
    _ = point.distance_from_origin(); // Вычисление расстояния
}