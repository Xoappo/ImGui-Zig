const std = @import("std");
const zglfw = @import("zglfw");
const zopengl = @import("zopengl");
const zgui = @import("zgui");
const main_state = @import("structures/panel_structs.zig").State;
const panels = @import("menus/panel_menus.zig");

const window_title = "Xoapp Client";

const toast_duration: f64 = 2.5;
const toast_fade: f64 = 0.4;

pub fn showPopup(state: *main_state, msg: [:0]const u8) void {
    state.toast_msg = msg;
    state.toast_until = zglfw.getTime() + toast_duration;
}

fn drawToast(state: *main_state) void {
    const now = zglfw.getTime();
    if (now >= state.toast_until) return;

    const remaining = state.toast_until - now;
    const alpha: f32 = if (remaining < toast_fade) @floatCast(remaining / toast_fade) else 1.0;

    const disp = zgui.io.getDisplaySize();
    zgui.setNextWindowPos(.{
        .x = disp[0] * 0.5,
        .y = disp[1] - 24.0,
        .cond = .always,
        .pivot_x = 0.5,
        .pivot_y = 1.0,
    });
    zgui.setNextWindowBgAlpha(.{ .alpha = 0.85 * alpha });

    zgui.pushStyleColor4f(.{ .idx = .text, .c = .{ 1.0, 1.0, 1.0, alpha } });
    defer zgui.popStyleColor(.{});

    defer zgui.end();
    if (zgui.begin("##toast", .{ .flags = .{
        .no_title_bar = true,
        .no_resize = true,
        .no_move = true,
        .no_scrollbar = true,
        .no_collapse = true,
        .always_auto_resize = true,
        .no_saved_settings = true,
        .no_focus_on_appearing = true,
        .no_nav_inputs = true,
        .no_nav_focus = true,
        .no_mouse_inputs = true,
    } })) {
        zgui.text("{s}", .{state.toast_msg});
    }
}

pub fn applyTheme(index: i32) void {
    const style = zgui.getStyle();
    switch (index) {
        1 => style.setColorsBuiltin(.light),
        2 => style.setColorsBuiltin(.classic),
        else => style.setColorsBuiltin(.dark),
    }
}

pub fn main(init: std.process.Init) !void {
    const gpa = init.arena.allocator();

    try zglfw.init();
    defer zglfw.terminate();

    const gl_major = 4;
    const gl_minor = 0;
    zglfw.windowHint(.context_version_major, gl_major);
    zglfw.windowHint(.context_version_minor, gl_minor);
    zglfw.windowHint(.opengl_profile, .opengl_core_profile);
    zglfw.windowHint(.opengl_forward_compat, true);
    zglfw.windowHint(.client_api, .opengl_api);
    zglfw.windowHint(.doublebuffer, true);

    const window = try zglfw.Window.create(560, 380, window_title, null, null);
    defer window.destroy();
    window.setSizeLimits(420, 280, -1, -1);

    zglfw.makeContextCurrent(window);
    zglfw.swapInterval(1);

    try zopengl.loadCoreProfile(zglfw.getProcAddress, gl_major, gl_minor);
    const gl = zopengl.bindings;

    zgui.init(gpa);
    defer zgui.deinit();
    zgui.backend.init(window);
    defer zgui.backend.deinit();

    var state: main_state = .{};
    applyTheme(state.theme);

    while (!window.shouldClose()) {
        zglfw.pollEvents();

        if (window.getKey(.left_control) == .press and window.getKey(.q) == .press) {
            window.setShouldClose(true);
            continue;
        }

        //         const bg = [4]f32{ state.bg_color[0], state.bg_color[1], state.bg_color[2], 1.0 };
        //         gl.clearBufferfv(gl.COLOR, 0, &bg);

        const fb_size = window.getFramebufferSize();
        gl.viewport(0, 0, fb_size[0], fb_size[1]);

        zgui.backend.newFrame(@intCast(fb_size[0]), @intCast(fb_size[1]));

        panels.drawMainMenu(&state);
        drawToast(&state);

        zgui.backend.draw();
        window.swapBuffers();
    }
}
