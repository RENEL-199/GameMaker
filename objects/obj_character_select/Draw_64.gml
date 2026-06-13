var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var center_x = gui_w / 2;
var center_y = gui_h / 2;

// Background
draw_set_color(c_black);
draw_set_alpha(0.7);
draw_rectangle(0, 0, gui_w, gui_h, false);
draw_set_alpha(1);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Title with glow
draw_set_color(c_yellow);
draw_text(center_x, 70, "CHOOSE YOUR HERO");
draw_set_color(c_white);
draw_text(center_x, 70, "CHOOSE YOUR HERO");

// Character cards
var spacing = 220;
var total = array_length(characters);
var card_offset = (total - 1) / 2;

// Floating animation
hover_offset += 0.06 * hover_dir;
if (abs(hover_offset) > 3) hover_dir *= -1;

for (var i = 0; i < total; i++) {

    var char = characters[i];

    var pos_x = center_x + (i - card_offset) * spacing;
    var pos_y = center_y - 20;

    var scale = 4;
    var float_y = 0;

    // Selected card gets float animation and highlight
    if (i == selected_index) {
        float_y = hover_offset;

        // Selection box glow
        draw_set_alpha(0.2);
        draw_set_color(c_yellow);
        draw_rectangle(pos_x - 50, pos_y - 60, pos_x + 50, pos_y + 60, false);
        draw_set_alpha(1);

        // Border
        draw_set_color(c_yellow);
        draw_rectangle(pos_x - 50, pos_y - 60, pos_x + 50, pos_y + 60, true);
    }

    // Draw character sprite
    draw_sprite_ext(char.sprite, 0, pos_x, pos_y + float_y, scale, scale, 0, c_white, 1);

    // Name
    if (i == selected_index) {
        draw_set_color(c_yellow);
    } else {
        draw_set_color(c_gray);
    }
    draw_text(pos_x, pos_y + 80, char.name);
}

// Stats panel for selected character
var selected = characters[selected_index];
var stat_y = center_y + 140;

draw_set_color(c_dkgray);
draw_set_alpha(0.6);
draw_rectangle(center_x - 160, stat_y - 10, center_x + 160, stat_y + 60, false);
draw_set_alpha(1);

draw_set_color(c_white);
draw_text(center_x, stat_y + 5, "HP: " + string(selected.hp));

draw_set_color(c_aqua);
draw_text(center_x, stat_y + 25, "SPD: " + string(selected.speed) + "  ATK: " + string(selected.attack));

draw_set_color(c_lime);
draw_text(center_x, stat_y + 45, "Skill: " + string(selected.starting_skill));

// Controls hint
draw_set_color(c_gray);
draw_text(center_x, gui_h - 40, "[<] [>] Choose  |  [ENTER] Start");

draw_set_valign(fa_top);
