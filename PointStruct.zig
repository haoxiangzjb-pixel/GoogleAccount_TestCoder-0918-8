// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для создания новой точки
    pub fn init(x: f32, y: f32) Point {
        return Point{ .x = x, .y = y };
    }
    
    // Метод для получения расстояния от начала координат
    pub fn distanceFromOrigin(self: Point) f32 {
        return @sqrt(self.x * self.x + self.y * self.y);
    }
    
    // Метод для вывода информации о точке
    pub fn print(self: Point) void {
        std.debug.print("Point({d:.2}, {d:.2})\n", .{ self.x, self.y });
    }
};

const std = @import("std");

// Функция для сохранения точки в файл со случайным именем
pub fn savePointToFile(point: Point) !void {
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(@as(u64, @intFromPtr(&point)));
    var rand = prng.random();
    
    var filename_buffer: [20]u8 = undefined;
    const alphabet = "abcdefghijklmnopqrstuvwxyz0123456789";
    
    for (filename_buffer) |*char| {
        char.* = alphabet[rand.intRangeAtMost(usize, 0, alphabet.len - 1)];
    }
    
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var filename = try std.fmt.allocPrint(allocator, "{any}.dat", .{filename_buffer[0..]});
    defer allocator.free(filename);
    
    // Открываем файл для записи
    var file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем данные точки в файл
    try file.writer().print("Point: x={d}, y={d}\n", .{ point.x, point.y });
    try file.writer().print("Distance from origin: {d}\n", .{point.distanceFromOrigin()});
    
    std.debug.print("Point saved to file: {s}\n", .{filename});
}

// Пример использования
pub fn main() !void {
    // Создаем точку
    var point = Point.init(3.0, 4.0);
    
    // Выводим информацию о точке
    point.print();
    
    // Выводим расстояние от начала координат
    std.debug.print("Distance from origin: {d:.2}\n", .{point.distanceFromOrigin()});
    
    // Сохраняем точку в файл со случайным именем
    try savePointToFile(point);
}