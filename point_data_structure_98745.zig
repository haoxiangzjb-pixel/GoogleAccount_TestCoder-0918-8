// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
};

pub fn main() void {
    // Пример создания экземпляра структуры точки
    const point = Point{
        .x = 5.0,
        .y = 12.0,
    };
    
    // Вывод информации о точке
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
    std.debug.print("Distance from origin: {}\n", .{point.distanceFromOrigin()});
}

const std = @import("std");