const std = @import("std");
const panels = @import("../menus/panel_menus.zig");

pub const State = struct {
    selected: usize = 0,
    name_buf: [64:0]u8 = std.mem.zeroes([64:0]u8),

    theme: i32 = 0, // 0 = dark, 1 = light, 2 = classic

    blur: bool = false,
    opacity: f32 = 0.40,

    aimbot_rage: bool = false,
    aimbot_legit: bool = false,
    aimbot_neck: bool = false,
    aimfov: i32 = 0,

    esp_name: bool = false,
    esp_box: bool = false,
    esp_skeleton: bool = false,
    esp_line: bool = false,

    esp_color: [3]f32 = .{ 0.12, 0.14, 0.16 },

    toast_msg: [:0]const u8 = "",
    toast_until: f64 = 0.0,
};

pub const Category = struct {
    name: [:0]const u8,
    draw: *const fn (*State) void,
};

pub const categories = [_]Category{
    .{ .name = "Aimbot", .draw = panels.drawAim },
    .{ .name = "Visual", .draw = panels.drawVisual },
    .{ .name = "Appareance", .draw = panels.drawAppareance },
};
