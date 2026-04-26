var gui_w = display_get_gui_width();
var gui_h = display_get_gui_height();

var center_x = gui_w / 2;
var center_y = gui_h / 2;

draw_set_halign(fa_center);
draw_set_color(c_white);

// title
draw_text(center_x, 80, "SELECT YOUR CHARACTER");

// spacing
var spacing = 200;
var total = array_length(characters);
var offset = (total - 1) / 2;

// draw characters
for (var i = 0; i < total; i++) {

    var char = characters[i];

    var pos_x = center_x + (i - offset) * spacing;
    var pos_y = center_y;

    var scale = 4;

    // highlight selected
    if (i == selected_index) {
        draw_set_color(c_yellow);
    } else {
        draw_set_color(c_white);
    }

    draw_sprite_ext(char.sprite, 0, pos_x, pos_y, scale, scale, 0, c_white, 1);

    // name
    draw_text(pos_x, pos_y + 80, char.name);
}

// draw stats of selected character
var selected = characters[selected_index];

draw_set_color(c_white);
draw_text(center_x, center_y + 180,
    "HP: " + string(selected.hp) +
    "  SPD: " + string(selected.speed) +
    "  ATK: " + string(selected.attack)
);

// instruction
draw_text(center_x, gui_h - 50, "← → to choose | ENTER to start");