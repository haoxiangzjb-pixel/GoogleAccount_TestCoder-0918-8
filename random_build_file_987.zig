// This is a Zig build file with random name as requested by the user
const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    // Create a simple executable
    const exe = b.addExecutable(.{
        .name = "my_app",
        .root_source_file = b.path("simple_program_789.zig"), // Using the random named source file
        .target = target,
        .optimize = optimize,
    });

    b.installArtifact(exe);

    // Define a run step
    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());
    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);
}

// A simple function to demonstrate the program functionality
pub fn add(a: i32, b: i32) i32 {
    return a + b;
}