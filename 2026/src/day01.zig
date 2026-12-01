const std = @import("std");

pub fn part1(gpa: std.mem.Allocator, input: []const u8) !u64 {
    _ = gpa;
    var it = std.mem.tokenizeScalar(u8, input, '\n');
    var buf: [1000]u32 = @splat(0);
    while (it.next()) |line| {
        const n = try std.fmt.parseInt(u64, line, 10);
        buf[n] += 1;
    }

    var one: usize = 0;
    var two: usize = 1;
    var three: usize = 2;

    for (buf, 0..) |n, i| {
        var x = i;
        if (n > buf[one]) {
            const tmp = x;
            x = one;
            one = tmp;
        }
        if (n > buf[two]) {
            const tmp = x;
            x = two;
            two = tmp;

        }
        if (n > buf[three]) {
            const tmp = x;
            x = three;
            three = tmp;
        }
    }

    std.debug.print("{d} {d} {d}\n", .{ one, two, three });
    return one * two * three;
}

pub fn part2(gpa: std.mem.Allocator, input: []const u8) !u64 {
    _ = gpa;
    var it = std.mem.tokenizeScalar(u8, input, '\n');
    var buf: [1000]u32 = @splat(0);
    while (it.next()) |line| {
        const n = try std.fmt.parseInt(u64, line, 10);
        buf[n] -%= 1; // will overflow, but transform the min into a max problem
    }

    var top: [3]?usize = @splat(null);

    for (0..buf.len) |i| {
        var cand: ?usize = i;
        for (&top) |*slot| {
            const c = cand orelse break; // break after filling a slot
            if (slot.* == null or buf[c] > buf[slot.*.?]) std.mem.swap(?usize, &cand, slot);
        }
    }

    // std.debug.print("{d} {d} {d}\n", .{ top[0], top[1], top[2] });
    return top[0].? * top[1].? * top[2].?;
}
