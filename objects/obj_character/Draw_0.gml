draw_self();

// Health bar settings
var bar_width = 28;
var bar_height = 3;

// Position (under character)
var bx = x - bar_width / 2;
var by = y + 8;

// Background (dark)
draw_set_color(make_color_rgb(30, 10, 10));
draw_rectangle(bx - 1, by - 1, bx + bar_width + 1, by + bar_height + 1, false);

// HP fill with color gradient
var hp_ratio = clamp(hp / max_hp, 0, 1);
var bar_color = merge_color(c_red, c_lime, hp_ratio);
draw_set_color(bar_color);
draw_rectangle(bx, by, bx + (bar_width * hp_ratio), by + bar_height, false);

// Shine effect
draw_set_alpha(0.3);
draw_set_color(c_white);
draw_rectangle(bx, by, bx + (bar_width * hp_ratio), by + bar_height/2, false);
draw_set_alpha(1);
