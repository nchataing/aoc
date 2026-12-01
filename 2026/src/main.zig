const std = @import("std");

/// Each day exposes `part1` / `part2`: fn (Allocator, input []const u8) !u64
const days = [_]type{
    @import("day01.zig"), @import("day02.zig"), @import("day03.zig"),
    @import("day04.zig"), @import("day05.zig"), @import("day06.zig"),
    @import("day07.zig"), @import("day08.zig"), @import("day09.zig"),
    @import("day10.zig"), @import("day11.zig"), @import("day12.zig"),
};

pub fn main(init: std.process.Init) !void {
    const gpa = init.gpa;
    const io = init.io;
    const args = try init.minimal.args.toSlice(init.arena.allocator());

    if (args.len != 4) {
        std.log.err("usage: aoc <dd> <1|2> <input>", .{});
        std.process.exit(2);
    }
    const day = std.fmt.parseInt(usize, args[1], 10) catch 0;
    if (day < 1 or day > days.len) {
        std.log.err("day must be 01..12", .{});
        std.process.exit(2);
    }
    const part = std.fmt.parseInt(u8, args[2], 10) catch 0;
    if (part != 1 and part != 2) {
        std.log.err("part must be 1 or 2", .{});
        std.process.exit(2);
    }

    const input = try std.Io.Dir.cwd().readFileAlloc(io, args[3], gpa, .limited(1 << 28));
    defer gpa.free(input);

    const answer = switch (day - 1) {
        inline 0...days.len - 1 => |i| if (part == 1)
            try days[i].part1(gpa, input)
        else
            try days[i].part2(gpa, input),
        else => unreachable,
    };

    var buf: [64]u8 = undefined;
    var w = std.Io.File.stdout().writer(io, &buf);
    try w.interface.print("{d}\n", .{answer});
    try w.interface.flush();
}

test {
    std.testing.refAllDecls(@This());
}
