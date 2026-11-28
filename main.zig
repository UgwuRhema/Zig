const std = @import("std");

pub fn main() !void {
    //okay i want to perform file operations
    var fd = try std.fs.cwd().createFileZ("test_file.c", .{ .read = true });
    defer fd.close(); //on exit of this function
    _ = try fd.writeAll("#include <stdio.h>\n");
    _ = try fd.writeAll("int main(int argc, char **argv) {\n");
    _ = try fd.writeAll("\tprintf(\"Hello World\");\n\treturn 0;");
    _ = try fd.writeAll("\n}\n");
}
