const std = @import ("std");

//create hash function
fn hash(key: []const u8, size: u64) u64 {
    var hashval: u64 = 0;
    //loop through string and hash
    for (key) |c| {
        hashval = c * 31 + hashval;
    }
    return hashval % size;
}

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
    fn new_table(alloc: std.mem.Allocator, tab: u64) !*table {
        const nt = try alloc.create(table);
        //set capacity
        nt.*.bucket_size = tab;
        nt.*.size = 0;
        //allocate the bucket
        nt.*.bucket = try alloc.alloc(?*entry, tab);
        //clear the bucket
        @memset(nt.*.bucket, null);
        return nt;
    }
    fn detable(self: *table, alloc: std.mem.Allocator) void {
        //we will just free the array for now
        alloc.free(self.bucket);
        alloc.destroy(self); //and free itself, since it's
                             //also on the heap
    }
};

pub fn main() !void {
    //create the allocator
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const malloc = gpa.allocator();
    //now we start the table initialization
    var mymap = try table.new_table(malloc, 2);
    defer mymap.detable(malloc); //free on function exit
    //let's test out
    const a = hash("Frint", 2);
    std.debug.print("{d}\n", .{a});
}
