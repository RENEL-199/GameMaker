// Only deal damage if cooldown expired
if (other.damage_cooldown <= 0)
{
    other.hp -= 5;
    other.damage_cooldown = 30;

    // Knockback
    var dir = point_direction(x, y, other.x, other.y);
    other.x += lengthdir_x(10, dir);
    other.y += lengthdir_y(10, dir);

    // Screen flash feedback
    global.screen_shake = 4;
}
