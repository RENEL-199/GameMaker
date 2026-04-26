other.hp -= 5;


var dir = point_direction(x, y, other.x, other.y);
other.x += lengthdir_x(10, dir);
other.y += lengthdir_y(10, dir);

if (other.damage_cooldown <= 0)
{
    other.hp -= 5;
    other.damage_cooldown = 30; // half second if room_speed = 60
}