// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вычисления расстояния до начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

const std = @import("std");

pub fn main() !void {
    // Создаем экземпляр структуры точки
    var point = Point{ .x = 3.0, .y = 4.0 };
    
    // Выводим информацию о точке
    point.print();
    
    // Выводим расстояние до начала координат
    std.debug.print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
    
    // Записываем структуру в файл
    const file_name = "point_data_" ++ std.fmt.allocPrint(std.heap.page_allocator, "{}", .{@intFromPtr(&point)}[0..8]) ++ ".bin";
    var file = try std.fs.cwd().createFile(file_name, .{});
    defer file.close();
    
    try file.writeStruct(point);
    std.debug.print("Point data saved to file: {s}\n", .{file_name});
}