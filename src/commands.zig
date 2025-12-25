const std = @import("std");
const Writer = std.fs.File.Writer;

pub const CommandName = enum(u16) {
    help,
    fight,
    player,
    settings,
    unknown,
};

pub fn player(w: *Writer, args: *std.mem.SplitIterator(u8, std.mem.DelimiterType.any)) anyerror!void {
    const writer = &w.interface;
    const args2 = args.next() orelse "";
    return writer.print("You're a level one loser, m8! Second arg: {s}\n", .{args2});
}
