// get screen size
var gw = display_get_gui_width();
var gh = display_get_gui_height();

// get player
var p = instance_find(obj_character, 0);
if (p == noone) exit;

// bar settings
var bar_w = 300;
var bar_h = 12;

var x1 = (gw - bar_w) / 2;
var y1 = gh - 40;

// XP ratio
var ratio = p.xp / p.xp_to_next;

// BACKGROUND
draw_set_color(c_black);
draw_rectangle(x1, y1, x1 + bar_w, y1 + bar_h, false);

// FILL
draw_set_color(c_aqua);
draw_rectangle(x1, y1, x1 + (bar_w * ratio), y1 + bar_h, false);

// BORDER TEXT
draw_set_color(c_white);
draw_text(x1, y1 - 18, "Level " + string(p.level));