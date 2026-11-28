const std = @import ("std");

//entry struct with constructor
const entry = struct {
    key: []const u8,
    value: u64,
    next: ?*entry, //can be nullable
    fn new_entry(alloc: std.mem.Allocator, k: []const u8, v: u64) !*entry {
        const ne = try alloc.create(entry);
        ne.* = .{
            .key = k,
            .value = v,
            .next = null,
        };
        return ne;
    }
};

const table = struct {
    bucket: []?*entry,
    bucket_size: u64,
    size: u64,
    fn new_table(tab: u64) table {
        var nt: table = undefined;
        nt.size = 0;
        nt.bucket_size = tab; 
        return nt;
    }
};

pub fn main() !void {
    //create the allocator
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const malloc = gpa.allocator();
    //now that we have the allocator, we can now create new entries
    const entry1 = entry.new_entry(malloc, "Rhema", 17);
    defer malloc.free(entry1);
    std.debug.print("Value: {s} and key: {d}\n",
        .{entry1.key, entry1.value});
}
