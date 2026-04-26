var gw = display_get_gui_width();
var gh = display_get_gui_height();

// get player safely
var p = instance_find(obj_character, 0);
if (p == noone) exit;

// bar size
var bar_w = 320;
var bar_h = 14;

// position (bottom center)
var x1 = (gw / 2) - (bar_w / 2);
var y1 = gh - 60;

// prevent divide-by-zero
var ratio = 0;
if (p.xp_to_next > 0) {
    ratio = clamp(p.xp / p.xp_to_next, 0, 1);
}

// BACKGROUND
draw_set_color(c_black);
draw_rectangle(x1, y1, x1 + bar_w, y1 + bar_h, false);

// FILL (XP progress)
draw_set_color(c_aqua);
draw_rectangle(x1, y1, x1 + (bar_w * ratio), y1 + bar_h, false);

// BORDER
draw_set_color(c_white);
draw_rectangle(x1, y1, x1 + bar_w, y1 + bar_h, true);

// TEXT
draw_text(x1, y1 - 20,
    "LEVEL " + string(p.level) +
    "  XP: " + string(p.xp) + " / " + string(p.xp_to_next)
);