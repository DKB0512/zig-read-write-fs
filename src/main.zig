const read_fs = @import("read.zig");

pub fn main() !void {
    try read_fs.generalAllocReadFS("/home/dokob/Desktop/zig-read-write-fs/.gitignore");

    try read_fs.preAllocatedBuffer("./dummy.txt");
}
