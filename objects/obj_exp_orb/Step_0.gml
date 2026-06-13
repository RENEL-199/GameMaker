// Find player
if (target == noone || !instance_exists(target)) {
    target = instance_nearest(x, y, obj_character);
}

if (target == noone) exit;

var dist = point_distance(x, y, target.x, target.y);

// Wobble when idle
wobble += 5;
if (dist > attract_range) {
    y += sin(degtorad(wobble)) * 0.3;
} else {
    // Accelerate toward player when in range
    move_speed = min(move_speed + 0.3, max_speed);

    var dir = point_direction(x, y, target.x, target.y);
    x += lengthdir_x(move_speed, dir);
    y += lengthdir_y(move_speed, dir);
}

// Pickup
if (dist < 8) {
    with (target) {
        xp += other.xp_value;
    }
    instance_destroy();
}
