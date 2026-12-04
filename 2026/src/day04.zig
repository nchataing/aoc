const std = @import("std");

fn try_lineup(line: []const u8, pattern_len: usize) bool {
    var pattern: [4096]?u8 = @splat(null);
    for (line, 0..) |char, i| {
        if (line[i] == '?') continue;
        if (pattern[i % pattern_len] == null) {
            pattern[i % pattern_len] = char;
            continue;
        }
        if (pattern[i % pattern_len] != char) return false;
    }
    return true;
}

fn get_lined(line: []const u8) u64 {
    for (1..line.len + 1) |pattern_len| {
        if (try_lineup(line, pattern_len)) return pattern_len;
    }
    return 0;
}

pub fn part1(gpa: std.mem.Allocator, input: []const u8) !u64 {
    _ = gpa;
    var result: u64 = 0;
    var lines = std.mem.tokenizeScalar(u8, input, '\n');
    while (lines.next()) |line| {
        const line_res = get_lined(line);
        std.debug.print("{s} => {d}\n", .{ line, get_lined(line) });
        result += line_res;
    }
    return result;
}

pub fn part2(gpa: std.mem.Allocator, input: []const u8) !u64 {
    const storage = try gpa.alloc(u8, input.len);
    defer gpa.free(storage);

    var len: usize = 0;
    for (input) |c| {
        if (c == '\n') continue;
        // Also skip '\r' if the input uses CRLF line endings.
        storage[len] = c;
        len += 1;
    }
    return get_lined(storage[0..len]);
}
