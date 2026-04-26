var spawn_count = irandom_range(2, 5);
var min_dist = 200;

for (var i = 0; i < spawn_count; i++)
{
    var ex, ey;

    repeat (20)
    {
        ex = irandom_range(0, room_width);
        ey = irandom_range(0, room_height);

        if (instance_exists(obj_character))
        {
            if (point_distance(ex, ey, obj_character.x, obj_character.y) >= min_dist)
            {
                break;
            }
        }
    }

    var chosen = choose(obj_enemy, obj_bubble1);
    instance_create_layer(ex, ey, "Instances_1", chosen);
}



alarm[0] = spawn_interval; // loop forever