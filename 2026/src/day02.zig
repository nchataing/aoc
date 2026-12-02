const std = @import("std");

pub fn cycle(letter: u8) ?u64 {
    return switch(letter) {
        'r' => 0,
        'o' => 1,
        'y' => 2,
        'g' => 3,
        'b' => 4,
        'v' => 5,
        else => null
    };
}

pub fn part1(gpa: std.mem.Allocator, input: []const u8) !u64 {
    _ = gpa;
    var distance: u64  = 0;
    var current: u64 = 0; // sitting at red at the start
    for (input) |letter| {
        const next = cycle(letter) orelse return distance;
        if (next == current) {
            distance += 6; // the cycle has length 6
        } else {
            distance += (6 + next - current) % 6;
            current = next;
        }

    }
    return distance;
}

pub fn part2(gpa: std.mem.Allocator, input: []const u8) !u64 {
    _ = gpa;
    return 25 + (input.len - 5 - 1) * 6; // note : -1 is there to remove the \n at the input end
}
