const std = @import("std");

pub fn main() !void {
    //let's read the file
    //let first get out GPA
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();
    const malloc = gpa.allocator();
    //then...
    const file = try std.fs.cwd().openFile("test_file.c", .{ .mode = .read_only });
    defer file.close();
    //get file size
    const fd_size = try file.getEndPos();
    //allocate a buffer for it
    var buffer = malloc.alloc(u8, fd_size);
    defer buffer.free(); //free memory
    _ = try file.readAll(&buffer);
    std.debug.print("File Content: {s}\n", .{buffer});
}
