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
    const buffer = try malloc.alloc(u8, fd_size);
    defer malloc.free(buffer); //free memory
    _ = try file.readAll(buffer);
    std.debug.print("File Content:\n {s}", .{buffer});
}
