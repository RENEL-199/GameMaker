// find player
if (target == noone) {
    target = instance_nearest(x, y, obj_character);
}

// move toward player
if (target != noone) {
    var dir = point_direction(x, y, target.x, target.y);
    x += lengthdir_x(move_speed, dir);
    y += lengthdir_y(move_speed, dir);
}

// pickup
if (place_meeting(x, y, target)) {
    with (target) {
        xp += other.xp_value;
    }
    instance_destroy();
}