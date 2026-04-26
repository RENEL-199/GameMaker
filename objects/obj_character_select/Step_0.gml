var total = array_length(characters);

// move selection
if (keyboard_check_pressed(vk_right)) {
    selected_index++;
}
if (keyboard_check_pressed(vk_left)) {
    selected_index--;
}

// wrap around
if (selected_index >= total) selected_index = 0;
if (selected_index < 0) selected_index = total - 1;

// confirm selection
if (keyboard_check_pressed(vk_enter)) {

    global.selected_character = characters[selected_index];

    room_goto(Room1);
}