var gw = display_get_gui_width();
var gh = display_get_gui_height();

// Get player safely
var p = instance_find(obj_character, 0);
if (p == noone) exit;

// ===================== XP BAR (bottom center) =====================
var bar_w = 320;
var bar_h = 14;
var x1 = (gw / 2) - (bar_w / 2);
var y1 = gh - 50;

// Prevent divide-by-zero
var ratio = 0;
if (p.xp_to_next > 0) {
    ratio = clamp(p.xp / p.xp_to_next, 0, 1);
}

// Background (dark)
draw_set_color(make_color_rgb(20, 20, 30));
draw_rectangle(x1, y1, x1 + bar_w, y1 + bar_h, false);

// Fill (gradient cyan)
var fill_w = bar_w * ratio;
draw_set_color(make_color_rgb(0, 180, 255));
draw_rectangle(x1, y1, x1 + fill_w, y1 + bar_h, false);

// Shine highlight on filled portion
draw_set_alpha(0.3);
draw_set_color(c_white);
draw_rectangle(x1, y1, x1 + fill_w, y1 + bar_h/2, false);
draw_set_alpha(1);

// Border
draw_set_color(make_color_rgb(60, 60, 80));
draw_rectangle(x1, y1, x1 + bar_w, y1 + bar_h, true);

// Level text
draw_set_halign(fa_center);
draw_set_color(c_white);
draw_text(gw/2, y1 - 18, "LV " + string(p.level) + "  |  " + string(p.xp) + " / " + string(p.xp_to_next) + " XP");

// ===================== HP BAR (top left) =====================
var hp_w = 160;
var hp_h = 10;
var hx = 20;
var hy = 20;

var hp_ratio = clamp(p.hp / p.max_hp, 0, 1);

// BG
draw_set_color(make_color_rgb(40, 10, 10));
draw_rectangle(hx, hy, hx + hp_w, hy + hp_h, false);

// HP fill (red to green gradient based on health)
var hp_color = merge_color(c_red, c_lime, hp_ratio);
draw_set_color(hp_color);
draw_rectangle(hx, hy, hx + hp_w * hp_ratio, hy + hp_h, false);

// Shine
draw_set_alpha(0.2);
draw_set_color(c_white);
draw_rectangle(hx, hy, hx + hp_w * hp_ratio, hy + hp_h/2, false);
draw_set_alpha(1);

// Border
draw_set_color(make_color_rgb(80, 30, 30));
draw_rectangle(hx, hy, hx + hp_w, hy + hp_h, true);

// HP text
draw_set_halign(fa_left);
draw_set_color(c_white);
draw_text(hx, hy - 16, string(p.hp) + " / " + string(p.max_hp));

// ===================== KILL TIMER (top right) =====================
draw_set_halign(fa_right);
draw_set_color(c_ltgray);
var minutes = floor((current_time / 1000) / 60) mod 60;
var seconds = floor(current_time / 1000) mod 60;
draw_text(gw - 20, 20, string(minutes) + ":" + (seconds < 10 ? "0" : "") + string(seconds));

draw_set_halign(fa_left);
