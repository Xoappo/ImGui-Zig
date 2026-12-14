const zgui = @import("zgui");
const main = @import("../main.zig");

const structures = @import("../structures/panel_structs.zig");
const main_state = structures.State;
const categories = structures.categories;

pub fn drawMainMenu(state: *main_state) void {
    const disp = zgui.io.getDisplaySize();

    zgui.setNextWindowPos(.{ .x = 0.0, .y = 0.0, .cond = .always });
    zgui.setNextWindowSize(.{ .w = disp[0], .h = disp[1], .cond = .always });

    var panel = zgui.getStyle().getColor(.window_bg);
    panel[3] = if (state.blur) state.opacity else 1.0;

    zgui.pushStyleColor4f(.{ .idx = .window_bg, .c = panel });
    defer zgui.popStyleColor(.{});

    defer zgui.end();
    if (!zgui.begin("Xoapp Client", .{ .flags = .{
        .no_title_bar = true,
        .no_resize = true,
        .no_move = true,
        .no_collapse = true,
        .no_saved_settings = true,
        .no_bring_to_front_on_focus = true,
    } })) return;

    // zgui.text("Xoapp Client", .{});
    zgui.separator();

    if (zgui.beginChild("categories", .{ .w = 140.0, .h = 0.0, .child_flags = .{ .border = true } })) {
        for (categories, 0..) |cat, i| {
            if (zgui.selectable(cat.name, .{ .selected = state.selected == i })) {
                state.selected = i;
            }
        }
    }

    zgui.endChild();
    zgui.sameLine(.{});

    if (zgui.beginChild("content", .{ .w = 0.0, .h = 0.0 })) {
        categories[state.selected].draw(state);
    }
    zgui.endChild();
}

pub fn drawAim(state: *main_state) void {
    if (zgui.checkbox("Aimbot Rage", .{ .v = &state.aimbot_rage }) and state.aimbot_rage) {
        main.showPopup(state, "Aimbot Rage Successfully Enabled");
    }

    if (zgui.checkbox("Aimbot Legit", .{ .v = &state.aimbot_legit }) and state.aimbot_legit) {
        main.showPopup(state, "Aimbot Legit Successfully Enabled");
    }

    if (zgui.checkbox("Aimbot Neck", .{ .v = &state.aimbot_neck }) and state.aimbot_neck) {
        main.showPopup(state, "Aimbot Neck Successfully Enabled");
    }

    zgui.separatorText(" ");
    _ = zgui.combo("Aimbot Focus", .{
        .current_item = &state.theme,
        .items_separated_by_zeros = "Head\x00Neck\x00Body\x00",
    });

    _ = zgui.sliderInt("AimFov", .{ .v = &state.aimfov, .min = 0, .max = 200 });
}

pub fn drawVisual(state: *main_state) void {
    if (zgui.checkbox("ESP Name", .{ .v = &state.esp_name }) and state.esp_name) {
        main.showPopup(state, "ESP Name Successfully Enabled");
    }

    if (zgui.checkbox("ESP Box", .{ .v = &state.esp_box }) and state.esp_box) {
        main.showPopup(state, "ESP Box Successfully Enabled");
    }

    if (zgui.checkbox("ESP Skeleton", .{ .v = &state.esp_skeleton }) and state.esp_skeleton) {
        main.showPopup(state, "ESP Skeleton Successfully Enabled");
    }

    if (zgui.checkbox("ESP Line", .{ .v = &state.esp_line }) and state.esp_line) {
        main.showPopup(state, "ESP Line Successfully Enabled");
    }

    zgui.separatorText("ESP Color");
    _ = zgui.colorEdit3("Color", .{ .col = &state.esp_color });
}

pub fn drawAppareance(state: *main_state) void {
    if (zgui.combo("Theme", .{ .current_item = &state.theme, .items_separated_by_zeros = "Darker\x00White\x00Classic\x00" })) {
        main.applyTheme(state.theme);
    }

    _ = zgui.checkbox("Blur", .{ .v = &state.blur });

    if (state.blur) {
        _ = zgui.sliderFloat("Opacity", .{ .v = &state.opacity, .min = 0.2, .max = 1.0 });
    }
}
