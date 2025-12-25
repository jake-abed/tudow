const std = @import("std");
const stdout = std.fs.File.stdout();
const stdin = std.fs.File.stdin();
const fmt = std.fmt;
const commands = @import("commands.zig");
const CommandName = commands.CommandName;

pub fn main() !void {
    var arena = std.heap.ArenaAllocator.init(std.heap.page_allocator);
    defer arena.deinit();

    const allocator = arena.allocator();
    var threaded: std.Io.Threaded = .init(allocator);
    defer threaded.deinit();
    const io = threaded.io();

    const out_buf = try allocator.alloc(u8, 1024);
    const in_buf = try allocator.alloc(u8, 1024);
    const quit = "quit";

    while (true) {
        var stdin_reader = stdin.reader(io, in_buf);
        var in = &stdin_reader.interface;
        var stdout_writer = stdout.writer(out_buf);
        const out = &stdout_writer.interface;

        const input = try in.takeDelimiterExclusive('\n');
        if (std.mem.eql(u8, input, quit)) {
            break;
        }

        var spliterator = std.mem.splitAny(u8, input, " ");
        const arg_one = spliterator.first();

        const command_name = std.meta.stringToEnum(CommandName, arg_one) orelse CommandName.unknown;

        switch (command_name) {
            .fight => try out.print("Player chose fight\n", .{}),
            .help => try out.print("Only god can help you...\n", .{}),
            .player => try commands.player(&stdout_writer, &spliterator),
            .settings => try out.print("What settings?\n", .{}),
            else => try out.print("Oi, m8... that's not a command: {s}\n", .{input}),
        }

        try out.flush();
    }
}
