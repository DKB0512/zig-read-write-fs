const std = @import("std");

pub fn generalAllocReadFS(path: []const u8) !void {
    var gpa = std.heap.GeneralPurposeAllocator(.{}){};
    defer _ = gpa.deinit();

    const allocator = gpa.allocator();

    const file_content = try std.fs.cwd().readFileAlloc(allocator, path, std.math.maxInt(usize));
    defer allocator.free(file_content);

    std.debug.print("{s}\n", .{file_content});
}

pub fn preAllocatedBuffer(path: []const u8) !void {
    var buffer: [1024]u8 = undefined;
    const file_slice = try std.fs.cwd().readFile(path, &buffer);

    // Error Handling for readFile
    // const file_slice = std.fs.cwd().readFile(path, &buffer) catch |err| {
    //     switch (err) {
    //         error.FileNotFound => {
    //             std.debug.print("File not found at path {s}\n", .{path});
    //         },
    //         else => {
    //             std.debug.print("Error {s}\n", .{@errorName(err)});
    //         },
    //     }
    //     return;
    // };

    std.debug.print("{s}\n", .{file_slice});
}
