const std = @import ("std");

//create hash function
fn hash(key: []const u8, size: u64) u64 {
    //static assert
    std.debug.assert(size > 0);
    var hashval: u64 = 0;
    //loop through string and hash
    for (key) |c| {
        //fix
        hashval = hashval *% 32 +% c;
    }
    return hashval % size;
}

//entry struct with constructor
const entry = struct {
    key: []const u8,
    value: u64,
    next: ?*entry, //can be nullable
    fn new_entry(alloc: std.mem.Allocator, k: []const u8, v: u64) !*entry {
        //allocate one entry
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
        //free each entry:
        for (self.bucket) |head| {
            var cur = head;
            while (cur) |e| {
                const next = e.next;
                alloc.destroy(e);
                cur = next;
            }
        }
        //we will just free the array for now
        alloc.free(self.bucket);
        alloc.destroy(self); //and free itself, since it'su
                             //also on the heap
    }
    //insert/put/add function
    fn map_put(self: *table, a: std.mem.Allocator, k: []const u8, v: u64) !void {
        const hval: usize = @intCast(hash(k, self.bucket_size));
        var found = self.bucket[hval];
        while (found) |e| : (found = found.?.next) {
            if (std.mem.eql(u8, e.key, k)) {
                e.value = v;
                return;
            }
        }
        //else if was not found...
        //we create a new entry
        const ne = try entry.new_entry(a, k, v);
        ne.next = self.bucket[hval];
        self.bucket[hval] = ne;
        self.size += 1;
    }
};

pub fn main() !void {
    //create the allocator
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const malloc = gpa.allocator();
    //now we start the table initialization
    const mymap = try table.new_table(malloc, 2);
    defer mymap.detable(malloc);

    //okay now let's work with the hashmap
    //create 2 new entries and insert them in the map
    //due to collisions there is a high chance only one of
    //them got into the bucket.
    try mymap.map_put(malloc, "Rhema", 17);
    try mymap.map_put(malloc, "Frank", 14);
}
