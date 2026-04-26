// INPUT (SAFE + CLEAN)


var move_x = 0;
var move_y = 0;

if (keyboard_check(ord("D"))) move_x = 1;
if (keyboard_check(ord("A"))) move_x = -1;

if (keyboard_check(ord("S"))) move_y = 1;
if (keyboard_check(ord("W"))) move_y = -1;

// normalize diagonal movement
var len = point_distance(0, 0, move_x, move_y);
if (len > 0) {
    move_x /= len;
    move_y /= len;
}

// MOVE X (collision safe)
if (!place_meeting(x + move_x * movement_speed, y, obj_solid)) {
    x += move_x * movement_speed;
}

// MOVE Y (collision safe)
if (!place_meeting(x, y + move_y * movement_speed, obj_solid)) {
    y += move_y * movement_speed;
}

// detect movement
var is_moving = (move_x != 0 || move_y != 0);

// FACING SYSTEM
if (is_moving) {
    if (move_x > 0 && move_y > 0) facing = "rightdown";
    else if (move_x > 0 && move_y < 0) facing = "rightup";
    else if (move_x < 0 && move_y < 0) facing = "upleft";
    else if (move_x < 0 && move_y > 0) facing = "leftdown";
    else if (move_x > 0) facing = "right";
    else if (move_x < 0) facing = "left";
    else if (move_y > 0) facing = "down";
    else if (move_y < 0) facing = "up";
}

// ANIMATION
if (is_moving) {
    animation_manager.play_animation("walk_" + facing);
} else {
    animation_manager.play_animation("idle_" + facing);
}

// PROJECTILES
shoot_at_nearest_enemy(obj_magic_orb, 0.9, 5, mgcorb_cooldown, "mgcorb_timer");
shoot_at_nearest_enemy(obj_red, 1, 2, red_cooldown, "red_timer");

// DEATH
if (hp <= 0) instance_destroy();

// DAMAGE COOLDOWN
if (damage_cooldown > 0) damage_cooldown--;