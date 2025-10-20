// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() void {
    // Пример создания экземпляра структуры точки
    const point = Point{
        .x = 3.5,
        .y = 7.2,
    };
    
    // Вывод информации о точке
    std.debug.print("Point coordinates: x = {}, y = {}\n", .{ point.x, point.y });
}

const std = @import("std");