


if (!variable_global_exists("selected_character")) exit;

var char = global.selected_character;

if (char.name == "Airbender") {
    instance_create_layer(room_width/2, room_height/2, "Instances_1", obj_airbender);
}
else if (char.name == "Mage") {
    instance_create_layer(room_width/2, room_height/2, "Instances_1", obj_character);
}