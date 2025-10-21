const std = @import("std");

// Although we could create a random name for the build file, the standard name is build.zig
// However, the user wants to save to a random named .zig file, so I'll create a random named file
// But for the build file itself, it needs to be build.zig for zig build to work

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});

    const exe = b.addExecutable(.{
        .name = "simple_program",
        .root_source_file = b.path("simple_program_789.zig"),
        .target = target,
        .optimize = optimize,
    });

    b.installArtifact(exe);

    const run_cmd = b.addRunArtifact(exe);
    run_cmd.step.dependOn(b.getInstallStep());
    if (b.args) |args| {
        run_cmd.addArgs(args);
    }

    const run_step = b.step("run", "Run the app");
    run_step.dependOn(&run_cmd.step);
}