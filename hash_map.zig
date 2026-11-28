const std = @import ("std");

const entry = struct {
    key: []const u8,
    value: u64,
    next: ?*entry, //can be nullable
};

const table = struct {
    bucket: *[]entry,
    bucket_size: u64,
    size: u64,
};

pub fn main() !void {
    std.debug.print("", .{}); 
}
