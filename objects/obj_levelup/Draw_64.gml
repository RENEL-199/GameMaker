var gw = display_get_gui_width();
var gh = display_get_gui_height();

draw_set_color(c_black);
draw_rectangle(0, 0, gw, gh, false);

draw_set_halign(fa_center);
draw_set_color(c_white);

draw_text(gw/2, 100, "LEVEL UP - CHOOSE AN UPGRADE");

var start_y = gh/2;

for (var i = 0; i < array_length(choices); i++) {

    if (i == selected) draw_set_color(c_yellow);
    else draw_set_color(c_white);

    draw_text(gw/2, start_y + i * 40,
        string(choices[i].type) + ": " + string(choices[i].name)
    );
}