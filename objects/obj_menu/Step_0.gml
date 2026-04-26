

var bw = sprite_get_width(spr_button) * button_scale;
var bh = sprite_get_height(spr_button) * button_scale;

var total = array_length(menu_items);

// reset hover
menu_index = -1;

var mx = mouse_x;
var my = mouse_y;

// proper centering offset
var offset = (total - 1) / 2;

// loop buttons
for (var i = 0; i < total; i++) {

    var item = menu_items[i];

    var pos_x = layout_x - bw / 2;
    var pos_y = layout_y + (i - offset) * button_spacing;

    // hover check
    if (point_in_rectangle(mx, my, pos_x, pos_y, pos_x + bw, pos_y + bh)) {
        menu_index = i;

        if (mouse_check_button_pressed(mb_left)) {

            switch (item.action) {

                case "start":
                    room_goto(Room1);
                    break;

                case "options":
                    room_goto(r_character_select);
                    break;

                case "exit":
                    game_end();
                    break;
            }
        }
    }
}

// mouse hold state
mouse_down = mouse_check_button(mb_left);