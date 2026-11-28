const std = @import("std");

pub fn main() !void {
    //let's read the file
    const file = try std.fs.cwd().openFile("test_file.c", .{ .mode = .read_only });
    defer file.close();
    //get file size
    const fd_size = try file.getEndPos();
    //allocate a buffer for it
    var buffer: [fd_size]u8 = undefined;
    _ = try file.readAll(&buffer);
    std.debug.print("File Content: {s}\n", .{buffer});
}
