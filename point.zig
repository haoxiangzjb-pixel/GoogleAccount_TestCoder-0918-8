const std = @import("std");
const print = std.debug.print;
const ArrayList = std.ArrayList;

// Структура для хранения информации о точке
const Point = struct {
    x: f32,
    y: f32,
    
    // Метод для вывода информации о точке
    fn display(self: Point) void {
        print("Point(x: {}, y: {})\n", .{ self.x, self.y });
    }
};

pub fn main() !void {
    // Создаем экземпляр точки
    const point = Point{
        .x = 3.5,
        .y = 7.2,
    };
    
    // Выводим информацию о точке
    point.display();
    
    // Генерируем случайное имя файла
    var prng = std.rand.DefaultPrng.init(blk: {
        var seed: u64 = undefined;
        try std.posix.clock_gettime(.realtime, &seed);
        break :blk seed;
    });
    const rand = prng.random();
    
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    // Создаем случайное имя файла
    const filename = try std.fmt.allocPrint(allocator, "point_data_{}.txt", .{rand.int(u32)});
    defer allocator.free(filename);
    
    // Открываем файл для записи
    const file = try std.fs.cwd().createFile(filename, .{});
    defer file.close();
    
    // Записываем информацию о точке в файл
    try file.writer().print("Point(x: {}, y: {})", .{ point.x, point.y });
    
    print("Данные точки сохранены в файл: {s}\n", .{filename});
}