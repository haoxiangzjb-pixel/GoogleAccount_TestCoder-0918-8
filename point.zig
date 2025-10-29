// Структура точки на языке Zig
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Метод для вычисления расстояния до другой точки
    pub fn distanceTo(self: Point, other: Point) f32 {
        const dx = self.x - other.x;
        const dy = self.y - other.y;
        return @sqrt(dx * dx + dy * dy);
    }
    
    // Метод для вывода точки
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

// Импортируем стандартную библиотеку для использования std.debug.print
const std = @import("std");

// Пример использования структуры
pub fn main() void {
    const point1 = Point{ .x = 3.0, .y = 4.0 };
    const point2 = Point{ .x = 0.0, .y = 0.0 };
    
    point1.print();
    point2.print();
    
    const dist = point1.distanceFromOrigin();
    std.debug.print("Расстояние от точки 1 до начала координат: {d}\n", .{dist});
    
    const dist2 = point1.distanceTo(point2);
    std.debug.print("Расстояние от точки 1 до точки 2: {d}\n", .{dist2});
}