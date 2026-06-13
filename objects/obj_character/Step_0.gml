// Movement input
var move_x = 0;
var move_y = 0;

if (keyboard_check(ord("D"))) move_x = 1;
if (keyboard_check(ord("A"))) move_x = -1;
if (keyboard_check(ord("S"))) move_y = 1;
if (keyboard_check(ord("W"))) move_y = -1;

// Normalize diagonal movement
var len = point_distance(0, 0, move_x, move_y);
if (len > 0) {
    move_x /= len;
    move_y /= len;
}

// Collision-safe movement
if (!place_meeting(x + move_x * movement_speed, y, obj_solid)) {
    x += move_x * movement_speed;
}
if (!place_meeting(x, y + move_y * movement_speed, obj_solid)) {
    y += move_y * movement_speed;
}

// Detect movement
var is_moving = (move_x != 0 || move_y != 0);

// Facing system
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

// Animation
if (is_moving) {
    animation_manager.play_animation("walk_" + facing);
} else {
    animation_manager.play_animation("idle_" + facing);
}

// Skill-based projectiles
for (var i = 0; i < array_length(skills); i++) {
    var s = skills[i];

    if (!is_struct(s)) continue;
    if (!variable_struct_exists(s, "speed")) continue;
    if (!variable_struct_exists(s, "damage")) continue;

    if (s.timer > 0) {
        s.timer--;
        skills[i].timer = s.timer;
    } else {
        if (s.object != undefined) {
            shoot_at_nearest_enemy(s.object, s.speed, s.damage);
        }
        skills[i].timer = s.cooldown;
    }
}

// Death
if (hp <= 0) instance_destroy();

// Damage cooldown
if (damage_cooldown > 0) damage_cooldown--;

// Level up check
if (xp >= xp_to_next) {
    xp -= xp_to_next;
    level++;
    xp_to_next = floor(xp_to_next * 1.5);

    state = "levelup";
    instance_create_layer(x, y, "Instances_1", obj_levelup);
}
