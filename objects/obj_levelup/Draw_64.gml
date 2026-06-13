var gw = display_get_gui_width();
var gh = display_get_gui_height();

// Darken background
draw_set_color(c_black);
draw_set_alpha(0.75);
draw_rectangle(0, 0, gw, gh, false);
draw_set_alpha(1);

draw_set_halign(fa_center);
draw_set_valign(fa_middle);

// Title glow
draw_set_color(c_yellow);
draw_text(gw/2, 80, "LEVEL UP!");
draw_set_color(c_white);
draw_text(gw/2 + 1, 81, "LEVEL UP!");

// Subtitle
draw_set_color(c_gray);
draw_text(gw/2, 110, "Choose an upgrade");

// Choice cards
var card_w = 180;
var card_h = 80;
var start_y = gh/2 - (array_length(choices) * (card_h + 20)) / 2;

for (var i = 0; i < array_length(choices); i++) {

    var cx = gw/2;
    var cy = start_y + i * (card_h + 20);

    // Card background
    if (i == selected) {
        // Selected card - highlight
        draw_set_color(c_yellow);
        draw_set_alpha(0.3);
        draw_rectangle(cx - card_w, cy - card_h/2, cx + card_w, cy + card_h/2, false);
        draw_set_alpha(1);

        // Gold border
        draw_set_color(c_yellow);
        draw_rectangle(cx - card_w, cy - card_h/2, cx + card_w, cy + card_h/2, true);
    } else {
        // Unselected card
        draw_set_color(c_dkgray);
        draw_set_alpha(0.5);
        draw_rectangle(cx - card_w, cy - card_h/2, cx + card_w, cy + card_h/2, false);
        draw_set_alpha(1);

        draw_set_color(c_gray);
        draw_rectangle(cx - card_w, cy - card_h/2, cx + card_w, cy + card_h/2, true);
    }

    // Type label
    var type_str = string_upper(string(choices[i].type));
    if (i == selected) {
        draw_set_color(c_aqua);
    } else {
        draw_set_color(c_gray);
    }
    draw_text(cx, cy - 15, type_str);

    // Name
    if (i == selected) {
        draw_set_color(c_white);
    } else {
        draw_set_color(c_ltgray);
    }
    draw_text(cx, cy + 15, string(choices[i].name));
}

// Controls
draw_set_color(c_gray);
draw_text(gw/2, gh - 40, "[UP] [DOWN] Select  |  [ENTER] Confirm");

draw_set_valign(fa_top);
