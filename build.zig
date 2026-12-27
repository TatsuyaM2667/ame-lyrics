// SeoritsuOS(https://github.com/TatsuyaM2667/SeoritsuOS)の src/cmd/ame-lyrics.zig から生成。直すときは SeoritsuOS の方を直す
const std = @import("std");

pub fn build(b: *std.Build) void {
    const target = b.standardTargetOptions(.{});
    const optimize = b.standardOptimizeOption(.{});
    // ほかの Zig のプロジェクトからは b.dependency("ame-lyrics", …).module("ame-lyrics") で読める
    const lib = b.addModule("ame-lyrics", .{ .root_source_file = b.path("src/lib/lib.zig") });

    const exe = b.addExecutable(.{ .name = "ame-lyrics", .root_source_file = b.path("src/main.zig"), .target = target, .optimize = optimize });
    exe.root_module.addImport("ame_lib", lib);
    exe.linkLibC();
    b.installArtifact(exe);

    const run = b.addRunArtifact(exe);
    if (b.args) |a| run.addArgs(a);
    b.step("run", "ame-lyrics を実行する").dependOn(&run.step);

    const t_main = b.addTest(.{ .root_source_file = b.path("src/main.zig"), .target = target, .optimize = optimize });
    t_main.root_module.addImport("ame_lib", lib);
    t_main.linkLibC();
    const t_lib = b.addTest(.{ .root_source_file = b.path("src/lib/lib.zig"), .target = target, .optimize = optimize });
    t_lib.linkLibC();
    const ts = b.step("test", "テスト");
    ts.dependOn(&b.addRunArtifact(t_main).step);
    ts.dependOn(&b.addRunArtifact(t_lib).step);
}
