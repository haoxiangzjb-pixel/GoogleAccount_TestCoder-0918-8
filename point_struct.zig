const std = @import("std");
const Point = struct {
    x: f32,
    y: f32,
};

pub fn main() !void {
    const point = Point{ .x = 3.5, .y = 7.2 };
    
    // Генерируем случайное имя файла
    var seed: u64 = @truncate(std.time.milliTimestamp());
    var prng = std.rand.DefaultPrng.init(seed);
    var random = prng.random();
    
    var file_name_buffer: [16]u8 = undefined;
    const charset = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789";
    for (&file_name_buffer) |*byte| {
        byte.* = charset[random.uintAtMost(charset.len - 1)];
    }
    
    // Добавляем расширение .dat к имени файла
    var file_name: [20]u8 = undefined;
    @memcpy(file_name[0..16], &file_name_buffer);
    @memcpy(file_name[16..20], ".dat");
    
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const allocator = gpa.allocator();
    
    const file = try std.fs.cwd().createFile(&file_name, .{});
    defer file.close();
    
    // Сохраняем структуру в файл
    try file.writeAll(std.mem.asBytes(&point));
    
    std.debug.print("Структура точки сохранена в файл: {s}\n", .{&file_name});
    std.debug.print("Координаты точки: x = {}, y = {}\n", .{ point.x, point.y });
}