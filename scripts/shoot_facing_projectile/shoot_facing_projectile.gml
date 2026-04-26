function shoot_facing_projectile(_x, _y, _facing, _proj, _speed, _damage)
{
    var dir = 0;

    switch (_facing)
    {
        case "right": dir = 0; break;
        case "rightdown": dir = 315; break;
        case "down": dir = 270; break;   // FIXED
        case "leftdown": dir = 225; break;
        case "left": dir = 180; break;
        case "upleft": dir = 135; break;
        case "up": dir = 90; break;      // FIXED
        case "rightup": dir = 45; break;
    }

    var spawn_dist = 12;
    var spawn_x = _x + lengthdir_x(spawn_dist, dir);
    var spawn_y = _y + lengthdir_y(spawn_dist, dir);

    var inst = instance_create_layer(spawn_x, spawn_y, "Instances_1", _proj);

    inst.direction = dir;
    inst.speed = _speed;
    inst.damage = _damage;
}