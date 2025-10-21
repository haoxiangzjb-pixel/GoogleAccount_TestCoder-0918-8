const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    pub fn display(self: Point) void {
        print("Point({d}, {d})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Отображаем информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var seed: u64 = @intCast(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    var rand = prng.random();
    
    // Создаем имя файла с использованием случайного числа
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    var filename = try std.fmt.allocPrint(allocator, "point_data_{}.txt", .{rand.int(u32)});
    defer allocator.free(filename);
    
    // Сохраняем информацию о точке в файл
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    const content = try std.fmt.allocPrint(allocator, "Point coordinates: x={d}, y={d}\n", .{ point.x, point.y });
    try file.writeAll(content);
    
    print("Point data saved to file: {s}\n", .{filename});
}