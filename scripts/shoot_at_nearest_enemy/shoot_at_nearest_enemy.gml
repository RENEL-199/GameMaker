function shoot_at_nearest_enemy(_proj, _speed, _damage, _spread=false)
{
    var nearest = noone;
    var dist = 100000;

    with (obj_enemy)
    {
        var d = point_distance(other.x, other.y, x, y);
        if (d < dist)
        {
            dist = d;
            nearest = id;
        }
    }

    with (obj_breakable)
    {
        if (!broken)
        {
            var d = point_distance(other.x, other.y, x, y);
            if (d < dist)
            {
                dist = d;
                nearest = id;
            }
        }
    }

    var range = 200;

    if (nearest != noone && point_distance(x, y, nearest.x, nearest.y) <= range)
    {
        var dir = point_direction(x, y, nearest.x, nearest.y);

        var spawn_x = x + lengthdir_x(12, dir);
        var spawn_y = y + lengthdir_y(12, dir);

        var inst = instance_create_layer(spawn_x, spawn_y, "Instances_1", _proj);
        inst.direction = dir;
        inst.speed = _speed;
        inst.damage = _damage;
        inst.target = nearest;

        if (_spread)
        {
            var inst2 = instance_create_layer(spawn_x, spawn_y, "Instances_1", _proj);
            inst2.direction = dir + 10;
            inst2.speed = _speed;
            inst2.damage = _damage;
            inst2.target = nearest;

            var inst3 = instance_create_layer(spawn_x, spawn_y, "Instances_1", _proj);
            inst3.direction = dir - 10;
            inst3.speed = _speed;
            inst3.damage = _damage;
            inst3.target = nearest;
        }
    }
}