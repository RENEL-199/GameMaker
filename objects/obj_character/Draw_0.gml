


draw_self();


// Health bar settings
var bar_width = 24;
var bar_height = 2;

// Position (under character)
var bx = x - bar_width / 2;
var by = y + 5;

// Background (red)
draw_set_color(c_red);
draw_rectangle(bx, by, bx + bar_width, by + bar_height, false);

// Foreground (green, based on hp)
var hp_ratio = hp / max_hp;
draw_set_color(c_green);
draw_rectangle(bx, by, bx + (bar_width * hp_ratio), by + bar_height, false);