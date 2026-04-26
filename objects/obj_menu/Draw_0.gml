var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

layout_x = gui_w / 2;
layout_y = gui_h / 2;

var bw = sprite_get_width(spr_button) * button_scale;
var bh = sprite_get_height(spr_button) * button_scale;

var total = array_length(menu_items);
var offset = (total - 1) / 2;

// title
draw_set_color(c_white);
draw_set_halign(fa_center);
draw_text(layout_x, layout_y - 200, "VAMPIRE SURVIVOR CLONE");

// buttons
for (var i = 0; i < total; i++) {

    var item = menu_items[i];

    var pos_x = layout_x - bw / 2;
    var pos_y = layout_y + (i - offset) * button_spacing;

    var frame = item.sprite_frame;

    if (i == menu_index) {
        if (mouse_down) frame += 1;
        else frame += 1;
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