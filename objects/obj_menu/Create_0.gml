menu_index = -1;

// Layout
layout_x = display_get_width() / 2;
layout_y = display_get_height() / 2;

button_scale = 5;
button_spacing = 110;

mouse_down = false;

// Title animation
title_wave = 0;

// Menu data
menu_items = [
    { action: "start", sprite_frame: 0 },
    { action: "options", sprite_frame: 2 },
    { action: "exit", sprite_frame: 4 }
];
