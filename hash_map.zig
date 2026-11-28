const std = @import ("std");

const entry = struct {
    key: []const u8,
    value: u64,
    next: ?*entry, //can be nullable
    fn new_entry(k: []const u8, v: u64) entry {
        return entry{
            .key = k,
            .value = v,
            .next = null,
        };
    }
};

const table = struct {
    bucket: *[]entry,
    bucket_size: u64,
    size: u64,
};

pub fn main() !void {
    const ne = entry.new_entry("hash", 17);
    std.debug.print("{s} and {d}\n", .{ne.key, ne.value});
}
