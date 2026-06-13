var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

layout_x = gui_w / 2;
layout_y = gui_h / 2;

var bw = sprite_get_width(spr_button) * button_scale;
var bh = sprite_get_height(spr_button) * button_scale;

var total = array_length(menu_items);
var offset = (total - 1) / 2;

// Dark overlay background
draw_set_alpha(0.4);
draw_set_color(c_black);
draw_rectangle(0, 0, gui_w, gui_h, false);
draw_set_alpha(1);

// Animated title
title_wave += 0.05;
draw_set_halign(fa_center);
draw_set_valign(fa_middle);

var title = "APOCALYPSE";
var title_y = layout_y - 180;

// Draw title with wave effect per character
for (var c = 0; c < string_length(title); c++) {
    var ch = string_char_at(title, c + 1);
    var wave_y = sin(title_wave + c * 0.4) * 4;
    var char_x = layout_x + (c - string_length(title) / 2) * 28;

    // Shadow
    draw_set_color(c_maroon);
    draw_text_ext(char_x + 2, title_y + wave_y + 2, ch, -1, -1);

    // Main text
    draw_set_color(c_red);
    draw_text_ext(char_x, title_y + wave_y, ch, -1, -1);
}

// Subtitle
draw_set_color(c_gray);
draw_text(layout_x, title_y + 40, "Survive the end of days");

// Buttons
for (var i = 0; i < total; i++) {

    var item = menu_items[i];

    var pos_x = layout_x - bw / 2;
    var pos_y = layout_y + (i - offset) * button_spacing;

    var frame = item.sprite_frame;

    if (i == menu_index) {
        frame += 1;
    }

    // Button hover glow effect
    if (i == menu_index) {
        draw_set_alpha(0.3);
        draw_set_color(c_yellow);
        draw_rectangle(pos_x - 4, pos_y - 4, pos_x + bw + 4, pos_y + bh + 4, false);
        draw_set_alpha(1);
    }

    draw_sprite_ext(
        spr_button,
        frame,
        pos_x,
        pos_y,
        button_scale,
        button_scale,
        0,
        c_white,
        1
    );
}

draw_set_valign(fa_top);
