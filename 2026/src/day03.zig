const std = @import("std");

const N = 1000;

var array: [1000][1000]bool = undefined;

fn read(input: []const u8) usize {
    var i: usize = 0;
    var j: usize = 0;
    for (input) |char| {
        switch (char) {
            '#' => {
                array[i][j] = true;
                j += 1;
            },
            '.' => {
                array[i][j] = false;
                j += 1;
            },
            '\n' => {
                i += 1;
                j = 0;
            },
            else => break,
        }
    }
    return i;
}

pub fn part1(gpa: std.mem.Allocator, input: []const u8) !u64 {
    _ = gpa;
    const size = read(input);
    var square_count: u64 = 0;
    for (0..size -| 1) |x| {
        for (0..size -| 1) |y| {
            if (array[x][y]) {
                const to_cover = size -| 1 -| @max(x, y);
                for (1..to_cover + 1) |i| {
                    if (array[x + i][y] and array[x][y + i] and array[x + i][y + i]) {
                        // std.debug.print("{d} {d}\n", .{ x, y });
                        square_count += 1;
                    }
                }
            }
        }
    }
    return square_count;
}

pub fn get_rotated(x: usize, y: usize, size: usize) u64 {
    var square_count: u64 = 0;
    for (1..x + 1) |i| {
        for (0..y + 1) |j| {
            if (x < i or y < j or !array[x - i][y - j]) continue;
            if (x < j or y >= size - i or !array[x - j][y + i]) continue;
            if (x < i + j or y + i >= size + j or !array[x - i - j][y + i - j]) continue;
            square_count += 1;
        }
    }
    return square_count;
}

pub fn part2(gpa: std.mem.Allocator, input: []const u8) !u64 {
    _ = gpa;
    const size = read(input);
    var square_count: u64 = 0;
    for (0..size) |x| {
        for (0..size) |y| {
            if (!array[x][y]) continue;
            const foo = get_rotated(x, y, size);
            square_count += foo;
        }
    }
    return square_count;
}
